const myServer = "HUB-LAPSCREEN"
const express = require('express');
const sql = require('mssql/msnodesqlv8');
const cors = require('cors');
const app = express();
app.use(cors());
app.use(express.json());
app.post('/DatabaseResponse', async (req, res) => {
    const { serverName, databaseName, queryString } = req.body;
    if (!databaseName || !queryString) {
        return res.status(400).json({ error: 'databaseName and queryString are required' });
    }
    const serverToUse = serverName || myServer;
    const connString =
        `DRIVER={SQL SERVER};` +
        `Server=${serverToUse};` +
        `Database=${databaseName};` +
        `Trusted_Connection=yes;`
    const config = {
        connectionString: connString
    };
    try {
        const pool = await sql.connect(config);
        const result = await pool.request().query(queryString);
        res.json(result.recordset);
    } catch (err) {
        res.status(500).json({ error: 'Database error from server.js', details: err.message });
    } finally {
        sql.close().catch(() => { });
    }
});
const PORT = 3000;
app.listen(PORT, () => {
    console.log(`API server listening on http://localhost:${PORT}`);
});