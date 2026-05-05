const express = require('express');
const sql = require('mssql');       // uses tedious (pure JS) — works on macOS
const cors = require('cors');
const path = require('path');

const app = express();
app.use(cors());
app.use(express.json());

const projectRoot = path.join(__dirname, '..');

// Serve html/ at root so relative links like "order.html" resolve correctly
app.use(express.static(path.join(projectRoot, 'html')));
// Serve Images, css, Java, data from project root
app.use(express.static(projectRoot));

// Docker SQL Server connection config (tedious driver — cross-platform)
const DOCKER_CONFIG = {
    user: 'SA',
    password: 'Str0ng!Passw0rd123',
    server: 'localhost',
    port: 1433,
    options: {
        encrypt: false,
        trustServerCertificate: true
    }
};

app.post('/DatabaseResponse', async (req, res) => {
    const { databaseName, queryString } = req.body;
    if (!databaseName || !queryString) {
        return res.status(400).json({ error: 'databaseName and queryString are required' });
    }

    const config = { ...DOCKER_CONFIG, database: databaseName };

    let pool;
    try {
        pool = await sql.connect(config);
        const result = await pool.request().query(queryString);
        res.json(result.recordset);
    } catch (err) {
        console.error('DB error:', err.message);
        res.status(500).json({ error: 'Database error', details: err.message });
    } finally {
        if (pool) sql.close().catch(() => { });
    }
});

const PORT = 3000;
app.listen(PORT, () => {
    console.log(`\nThree Gals server running!`);
    console.log(`Open: http://localhost:${PORT}`);
    console.log(`Connected to Docker SQL Server at localhost:1433 (ThreeGals)\n`);
});
