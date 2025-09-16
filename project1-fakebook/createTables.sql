CREATE TABLE Users(
  user_id INTEGER,
  first_name VARCHAR2(100) NOT NULL,
  last_name VARCHAR2(100) NOT NULL,
  year_of_birth INTEGER,
  month_of_birth INTEGER,
  day_of_birth INTEGER,
  gender VARCHAR2(100),
  PRIMARY KEY (user_id)
) 
CREATE TABLE Friend(
  user1_id INTEGER NOT NULL,
  user2_id INTEGER NOT NULL,
  FOREIGN KEY (user1_id) REFERENCES Users(user_id),
  FOREIGN KEY (user2_id) REFERENCES Users(user_id),
  CONSTRAINT chk_no_self_friend CHECK (user_id1 <> user_id2) 
)
CREATE TABLE City(
  city_id INTEGER NOT NULL,
  city_name INTEGER NOT NULL,
  state_name INTEGER NOT NULL,
  country_name INTEGER NOT NULL,
  UNIQUE(city_name,state_name,country_name)
)
CREATE TABLE User_Current_Cities(
  user_id INTEGER PRIMARY KEY,
  current_city_id INTEGER,
  FOREIGN KEY(user_id) REFERENCES Users
)
CREATE TABLE User_Hometown_Cities(
  user_id INTEGER PRIMARY KEY,
  hometown_city_id INTEGER,
  FOREIGN KEY(user_id) REFERENCES Users

)