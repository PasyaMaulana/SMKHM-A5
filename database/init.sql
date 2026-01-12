-- TODO: Tulis query SQL kalian di sini (CREATE TABLE & INSERT) untuk inisialisasi database otomatis
CREATE DATABASE IF NOT EXISTS smkhm;
USE smkhm;

CREATE TABLE users (
  id_user INT AUTO_INCREMENT PRIMARY KEY,
  nama VARCHAR(100),
  email VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE kategori (
  id_kategori INT AUTO_INCREMENT PRIMARY KEY,
  nama_kategori VARCHAR(50),
  tipe_kategori ENUM('pemasukan','pengeluaran')
) ENGINE=InnoDB;

CREATE TABLE dompet (
  id_dompet INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  nama_dompet VARCHAR(50),
  saldo INT,
  FOREIGN KEY (user_id) REFERENCES users(id_user)
) ENGINE=InnoDB;

CREATE TABLE transaksi (
  id_transaksi INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  kategori_id INT,
  dompet_id INT,
  jumlah INT,
  tipe_transaksi ENUM('pemasukan','pengeluaran'),
  tanggal DATE,
  keterangan TEXT,
  FOREIGN KEY (user_id) REFERENCES users(id_user),
  FOREIGN KEY (kategori_id) REFERENCES kategori(id_kategori),
  FOREIGN KEY (dompet_id) REFERENCES dompet(id_dompet)
) ENGINE=InnoDB;

INSERT INTO users (nama,email) VALUES ('Pasya','pasya@mail.com');
INSERT INTO kategori (nama_kategori,tipe_kategori) VALUES ('Makan','pengeluaran');
INSERT INTO dompet (user_id,nama_dompet,saldo) VALUES (1,'Cash',100000);
