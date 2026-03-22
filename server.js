const express = require('express');
const sqlite3 = require('sqlite3').verbose();
const app = express();

app.use(express.json());

const db = new sqlite3.Database('./pizza.db'); 

app.get('/clients', (req, res) => {
    db.all('SELECT * FROM clients', [], (err, rows) => {
        if (err) return res.status(500).json({ error: err.message });
        res.json(rows);
    });
});

app.post('/clients', (req, res) => {
    const { first_name, last_name, phone, email } = req.body;
    const sql = `INSERT INTO clients (first_name, last_name, phone, email) VALUES (?, ?, ?, ?)`;
    
    db.run(sql, [first_name, last_name, phone, email], function(err) {
        if (err) return res.status(400).json({ error: err.message });
        res.json({ message: 'Клієнта додано успішно!', id: this.lastID });
    });
});

app.listen(3000, () => {
    console.log('Сервер піцерії запущено на http://localhost:3000');
});