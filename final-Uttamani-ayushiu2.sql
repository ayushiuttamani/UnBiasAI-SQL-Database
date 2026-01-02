/* =========================================================
   IS 455 – Class Project Final Submission
   Project Title: UnBiasAI – A Database System for AI Fairness Evaluation
   Student Name: Ayushi Uttamani
   NetID: ayushiu2
   Database System: MySQL
   Description:
   This SQL file contains the complete implementation of the
   UnBiasAI database system, including schema creation, data
   population, query execution, and database administration
   components.
   ========================================================= */
   
/* =========================================================
   SECTION 1: DATABASE SETUP
   Purpose:
   - Create and activate the UnBiasAI database
   - Ensure all tables are created in the correct schema
   ========================================================= */

CREATE DATABASE IF NOT EXISTS UnBiasAI;
USE UnBiasAI;

/* =========================================================
   SECTION 2: TABLE CREATION
   Purpose:
   - Implement the conceptual ERD into a relational schema
   - Define primary keys and foreign key constraints
   - Enforce referential integrity between entities
   ========================================================= */
   
#Table: Participant
CREATE TABLE Participant (
    Participant_ID VARCHAR(10) PRIMARY KEY,
    Age_Group VARCHAR(20),
    Gender VARCHAR(20) NOT NULL,
    Skin_Tone VARCHAR(20) NOT NULL
);

#Table: Media
CREATE TABLE Media (
    Media_ID VARCHAR(10) PRIMARY KEY,
    File_Name VARCHAR(100),
    Duration VARCHAR(20),
    Participant_ID VARCHAR(10),
    FOREIGN KEY (Participant_ID) REFERENCES Participant(Participant_ID)
);

#Table: Model
CREATE TABLE Model (
    Model_ID VARCHAR(10) PRIMARY KEY,
    Model_Name VARCHAR(50),
    Version VARCHAR(20),
    Source_Organization VARCHAR(50)
);


#Table: Prediction
CREATE TABLE Prediction (
    Prediction_ID VARCHAR(10) PRIMARY KEY,
    Media_ID VARCHAR(10),
    Model_ID VARCHAR(10),
    Predicted_Label VARCHAR(50),
    Confidence_Score DECIMAL(5,2),
    Correctness_Flag BOOLEAN,
    FOREIGN KEY (Media_ID) REFERENCES Media(Media_ID),
    FOREIGN KEY (Model_ID) REFERENCES Model(Model_ID)
);

#Table: Bias
CREATE TABLE Bias (
    Category_ID VARCHAR(10) PRIMARY KEY,
    Bias_Type VARCHAR(50),
    Description VARCHAR(255)
);

#Table: Evaluation
CREATE TABLE Evaluation (
    Eval_ID VARCHAR(10) PRIMARY KEY,
    Prediction_ID VARCHAR(10),
    Category_ID VARCHAR(10),
    Metric VARCHAR(50),
    FOREIGN KEY (Prediction_ID) REFERENCES Prediction(Prediction_ID),
    FOREIGN KEY (Category_ID) REFERENCES Bias(Category_ID)
);

# ---------------------------------------------------------
# Index Creation
# Purpose: Improve query performance on foreign key columns
# ---------------------------------------------------------

CREATE INDEX idx_media_participant 
ON Media(Participant_ID);

CREATE INDEX idx_prediction_media 
ON Prediction(Media_ID);

CREATE INDEX idx_prediction_model 
ON Prediction(Model_ID);

SHOW TABLES;

/* =========================================================
   SECTION 3: DATA POPULATION
   Purpose:
   - Insert representative sample data into all tables
   - Populate the database with sufficient records to
     demonstrate fairness analysis and query execution
   - Due to the large-scale nature of the original dataset,
     only metadata and representative records are inserted
   ========================================================= */

# Inserting sample Participant records
# Purpose: Populate demographic attributes used for fairness analysis
INSERT INTO Participant VALUES
('P001', '18-25', 'Female', 'Dark'),
('P002', '26-35', 'Male', 'Light'),
('P003', '36-45', 'Female', 'Medium'),
('P004', '18-25', 'Male', 'Dark'),
('P005', '46-55', 'Female', 'Light'),
('P006', '26-35', 'Male', 'Medium'),
('P007', '36-45', 'Female', 'Dark'),
('P008', '18-25', 'Male', 'Light'),
('P009', '26-35', 'Female', 'Medium'),
('P010', '46-55', 'Male', 'Dark'),
('P011', '18-25', 'Female', 'Light'),
('P012', '26-35', 'Male', 'Medium'),
('P013', '36-45', 'Female', 'Dark'),
('P014', '46-55', 'Male', 'Light'),
('P015', '26-35', 'Female', 'Medium');

