-- Criando a tabela de usuários
CREATE TABLE users (
    username TEXT NOT NULL PRIMARY KEY,
    email TEXT NOT NULL UNIQUE,
    _name TEXT NOT NULL,
    _password TEXT NOT NULL,
    isAdmin BOOLEAN NOT NULL,
    isProducer BOOLEAN NOT NULL,
);

-- Criando a tabela de feiras
CREATE TABLE feiras (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    latitude REAL NOT NULL,
    longitude REAL NOT NULL,
    horaInicial DATETIME NOT NULL,
    duracao INTEGER NOT NULL,
);
