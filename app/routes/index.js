// TODO: Definisikan semua jalur (Route) aplikasi kalian disini (GET, POST, PUT, DELETE)
const express = require('express');
const router = express.Router();
const db = require('../config/database');

router.get('/', (req, res) => {
  db.query('SELECT * FROM transaksi', (err, rows) => {
    if (err) return res.send(err);
    res.render('index', { transaksi: rows });
  });
});

module.exports = router;
