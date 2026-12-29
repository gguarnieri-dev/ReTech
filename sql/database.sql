CREATE DATABASE IF NOT EXISTS retech;
USE retech;

CREATE TABLE utente (
                        id_utente INT AUTO_INCREMENT PRIMARY KEY,
                        nome VARCHAR(50) NOT NULL,
                        cognome VARCHAR(50) NOT NULL,
                        email VARCHAR(100) NOT NULL UNIQUE,
                        password_hash VARCHAR(255) NOT NULL,
                        indirizzo VARCHAR(255),
                        ruolo ENUM('UTENTE', 'ADMIN') NOT NULL DEFAULT 'UTENTE'
);

CREATE TABLE categoria (
                           id_categoria INT AUTO_INCREMENT PRIMARY KEY,
                           nome_categoria VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE prodotto (
                          id_prodotto INT AUTO_INCREMENT PRIMARY KEY,
                          nome VARCHAR(150) NOT NULL,
                          descrizione TEXT,
                          prezzo DECIMAL(10,2) NOT NULL,
                          stato VARCHAR(50) NOT NULL,
                          quantita_disponibile INT NOT NULL DEFAULT 0,
                          immagine VARCHAR(255),
                          attivo BOOLEAN NOT NULL DEFAULT TRUE,

                          id_categoria INT NOT NULL,

                          FOREIGN KEY (id_categoria)
                              REFERENCES categoria(id_categoria)
);

CREATE TABLE ordine (
                        id_ordine INT AUTO_INCREMENT PRIMARY KEY,
                        data_ordine DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
                        totale DECIMAL(10,2) NOT NULL,
                        stato_ordine VARCHAR(50) NOT NULL DEFAULT 'IN_ELABORAZIONE',

                        id_utente INT NOT NULL,

                        FOREIGN KEY (id_utente)
                            REFERENCES utente(id_utente)
);

CREATE TABLE dettaglio_ordine (
                                  id_ordine INT NOT NULL,
                                  id_prodotto INT NOT NULL,
                                  quantita INT NOT NULL,
                                  prezzo_acquisto DECIMAL(10,2) NOT NULL,

                                  PRIMARY KEY (id_ordine, id_prodotto),

                                  FOREIGN KEY (id_ordine)
                                      REFERENCES ordine(id_ordine),

                                  FOREIGN KEY (id_prodotto)
                                      REFERENCES prodotto(id_prodotto)
);

CREATE TABLE preferiti (
                           id_utente INT NOT NULL,
                           id_prodotto INT NOT NULL,
                           data_aggiunta DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

                           PRIMARY KEY (id_utente, id_prodotto),

                           FOREIGN KEY (id_utente)
                               REFERENCES utente(id_utente)
                               ON DELETE CASCADE,

                           FOREIGN KEY (id_prodotto)
                               REFERENCES prodotto(id_prodotto)
                               ON DELETE CASCADE
);