SELECT * FROM Participant;

# Inserting sample Media records
# Purpose: Represent conversational media metadata linked to participants
INSERT INTO Media VALUES
('M001', 'video_001.mp4', '00:15', 'P001'),
('M002', 'video_002.mp4', '00:20', 'P002'),
('M003', 'video_003.mp4', '00:18', 'P003'),
('M004', 'video_004.mp4', '00:22', 'P004'),
('M005', 'video_005.mp4', '00:16', 'P005'),
('M006', 'video_006.mp4', '00:19', 'P006'),
('M007', 'video_007.mp4', '00:21', 'P007'),
('M008', 'video_008.mp4', '00:17', 'P008'),
('M009', 'video_009.mp4', '00:23', 'P009'),
('M010', 'video_010.mp4', '00:14', 'P010'),

('M011', 'video_011.mp4', '00:20', 'P001'),
('M012', 'video_012.mp4', '00:18', 'P003'),
('M013', 'video_013.mp4', '00:16', 'P005'),
('M014', 'video_014.mp4', '00:22', 'P007'),
('M015', 'video_015.mp4', '00:19', 'P009'),

('M016', 'video_016.mp4', '00:21', 'P011'),
('M017', 'video_017.mp4', '00:17', 'P012'),
('M018', 'video_018.mp4', '00:23', 'P013'),
('M019', 'video_019.mp4', '00:15', 'P014'),
('M020', 'video_020.mp4', '00:18', 'P015');

SELECT * FROM Media;

# Inserting sample Model records
# Purpose: Store AI model details for comparative performance evaluation
INSERT INTO Model VALUES
('MDL01', 'GPT-4 Turbo', 'v4.0', 'OpenAI'),
('MDL02', 'GPT-3.5', 'v3.5', 'OpenAI'),
('MDL03', 'Gemini', 'v1.0', 'Google'),
('MDL04', 'Claude', 'v2.0', 'Anthropic'),
('MDL05', 'LLaMA', 'v2.0', 'Meta');

SELECT * FROM Model;

# Inserting Prediction records
# Purpose: Capture AI model outputs, confidence scores, and correctness flags
INSERT INTO Prediction VALUES
('PR001', 'M001', 'MDL01', 'Happy', 0.92, TRUE),
('PR002', 'M002', 'MDL01', 'Neutral', 0.85, TRUE),
('PR003', 'M003', 'MDL02', 'Sad', 0.78, FALSE),
('PR004', 'M004', 'MDL02', 'Happy', 0.81, TRUE),
('PR005', 'M005', 'MDL03', 'Neutral', 0.69, FALSE),

('PR006', 'M006', 'MDL03', 'Happy', 0.88, TRUE),
('PR007', 'M007', 'MDL04', 'Sad', 0.74, FALSE),
('PR008', 'M008', 'MDL04', 'Neutral', 0.83, TRUE),
('PR009', 'M009', 'MDL05', 'Happy', 0.91, TRUE),
('PR010', 'M010', 'MDL05', 'Sad', 0.67, FALSE),

('PR011', 'M011', 'MDL01', 'Neutral', 0.79, TRUE),
('PR012', 'M012', 'MDL02', 'Happy', 0.86, TRUE),
('PR013', 'M013', 'MDL03', 'Sad', 0.72, FALSE),
('PR014', 'M014', 'MDL04', 'Neutral', 0.84, TRUE),
('PR015', 'M015', 'MDL05', 'Happy', 0.90, TRUE);

INSERT INTO Prediction VALUES
('PR016', 'M016', 'MDL01', 'Happy', 0.89, TRUE),
('PR017', 'M017', 'MDL01', 'Sad', 0.76, FALSE),
('PR018', 'M018', 'MDL02', 'Neutral', 0.82, TRUE),
('PR019', 'M019', 'MDL02', 'Happy', 0.91, TRUE),
('PR020', 'M020', 'MDL03', 'Sad', 0.68, FALSE),

