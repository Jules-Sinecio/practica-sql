PRAGMA foreign_keys = ON;

CREATE TABLE Profesor (
    id_profesor INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    idioma_1 TEXT NOT NULL,
    idioma_2 TEXT,
    fecha_nacimiento TEXT,
    rfc TEXT UNIQUE,
    telefono TEXT
);

CREATE TABLE Cliente (
    id_cliente INTEGER PRIMARY KEY,
    nombre_empresa TEXT NOT NULL,
    direccion TEXT NOT NULL,
    sector TEXT
);

CREATE TABLE Curso (
    id_curso INTEGER PRIMARY KEY,
    nombre_curso TEXT NOT NULL,
    idioma TEXT NOT NULL,
    nivel TEXT,
    duracion_semanas INTEGER,
    fecha_inicio TEXT,
    en_escuela INTEGER,
    id_profesor INTEGER,
    id_cliente INTEGER,
    FOREIGN KEY (id_profesor) REFERENCES Profesor (id_profesor) ON DELETE SET NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente (id_cliente) ON DELETE SET NULL
);

CREATE TABLE Participante (
    id_participante INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    telefono TEXT,
    id_cliente INTEGER,
    FOREIGN KEY (id_cliente) REFERENCES Cliente (id_cliente) ON DELETE SET NULL
);

CREATE TABLE Tomar_curso (
    id_participante INTEGER NOT NULL,
    id_curso INTEGER NOT NULL,
    PRIMARY KEY (id_participante, id_curso),
    FOREIGN KEY (id_participante) REFERENCES Participante (id_participante) ON DELETE CASCADE,
    FOREIGN KEY (id_curso) REFERENCES Curso (id_curso) ON DELETE CASCADE
);