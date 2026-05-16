const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');

const app = express();
app.use(cors({ origin: 'http://localhost:5173' }));
app.use(express.json());

const dbPool = mysql.createPool({
    host: 'localhost',
    user: 'root',
    password: 'your_database_password',
    database: 'aura_secure_production_db'
});

app.get('/api/products', async (req, res) => {
    try {
        const [rows] = await dbPool.query('SELECT * FROM index_products');
        res.json(rows);
    } catch (err) { res.status(500).json({ error: err.message }); }
});

app.listen(3000, () => console.log('Backend active on port 3000'));
