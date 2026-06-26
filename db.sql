DROP DATABASE IF EXISTS quizdb;

DROP ROLE IF EXISTS quizuser;

 

CREATE USER quizuser WITH ENCRYPTED PASSWORD 'quizpass';

CREATE DATABASE quizdb OWNER quizuser;

GRANT ALL PRIVILEGES ON DATABASE quizdb TO quizuser;

EOF

 

echo "=== 4) Creazione tabella e inserimento domande ==="

sudo -u postgres psql -d quizdb <<'EOF'

DROP TABLE IF EXISTS domande;

 

CREATE TABLE domande (

    id SERIAL PRIMARY KEY,

    categoria VARCHAR(50) NOT NULL,

    difficolta VARCHAR(10) NOT NULL,

    testo TEXT NOT NULL,

    opzione_a TEXT NOT NULL,

    opzione_b TEXT NOT NULL,

    opzione_c TEXT NOT NULL,

    opzione_d TEXT NOT NULL,

    corretta CHAR(1) NOT NULL CHECK (corretta IN ('A', 'B', 'C', 'D'))

);

 

ALTER TABLE domande OWNER TO quizuser;

GRANT ALL PRIVILEGES ON TABLE domande TO quizuser;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE domande_id_seq TO quizuser;

 

INSERT INTO domande (categoria, difficolta, testo, opzione_a, opzione_b, opzione_c, opzione_d, corretta) VALUES

-- =========================================================

-- STORIA (10)

-- =========================================================

('Storia', 'Facile', 'In che anno è iniziata la Seconda Guerra Mondiale?', '1939', '1945', '1914', '1929', 'A'),

('Storia', 'Facile', 'Chi scoprì l’America nel 1492?', 'Marco Polo', 'Cristoforo Colombo', 'Galileo Galilei', 'Giulio Cesare', 'B'),

('Storia', 'Facile', 'Chi era il primo imperatore romano?', 'Nerone', 'Augusto', 'Traiano', 'Cesare', 'B'),

('Storia', 'Facile', 'In quale paese nacque la Rivoluzione francese?', 'Italia', 'Spagna', 'Francia', 'Germania', 'C'),

('Storia', 'Facile', 'Il Muro di Berlino è caduto nel...', '1989', '1975', '1995', '1961', 'A'),

('Storia', 'Medio', 'Chi guidò l’Egitto durante molte campagne militari contro i Romani?', 'Cleopatra', 'Nefertiti', 'Elisabetta I', 'Maria Stuarda', 'A'),

('Storia', 'Medio', 'Quale civiltà costruì Machu Picchu?', 'Aztechi', 'Maya', 'Inca', 'Egizi', 'C'),

('Storia', 'Medio', 'In quale anno terminò la Prima Guerra Mondiale?', '1916', '1918', '1920', '1930', 'B'),

('Storia', 'Difficile', 'Quale trattato pose fine alla Prima Guerra Mondiale?', 'Trattato di Roma', 'Trattato di Versailles', 'Trattato di Vienna', 'Trattato di Parigi', 'B'),

('Storia', 'Difficile', 'Chi fu l’ultimo zar di Russia?', 'Nicola II', 'Alessandro I', 'Ivan il Terribile', 'Pietro il Grande', 'A'),

 

-- =========================================================

-- SCIENZE (10)

-- =========================================================

('Scienze', 'Facile', 'Qual è la formula chimica dell’acqua?', 'H2O', 'CO2', 'O2', 'NaCl', 'A'),

('Scienze', 'Facile', 'Quale pianeta è noto come Pianeta Rosso?', 'Venere', 'Giove', 'Marte', 'Saturno', 'C'),

('Scienze', 'Facile', 'Quale gas respirano principalmente gli esseri umani?', 'Anidride carbonica', 'Azoto', 'Ossigeno', 'Elio', 'C'),

('Scienze', 'Facile', 'Quanti stati della materia si studiano comunemente a scuola?', '2', '3', '4', '5', 'C'),

('Scienze', 'Facile', 'Qual è l’organo che pompa il sangue nel corpo umano?', 'Fegato', 'Polmone', 'Cervello', 'Cuore', 'D'),

('Scienze', 'Medio', 'Qual è la stella al centro del Sistema Solare?', 'Sirio', 'La Luna', 'Il Sole', 'Venere', 'C'),

('Scienze', 'Medio', 'Quale parte della cellula contiene il DNA?', 'Membrana', 'Nucleo', 'Citoplasma', 'Mitocondrio', 'B'),

('Scienze', 'Medio', 'Che tipo di animale è una rana?', 'Rettile', 'Mammifero', 'Anfibio', 'Pesce', 'C'),

('Scienze', 'Difficile', 'Quale forza ci tiene attaccati al suolo?', 'Magnetismo', 'Gravità', 'Attrito', 'Pressione', 'B'),

('Scienze', 'Difficile', 'Qual è il simbolo chimico del sodio?', 'So', 'S', 'Na', 'K', 'C'),

 

-- =========================================================

-- SPORT (10)

-- =========================================================

('Sport', 'Facile', 'Quanti giocatori ci sono in una squadra di calcio in campo?', '9', '10', '11', '12', 'C'),

('Sport', 'Facile', 'In quale sport si usa una racchetta e una pallina gialla?', 'Basket', 'Tennis', 'Nuoto', 'Pallavolo', 'B'),

('Sport', 'Facile', 'Quanti punti vale un canestro normale nel basket?', '1', '2', '3', '4', 'B'),

('Sport', 'Facile', 'In quale sport si segna un gol?', 'Nuoto', 'Calcio', 'Atletica', 'Tennis', 'B'),

('Sport', 'Facile', 'Quanti set bisogna vincere normalmente in una partita di tennis maschile standard ATP?', '2 su 3', '3 su 5 sempre', '1 su 3', '4 su 7', 'A'),

('Sport', 'Medio', 'Che gara di atletica misura 42,195 km?', 'Triathlon', 'Maratona', 'Mezza maratona', 'Staffetta', 'B'),

('Sport', 'Medio', 'In quale sport si usa il termine “schiacciata”?', 'Golf', 'Pallavolo', 'Ciclismo', 'Scherma', 'B'),

('Sport', 'Medio', 'Quale paese ha ospitato i Mondiali di calcio del 2014?', 'Germania', 'Brasile', 'Sudafrica', 'Qatar', 'B'),

('Sport', 'Difficile', 'Quanti giocatori per squadra sono in campo nella pallavolo?', '5', '6', '7', '8', 'B'),

('Sport', 'Difficile', 'Nel ciclismo, come si chiama la competizione più famosa in Francia?', 'Giro d’Italia', 'Vuelta', 'Tour de France', 'Paris-Roubaix', 'C');

 

ALTER DEFAULT PRIVILEGES IN SCHEMA public

GRANT ALL ON TABLES TO quizuser;

 

ALTER DEFAULT PRIVILEGES IN SCHEMA public

GRANT USAGE, SELECT, UPDATE ON SEQUENCES TO quizuser;

EOF

 

echo "=== 5) Verifica finale ==="

sudo -u postgres psql -d quizdb -c "SELECT categoria, COUNT(*) AS totale FROM domande GROUP BY categoria ORDER BY categoria;"

sudo -u postgres psql -d quizdb -c "SELECT COUNT(*) AS totale_domande FROM domande;"

 

echo ""

echo "✅ Setup completato!"

echo "Database : quizdb"

echo "Utente   : quizuser"

echo "Password : quizpass"

echo ""

echo "Test login:"

echo "psql -h localhost -U quizuser -d quizdb"