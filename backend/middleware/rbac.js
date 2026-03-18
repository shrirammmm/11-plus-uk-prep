/**
 * RBAC factory.
 * Usage: router.get('/route', authenticate, requireRole('parent'), handler)
 *
 * 'parent'  → only parent-role tokens
 * 'student' → only student-role tokens
 * 'admin'   → only admin-role tokens
 * When multiple roles are provided, any one match allows access.
 */
module.exports = function requireRole(...roles) {
    return (req, res, next) => {
        if (!req.user) {
            return res.status(401).json({ error: 'Unauthenticated' });
        }
        if (!roles.includes(req.user.role)) {
            return res.status(403).json({
                error: `Access denied. Required role(s): ${roles.join(', ')}`,
            });
        }
        next();
    };
};
