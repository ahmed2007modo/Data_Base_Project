-- Football Database - schema (standard SQL; tested on SQLite, MySQL 8 compatible syntax)
-- Tables are created parents-first so foreign keys resolve.
CREATE TABLE Clubs (
  club_id         INT          PRIMARY KEY,
  club_name       VARCHAR(80)  NOT NULL UNIQUE,
  city            VARCHAR(60)  NOT NULL,
  country         VARCHAR(60)  NOT NULL,
  league          VARCHAR(60)  NOT NULL,
  seasonal_budget DECIMAL(10,2) NOT NULL CHECK (seasonal_budget >= 0)  -- million EUR
);
CREATE TABLE European_Competitions (
  comp_id   INT         PRIMARY KEY,
  comp_name VARCHAR(80) NOT NULL UNIQUE,
  tier      INT         NOT NULL CHECK (tier IN (1,2,3))
);
CREATE TABLE Players (
  player_id   INT         PRIMARY KEY,
  player_name VARCHAR(80) NOT NULL,
  position    CHAR(2)     NOT NULL CHECK (position IN ('GK','DF','MF','FW')),
  nationality VARCHAR(60) NOT NULL,
  birth_date  DATE        NOT NULL,
  club_id     INT         NOT NULL,
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id) ON DELETE RESTRICT ON UPDATE CASCADE
);
CREATE TABLE Matches (
  match_id     INT  PRIMARY KEY,
  comp_id      INT  NOT NULL,
  home_club_id INT  NOT NULL,
  away_club_id INT  NOT NULL,
  match_date   DATE NOT NULL,
  home_goals   INT  NOT NULL CHECK (home_goals >= 0),
  away_goals   INT  NOT NULL CHECK (away_goals >= 0),
  CHECK (home_club_id <> away_club_id),
  FOREIGN KEY (comp_id)      REFERENCES European_Competitions(comp_id),
  FOREIGN KEY (home_club_id) REFERENCES Clubs(club_id),
  FOREIGN KEY (away_club_id) REFERENCES Clubs(club_id)
);
CREATE TABLE Transfers (
  transfer_id   INT  PRIMARY KEY,
  player_id     INT  NOT NULL,
  from_club_id  INT  NOT NULL,
  to_club_id    INT  NOT NULL,
  transfer_date DATE NOT NULL,
  fee           DECIMAL(10,2) NOT NULL CHECK (fee >= 0),  -- million EUR
  CHECK (from_club_id <> to_club_id),
  FOREIGN KEY (player_id)    REFERENCES Players(player_id),
  FOREIGN KEY (from_club_id) REFERENCES Clubs(club_id),
  FOREIGN KEY (to_club_id)   REFERENCES Clubs(club_id)
);
CREATE TABLE Club_Competitions (
  club_id INT NOT NULL,
  comp_id INT NOT NULL,
  PRIMARY KEY (club_id, comp_id),
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id) ON DELETE CASCADE,
  FOREIGN KEY (comp_id) REFERENCES European_Competitions(comp_id) ON DELETE CASCADE
);
CREATE INDEX idx_players_club    ON Players(club_id);
CREATE INDEX idx_transfers_to    ON Transfers(to_club_id);
CREATE INDEX idx_matches_comp    ON Matches(comp_id);
