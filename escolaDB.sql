CREATE DATABASE escola;
USE escola;


CREATE TABLE Coordenadores (
    id_coordenador INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL UNIQUE
);


CREATE TABLE Turmas (
    id_turma INT AUTO_INCREMENT PRIMARY KEY,
    nome_turma VARCHAR(50) NOT NULL,
    ano_letivo INT NOT NULL,
    id_coordenador INT,
    FOREIGN KEY (id_coordenador) REFERENCES Coordenadores(id_coordenador) ON DELETE SET NULL
);


CREATE TABLE Alunos (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    matricula VARCHAR(20) UNIQUE NOT NULL
);


CREATE TABLE Matriculas (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT,
    id_turma INT,
    dt_matricula DATE NOT NULL,
    status_matricula ENUM('Ativo', 'Trancado', 'Concluído', 'Cancelado') DEFAULT 'Ativo',
    FOREIGN KEY (id_aluno) REFERENCES Alunos(id_aluno) ON DELETE CASCADE,
    FOREIGN KEY (id_turma) REFERENCES Turmas(id_turma) ON DELETE CASCADE
);


CREATE TABLE Professores (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    telefone VARCHAR(20)
);


CREATE TABLE Disciplinas (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome_disciplina VARCHAR(50) NOT NULL,
    id_professor INT,
    FOREIGN KEY (id_professor) REFERENCES Professores(id_professor) ON DELETE SET NULL
);


CREATE TABLE Turma_Disciplina (
    id_turma INT,
    id_disciplina INT,
    PRIMARY KEY (id_turma, id_disciplina),
    FOREIGN KEY (id_turma) REFERENCES Turmas(id_turma) ON DELETE CASCADE,
    FOREIGN KEY (id_disciplina) REFERENCES Disciplinas(id_disciplina) ON DELETE CASCADE
);


CREATE TABLE Notas (
    id_nota INT AUTO_INCREMENT PRIMARY KEY,
    id_aluno INT,
    id_disciplina INT,
    nota DECIMAL(4,2) CHECK (nota >= 0 AND nota <= 10),
    bimestre INT CHECK (bimestre BETWEEN 1 AND 4),
    FOREIGN KEY (id_aluno) REFERENCES Alunos(id_aluno) ON DELETE CASCADE,
    FOREIGN KEY (id_disciplina) REFERENCES Disciplinas(id_disciplina) ON DELETE CASCADE
);





INSERT INTO Coordenadores (nome, email, telefone) VALUES 
('Mariana Costa', 'mariana.coord@escola.com', '(11) 98888-1111'),
('Carlos Eduardo', 'carlos.coord@escola.com', '(11) 97777-2222'),
('Roberto Almeida', 'roberto.coord@escola.com', '(11) 96666-3333');


INSERT INTO Turmas (nome_turma, ano_letivo, id_coordenador) VALUES 
-- 4 Primeiros Anos (A ao D)
('1º Ano A', 2026, 1), ('1º Ano B', 2026, 1), ('1º Ano C', 2026, 1), ('1º Ano D', 2026, 1),
-- 3 Segundos Anos (A ao C)
('2º Ano A', 2026, 2), ('2º Ano B', 2026, 2), ('2º Ano C', 2026, 2),
-- 3 Terceiros Anos (A ao C)
('3º Ano A', 2026, 3), ('3º Ano B', 2026, 3), ('3º Ano C', 2026, 3);

INSERT INTO Professores (nome, email, telefone) VALUES 
('Renato Silva', 'renato@escola.com', '(11) 91111-0001'),
('Ana Clara', 'ana@escola.com', '(11) 91111-0002'),
('Marcos Xavier', 'marcos@escola.com', '(11) 91111-0003'),
('Sandra Souza', 'sandra@escola.com', '(11) 91111-0004'),
('Ricardo Dias', 'ricardo@escola.com', '(11) 91111-0005'),
('Patrícia Lima', 'patricia@escola.com', '(11) 91111-0006'),
('Fernando Moura', 'fernando@escola.com', '(11) 91111-0007'),
('Camila Alves', 'camila@escola.com', '(11) 91111-0008'),
('Juliano Reis', 'juliano@escola.com', '(11) 91111-0009'),
('Letícia Cruz', 'leticia@escola.com', '(11) 91111-0010'),
('Wagner Ramos', 'wagner@escola.com', '(11) 91111-0011'),
('Tânia Ribeiro', 'tania@escola.com', '(11) 91111-0012'),
('Bruno Fonseca', 'bruno@escola.com', '(11) 91111-0013'),
('Sofia Mendes', 'sofia@escola.com', '(11) 91111-0014'),
('André Santos', 'andre@escola.com', '(11) 91111-0015');


INSERT INTO Disciplinas (nome_disciplina, id_professor) VALUES 
('Matemática I', 1), ('Matemática II', 1), ('Física Mecânica', 2), ('Física Óptica', 2), 
('Química Geral', 3), ('Química Orgânica', 3), ('História do Brasil', 4), ('História Geral', 4), 
('Geografia Física', 5), ('Geografia Humana', 5), ('Sociologia Introdução', 6), ('Sociologia Avançada', 6),
('Biologia Celular', 7), ('Genética e Evolução', 7), ('Língua Portuguesa', 8), ('Literatura Brasileira', 9), 
('Língua Inglesa', 10), ('Língua Espanhola', 11), ('Artes Visuais', 12), ('Educação Física', 13), 
('Filosofia Antiga', 14), ('Filosofia Contemporânea', 14), ('Laboratório de Redação', 15), ('Atualidades', 15);


INSERT INTO Turma_Disciplina (id_turma, id_disciplina)
SELECT T.id_turma, D.id_disciplina FROM Turmas T CROSS JOIN Disciplinas D;

INSERT INTO Alunos (nome, data_nascimento, matricula) VALUES 
('Mariana Oliveira', '2009-08-17', '8301942'),
('Gabriel Santos', '2010-02-01', '1495820'),
('Lucas Silva', '2010-05-14', '6274915'),
('Pedro Henrique', '2010-04-30', '3951847'),
('Beatriz Souza', '2009-11-22', '7503164');


INSERT INTO Matriculas (id_aluno, id_turma, dt_matricula, status_matricula) VALUES 
(4, 8, '2026-01-22', 'Ativo'), 
(1, 5, '2026-01-19', 'Ativo'), 
(5, 1, '2026-01-16', 'Ativo'), 
(2, 2, '2026-01-15', 'Ativo'), 
(3, 1, '2026-01-25', 'Ativo'); 


INSERT INTO Notas (id_aluno, id_disciplina, nota, bimestre) VALUES 
(3, 3, 7.50, 1), 
(5, 1, 9.25, 1), 
(1, 2, 8.00, 1), 
(2, 1, 6.00, 1), I
(4, 23, 8.50, 1); 
