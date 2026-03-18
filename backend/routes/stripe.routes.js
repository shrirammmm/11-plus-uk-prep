const express = require('express');
const router = express.Router();
const controller = require('../controllers/stripe.controller');
const authenticate = require('../middleware/auth');
const requireRole = require('../middleware/rbac');

// Create Checkout session — parent-only
router.post(
    '/stripe/create-checkout',
    authenticate, requireRole('parent', 'admin'),
    controller.createCheckout
);

// Stripe webhook — no auth (verified via signature)
router.post('/webhooks/stripe', controller.handleWebhook);

module.exports = router;
