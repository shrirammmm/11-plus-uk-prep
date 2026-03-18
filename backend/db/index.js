const { Pool } = require('pg');

const pool = new Pool({
    host: process.env.DB_HOST || 'localhost',
    port: parseInt(process.env.DB_PORT || '5432', 10),
    database: process.env.DB_NAME || 'test_schema',
    user: process.env.DB_USER || 'postgres',
    password: process.env.DB_PASSWORD || '',
});

pool.on('connect', () => {
    if (process.env.NODE_ENV !== 'test') {
        console.log('Database connected');
    }
});

pool.on('error', (err) => {
    console.error('Unexpected database error', err);
    process.exit(1);
});

module.exports = {
    query: (text, params) => pool.query(text, params),
    pool,
};
