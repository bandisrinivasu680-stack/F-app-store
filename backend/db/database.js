const { Pool } = require('pg');

const pool = new Pool({
  user: 'freezone_user',
  host: 'localhost',
  database: 'freezone_db',
  password: 'freezone_password',
  port: 5432,
});

module.exports = pool;
