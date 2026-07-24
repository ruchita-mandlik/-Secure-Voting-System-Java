-- ============================================================
-- ONLINE VOTING SYSTEM - DATABASE SCHEMA
-- Database: voting_system
-- ============================================================

DROP DATABASE IF EXISTS voting_system;
CREATE DATABASE voting_system CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE voting_system;

-- ============================================================
-- users: voters, candidates, admins all stored here
-- ============================================================
CREATE TABLE users (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) UNIQUE NOT NULL,
    password   VARCHAR(255) NOT NULL,
    role       ENUM('voter','candidate','admin') DEFAULT 'voter',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================
-- elections: created by admin
-- ============================================================
CREATE TABLE elections (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(200) NOT NULL,
    description TEXT,
    start_date  DATETIME NOT NULL,
    end_date    DATETIME NOT NULL,
    status      ENUM('Upcoming','Active','Completed') DEFAULT 'Upcoming',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ============================================================
-- candidates: users who register as candidate for an election
-- ============================================================
CREATE TABLE candidates (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    election_id INT NOT NULL,
    party       VARCHAR(100) NOT NULL,
    description TEXT,
    status      ENUM('pending','approved','rejected') DEFAULT 'pending',
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)     REFERENCES users(id)     ON DELETE CASCADE,
    FOREIGN KEY (election_id) REFERENCES elections(id) ON DELETE CASCADE,
    UNIQUE KEY one_per_election (user_id, election_id)
) ENGINE=InnoDB;

-- ============================================================
-- votes: one vote per user per election
-- ============================================================
CREATE TABLE votes (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    user_id      INT NOT NULL,
    election_id  INT NOT NULL,
    candidate_id INT NOT NULL,
    voted_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)      REFERENCES users(id)      ON DELETE CASCADE,
    FOREIGN KEY (election_id)  REFERENCES elections(id)  ON DELETE CASCADE,
    FOREIGN KEY (candidate_id) REFERENCES candidates(id) ON DELETE CASCADE,
    UNIQUE KEY one_vote (user_id, election_id)
) ENGINE=InnoDB;

-- ============================================================
-- NO DEFAULT USERS — all data comes from the application
-- To create first admin, register via the app then run:
--   UPDATE users SET role='admin' WHERE email='your@email.com';
-- ============================================================