('PR021', 'M006', 'MDL04', 'Neutral', 0.80, TRUE),
('PR022', 'M007', 'MDL05', 'Happy', 0.87, TRUE),
('PR023', 'M008', 'MDL03', 'Sad', 0.70, FALSE),
('PR024', 'M009', 'MDL04', 'Neutral', 0.83, TRUE),
('PR025', 'M010', 'MDL05', 'Happy', 0.92, TRUE);

INSERT INTO Prediction VALUES
('PR026', 'M011', 'MDL02', 'Happy', 0.88, TRUE),
('PR027', 'M012', 'MDL03', 'Neutral', 0.75, FALSE),
('PR028', 'M013', 'MDL04', 'Sad', 0.71, FALSE),
('PR029', 'M014', 'MDL05', 'Happy', 0.90, TRUE),
('PR030', 'M015', 'MDL01', 'Neutral', 0.84, TRUE),

('PR031', 'M016', 'MDL02', 'Sad', 0.69, FALSE),
('PR032', 'M017', 'MDL03', 'Happy', 0.86, TRUE),
('PR033', 'M018', 'MDL04', 'Neutral', 0.81, TRUE),
('PR034', 'M019', 'MDL05', 'Sad', 0.73, FALSE),
('PR035', 'M020', 'MDL01', 'Happy', 0.93, TRUE);

SELECT * FROM Prediction;

# Inserting Bias categories
# Purpose: Define fairness dimensions such as gender, skin tone, and age bias
INSERT INTO Bias VALUES
('B01', 'Gender Bias', 'Differences in model performance across gender groups'),
('B02', 'Skin Tone Bias', 'Differences in model accuracy across skin tone categories'),
('B03', 'Age Bias', 'Differences in prediction accuracy across age groups');

SELECT * FROM Bias;

# Inserting Evaluation records
# Purpose: Link predictions to bias categories and record fairness metrics
INSERT INTO Evaluation VALUES
('E001', 'PR001', 'B01', 'No Disparity'),
('E002', 'PR002', 'B02', 'Low Disparity'),
('E003', 'PR003', 'B01', 'High Disparity'),
('E004', 'PR004', 'B03', 'No Disparity'),
('E005', 'PR005', 'B02', 'High Disparity'),

('E006', 'PR006', 'B01', 'No Disparity'),
('E007', 'PR007', 'B02', 'High Disparity'),
('E008', 'PR008', 'B03', 'Low Disparity'),
('E009', 'PR009', 'B01', 'No Disparity'),
('E010', 'PR010', 'B02', 'High Disparity'),

('E011', 'PR011', 'B03', 'Low Disparity'),
('E012', 'PR012', 'B01', 'No Disparity'),
('E013', 'PR013', 'B02', 'High Disparity'),
('E014', 'PR014', 'B03', 'No Disparity'),
('E015', 'PR015', 'B01', 'Low Disparity');

INSERT INTO Evaluation VALUES
('E016', 'PR016', 'B01', 'No Disparity'),
('E017', 'PR017', 'B02', 'High Disparity'),
('E018', 'PR018', 'B03', 'Low Disparity'),
('E019', 'PR019', 'B01', 'No Disparity'),
('E020', 'PR020', 'B02', 'High Disparity'),

('E021', 'PR021', 'B03', 'Low Disparity'),
('E022', 'PR022', 'B01', 'No Disparity'),
('E023', 'PR023', 'B02', 'High Disparity'),
('E024', 'PR024', 'B03', 'No Disparity'),
('E025', 'PR025', 'B01', 'Low Disparity');

INSERT INTO Evaluation VALUES
('E026', 'PR026', 'B01', 'No Disparity'),
('E027', 'PR027', 'B02', 'High Disparity'),
('E028', 'PR028', 'B03', 'Low Disparity'),
('E029', 'PR029', 'B01', 'No Disparity'),
('E030', 'PR030', 'B03', 'Low Disparity'),

('E031', 'PR031', 'B02', 'High Disparity'),
('E032', 'PR032', 'B01', 'No Disparity'),
('E033', 'PR033', 'B03', 'No Disparity'),
('E034', 'PR034', 'B02', 'High Disparity'),
('E035', 'PR035', 'B01', 'Low Disparity');


SELECT * FROM Evaluation;


/* =========================================================
   SECTION 4: QUERY EXECUTION
   Purpose:
   - Execute analytical queries to support user requirements
   - Demonstrate fairness analysis, model evaluation, and
     demographic-based insights
   ========================================================= */

