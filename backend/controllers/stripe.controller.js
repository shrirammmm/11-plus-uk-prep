const Stripe = require('stripe');
const db = require('../db');

const stripe = new Stripe(process.env.STRIPE_SECRET_KEY);

// ── POST /api/stripe/create-checkout
exports.createCheckout = async (req, res, next) => {
    try {
        const parentId = req.user.id;

        // Ensure or create Stripe customer
        let parentRes = await db.query(
            `SELECT email, stripe_customer_id FROM parents WHERE id = $1`, [parentId]
        );
        let { email, stripe_customer_id } = parentRes.rows[0];

        if (!stripe_customer_id) {
            const customer = await stripe.customers.create({ email, metadata: { parentId: String(parentId) } });
            stripe_customer_id = customer.id;
            await db.query(
                `UPDATE parents SET stripe_customer_id = $1 WHERE id = $2`,
                [stripe_customer_id, parentId]
            );
        }

        const session = await stripe.checkout.sessions.create({
            customer: stripe_customer_id,
            payment_method_types: ['card'],
            mode: 'subscription',
            line_items: [{
                price: process.env.STRIPE_PREMIUM_PRICE_ID,
                quantity: 1,
            }],
            success_url: `${process.env.FRONTEND_URL}/dashboard?payment=success`,
            cancel_url: `${process.env.FRONTEND_URL}/dashboard?payment=cancelled`,
            metadata: { parentId: String(parentId) },
        });

        res.json({ url: session.url });
    } catch (err) { next(err); }
};

// ── POST /api/webhooks/stripe
// Raw body must be passed (set up in server.js before express.json())
exports.handleWebhook = async (req, res, next) => {
    const sig = req.headers['stripe-signature'];
    let event;

    try {
        event = stripe.webhooks.constructEvent(
            req.body,
            sig,
            process.env.STRIPE_WEBHOOK_SECRET
        );
    } catch (err) {
        console.error('Webhook signature verification failed:', err.message);
        return res.status(400).send(`Webhook Error: ${err.message}`);
    }

    const client = await db.pool.connect();
    try {
        await client.query('BEGIN');

        switch (event.type) {

            case 'checkout.session.completed': {
                const session = event.data.object;
                const custId = session.customer;
                const subId = session.subscription;

                const parentRes = await client.query(
                    `SELECT id FROM parents WHERE stripe_customer_id = $1`, [custId]
                );
                if (!parentRes.rows[0]) break;
                const parentId = parentRes.rows[0].id;

                const premiumPlan = await client.query(`SELECT id FROM plans WHERE name = 'Premium'`);
                if (!premiumPlan.rows[0]) break;

                // Deactivate old subscriptions, insert new active one
                await client.query(
                    `UPDATE user_subscriptions SET is_active = FALSE WHERE parent_id = $1`, [parentId]
                );
                await client.query(
                    `INSERT INTO user_subscriptions (parent_id, plan_id, stripe_subscription_id, is_active)
           VALUES ($1, $2, $3, TRUE)`,
                    [parentId, premiumPlan.rows[0].id, subId]
                );

                // Record payment
                await client.query(
                    `INSERT INTO payments (parent_id, amount, transaction_id, status)
           VALUES ($1, $2, $3, 'succeeded')`,
                    [parentId, (session.amount_total / 100).toFixed(2), session.payment_intent || subId]
                );
                console.log(`Webhook: checkout.session.completed — parent ${parentId} upgraded to Premium`);
                break;
            }

            case 'customer.subscription.deleted':
            case 'customer.subscription.updated': {
                const sub = event.data.object;
                const status = sub.status; // 'active', 'canceled', 'past_due', etc.

                const isActive = status === 'active';
                await client.query(
                    `UPDATE user_subscriptions
           SET is_active = $1, end_date = CASE WHEN $1 = FALSE THEN NOW() ELSE end_date END
           WHERE stripe_subscription_id = $2`,
                    [isActive, sub.id]
                );
                console.log(`Webhook: ${event.type} — sub ${sub.id} is_active=${isActive}`);
                break;
            }

            default:
                console.log(`Webhook received (unhandled): ${event.type}`);
        }

        await client.query('COMMIT');
        res.json({ received: true });
    } catch (err) {
        await client.query('ROLLBACK');
        next(err);
    } finally {
        client.release();
    }
};
