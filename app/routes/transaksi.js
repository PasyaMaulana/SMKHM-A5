const express = require('express');
const router = express.Router();
const db = require('../config/database');

router.post('/add', (req, res) => {
  const { user_id, kategori_id, dompet_id, jumlah, tipe_transaksi, tanggal, keterangan } = req.body;

  db.query(
    `INSERT INTO transaksi 
     (user_id,kategori_id,dompet_id,jumlah,tipe_transaksi,tanggal,keterangan)
     VALUES (?,?,?,?,?,?,?)`,
    [user_id, kategori_id, dompet_id, jumlah, tipe_transaksi, tanggal, keterangan],
    () => res.redirect('/')
  );
});

module.exports = router;
