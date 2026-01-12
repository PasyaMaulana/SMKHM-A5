// TODO: Ini adalah titik masuk aplikasi, setup Express, Middleware, dan Server Listener disini
require('dotenv').config();
const express = require('express');
const app = express();

app.use(express.urlencoded({ extended: true }));
app.use(express.json());

app.set('view engine', 'ejs');

app.use('/', require('./routes/index'));
app.use('/transaksi', require('./routes/transaksi'));

app.listen(3000, () => {
  console.log('App running on port 3000');
});

