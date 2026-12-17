CREATE TABLE Clubs (
  club_id         INT           PRIMARY KEY,
  club_name       VARCHAR(80)   NOT NULL UNIQUE,
  city            VARCHAR(60)   NOT NULL,
  country         VARCHAR(60)   NOT NULL,
  league          VARCHAR(60)   NOT NULL,
  seasonal_budget DECIMAL(10,2) NOT NULL
);

CREATE TABLE European_Competitions (
  comp_id   INT         PRIMARY KEY,
  comp_name VARCHAR(80) NOT NULL UNIQUE,
  tier      INT         NOT NULL
);

CREATE TABLE Players (
  player_id   INT         PRIMARY KEY,
  player_name VARCHAR(80) NOT NULL,
  position    CHAR(2)     NOT NULL,
  nationality VARCHAR(60) NOT NULL,
  birth_date  DATE        NOT NULL,
  club_id     INT         NOT NULL,
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id)
);

CREATE TABLE Matches (
  match_id     INT  PRIMARY KEY,
  comp_id      INT  NOT NULL,
  home_club_id INT  NOT NULL,
  away_club_id INT  NOT NULL,
  match_date   DATE NOT NULL,
  home_goals   INT  NOT NULL,
  away_goals   INT  NOT NULL,
  FOREIGN KEY (comp_id)      REFERENCES European_Competitions(comp_id),
  FOREIGN KEY (home_club_id) REFERENCES Clubs(club_id),
  FOREIGN KEY (away_club_id) REFERENCES Clubs(club_id)
);

CREATE TABLE Transfers (
  transfer_id   INT           PRIMARY KEY,
  player_id     INT           NOT NULL,
  from_club_id  INT           NOT NULL,
  to_club_id    INT           NOT NULL,
  transfer_date DATE          NOT NULL,
  fee           DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (player_id)    REFERENCES Players(player_id),
  FOREIGN KEY (from_club_id) REFERENCES Clubs(club_id),
  FOREIGN KEY (to_club_id)   REFERENCES Clubs(club_id)
);

CREATE TABLE Club_Competitions (
  club_id INT NOT NULL,
  comp_id INT NOT NULL,
  PRIMARY KEY (club_id, comp_id),
  FOREIGN KEY (club_id) REFERENCES Clubs(club_id),
  FOREIGN KEY (comp_id) REFERENCES European_Competitions(comp_id)
);
