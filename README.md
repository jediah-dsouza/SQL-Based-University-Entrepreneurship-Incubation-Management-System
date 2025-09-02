# 🎓 University Entrepreneurship Incubation Management System  

This project is a **SQL-based database system** designed to manage a **University Entrepreneurship Incubation Center**. It models and tracks startups, students, mentors, funding rounds, infrastructure, training sessions, and investors involved in the incubation process.  

# 📌 Features  
- **Startups Management** – Tracks startups, their industry, and current growth phase.  
- **Students & Research Assistants** – Associates students with startups.  
- **Mentors & Expertise Domains** – Assigns mentors to startups and manages their areas of expertise.  
- **Evaluations & Funding** – Stores mentor evaluation reports and links them to funding decisions.  
- **Infrastructure Allocation** – Manages labs, offices, and their allocation to startups.  
- **Training & Attendance** – Records training sessions and student attendance.  
- **Investors** – Keeps details of investors and their investment focus.  

# 🗂️ Database Schema  
The system consists of the following main tables:  
1. **Startups**  
2. **Students**  
3. **Mentors**  
4. **Mentor_Assignments**  
5. **Evaluation_Reports**  
6. **Funding_Rounds**  
7. **Infrastructure**  
8. **Infra_Allocations**  
9. **Training_Sessions**  
10. **Attendance**  
11. **Domains**  
12. **Mentor_Domains**  
13. **Startup_Industries**  
14. **Investors**  

# 🛠️ Tech Stack  
- **Database:** Microsoft SQL Server / MySQL (compatible)  
- **Language:** SQL  

# 🚀 How to Use  
1. Open the SQL script in your preferred SQL editor (SSMS, MySQL Workbench, etc.).  
2. Run the script to:  
   - Create tables with constraints.  
   - Insert sample data for testing.  
3. Execute provided **SELECT queries** to view data.  

# 📊 Example Queries  
- View all startups:  
  ```sql
  SELECT * FROM Startups;
  ```
- Check funding rounds:  
  ```sql
  SELECT * FROM Funding_Rounds;
  ```
- List training sessions and attendance:  
  ```sql
  SELECT ts.title, s.name  
  FROM Training_Sessions ts  
  JOIN Attendance a ON ts.session_id = a.session_id  
  JOIN Students s ON a.student_id = s.student_id;
  ```

## 📖 Sample Data Included  
 Startups (e.g., *EcoTech Solutions, MediAI Health*)  
 Students & Research Assistants  
 Mentors with domains of expertise  
 Funding rounds with approval status  
 Infrastructure allocations (labs, offices)  
 Training sessions & attendance  
 Investors and their focus areas  