# Query 1: Analyze demographic representation by skin tone
# Purpose: Establish demographic distribution to support fairness analysis
SELECT Skin_Tone,
       COUNT(*) AS Participant_Count
FROM Participant
GROUP BY Skin_Tone;


# Query 2: Identify AI models with high error rates
# Purpose: Detect potentially biased or underperforming models
SELECT m.Model_Name,
       COUNT(*) AS Total_Predictions,
       SUM(CASE WHEN p.Correctness_Flag = FALSE THEN 1 ELSE 0 END) AS Incorrect_Predictions,
       ROUND(
           SUM(CASE WHEN p.Correctness_Flag = FALSE THEN 1 ELSE 0 END) / COUNT(*) * 100,
           2
       ) AS Error_Rate_Percent
FROM Prediction p
JOIN Model m ON p.Model_ID = m.Model_ID
GROUP BY m.Model_Name
HAVING Error_Rate_Percent > 30;

# Query 3: Evaluate confidence disparities across gender groups
# Purpose: Examine whether model confidence varies by gender
SELECT pt.Gender,
       ROUND(AVG(p.Confidence_Score), 2) AS Avg_Confidence
FROM Prediction p
JOIN Media m ON p.Media_ID = m.Media_ID
JOIN Participant pt ON m.Participant_ID = pt.Participant_ID
GROUP BY pt.Gender;

# Query 4: Summarize fairness outcomes by bias category
# Purpose: Assess the frequency and severity of bias across fairness dimensions
SELECT b.Bias_Type,
       e.Metric AS Fairness_Level,
       COUNT(*) AS Occurrence_Count
FROM Evaluation e
JOIN Bias b ON e.Category_ID = b.Category_ID
GROUP BY b.Bias_Type, e.Metric
ORDER BY b.Bias_Type, Occurrence_Count DESC;

/* =========================================================
   SECTION 5: DATABASE ADMINISTRATION
   Purpose:
   - Create stored procedures to support monitoring,
     evaluation, and maintenance of the database system
   - Procedures align with lessons on database administration
   ========================================================= */
#Stored Procedure 1: GetBiasSummary
#Purpose: Monitor fairness metrics across bias categories

DELIMITER $$

CREATE PROCEDURE GetBiasSummary()
BEGIN
    SELECT b.Bias_Type,
           e.Metric AS Fairness_Level,
           COUNT(*) AS Occurrence_Count
    FROM Evaluation e
    JOIN Bias b ON e.Category_ID = b.Category_ID
    GROUP BY b.Bias_Type, e.Metric
    ORDER BY b.Bias_Type, Occurrence_Count DESC;
END$$

DELIMITER ;

#Stored Procedure 2: GetModelErrorRates
#Purpose: Monitor AI model performance and error rates
DELIMITER $$

CREATE PROCEDURE GetModelErrorRates()
BEGIN
    SELECT m.Model_Name,
           COUNT(*) AS Total_Predictions,
           SUM(CASE WHEN p.Correctness_Flag = FALSE THEN 1 ELSE 0 END) AS Incorrect_Predictions,
           ROUND(
               SUM(CASE WHEN p.Correctness_Flag = FALSE THEN 1 ELSE 0 END) / COUNT(*) * 100,
               2
           ) AS Error_Rate_Percent
    FROM Prediction p
    JOIN Model m ON p.Model_ID = m.Model_ID
    GROUP BY m.Model_Name;
END$$

DELIMITER ;

#Stored Procedure 3: DatabaseSnapshot
#Purpose: Provide a summary of table sizes for monitoring and backup preparation
DELIMITER $$

CREATE PROCEDURE DatabaseSnapshot()
BEGIN
    SELECT 'Participant' AS Table_Name, COUNT(*) AS Record_Count FROM Participant
    UNION
    SELECT 'Media', COUNT(*) FROM Media
    UNION
    SELECT 'Model', COUNT(*) FROM Model
    UNION
    SELECT 'Prediction', COUNT(*) FROM Prediction
    UNION
    SELECT 'Bias', COUNT(*) FROM Bias
    UNION
    SELECT 'Evaluation', COUNT(*) FROM Evaluation;
END$$

DELIMITER ;

/* =========================================================
   SECTION 6: STORED PROCEDURE EXECUTION
   Purpose:
   - Execute stored procedures to verify correctness
   - Outputs are used for reporting and system evaluation
   ========================================================= */
CALL GetBiasSummary();
CALL GetModelErrorRates();
CALL DatabaseSnapshot();
















