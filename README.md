# Intern Bonus & Evaluation Management System

A comprehensive web-based management system built with **ASP.NET Web Forms**, **C#**, and **SQL Server** to streamline intern performance tracking, bonus point allocation, automated notifications, and bilingual training evaluations.

---

## Key Features

### 1. Role-Based Security & Authentication
- Powered by **ASP.NET Membership Provider** with dedicated portals and access control for **Supervisors (Admins)** and **Interns**.
- Automated credential synchronization between profile records and security tables (`aspnet_Users` & `aspnet_Membership`).

### 2. Intern & Bonus Management (Admin Portal)
- Full **CRUD operations** (Create, Read, Update, Delete) with client-side and server-side validation.
- **Bulk Intern Import**: Upload and parse `.xlsx` spreadsheets using **ClosedXML** with duplicate detection and relational mapping (`University` & `Major`).
- **Automated Email Notifications**: Real-time email alerts sent to interns via **Gmail SMTP** whenever new bonus points are awarded.
- **Data Export**: Export bonus logs and reports directly to **Excel**, **Word**, and **PDF (iTextSharp)**.

### 3. Bilingual Survey & Evaluation Engine
- **Survey Builder**: Supervisors can create dynamic surveys and questions supporting both **Arabic** and **English**.
- **Intern Survey Portal**: Dedicated interface allowing interns to fill out and submit survey responses using interactive controls (`RadioButtonList` & `CheckBoxList`).
- **Analytics Dashboard**: Visual breakdown of response percentages, distribution charts, and detailed feedback logs using `Repeater` and `GridView` controls.

---

## Tech Stack

- **Backend**: C#, ASP.NET Web Forms (.NET Framework 4.7.2 / 4.8), ADO.NET
- **Database**: Microsoft SQL Server, T-SQL
- **Frontend**: HTML5, CSS3, Bootstrap, AJAX (`UpdatePanel`)
- **Libraries & Tools**:
  - `ClosedXML` & `DocumentFormat.OpenXml` (Excel import/export)
  - `iTextSharp` (PDF report generation)
  - `System.Net.Mail` (SMTP email notifications)

---

## Database Architecture

The system uses a normalized relational database schema consisting of:
- **Core Tables**: `intern`, `internBonus`, `bonusCriteria`, `university`, `major`, `gender`
- **Survey Tables**: `internSurvey`, `internQuestion`, `internQuestionOption`, `internSurveyResponse`, `surveyQuestion`, `surveyAnswer`, `surveyUserAnswer`
- **Security Tables**: Standard ASP.NET Membership schema (`aspnet_Users`, `aspnet_Membership`, `aspnet_Roles`, `aspnet_UsersInRoles`)

---
## Screenshots

### 1. Login & Authentication Portal
<img width="1277" height="669" alt="Screenshot 2026-12-09 234922" src="https://github.com/user-attachments/assets/6d72fe5a-615f-4ee3-bb40-af3a9f1133b8" />

### 2. Admin Bonus Dashboard & Data Export (Excel, Word, PDF)
<img width="1274" height="674" alt="Screenshot 2026-12-09 235048" src="https://github.com/user-attachments/assets/4d5a1c59-52c7-488c-9ffd-048a4ef6d1b5" />
<img width="1276" height="679" alt="Screenshot 2026-12-09 235628" src="https://github.com/user-attachments/assets/b903a8de-9764-42ad-9609-4e3d0656172f" />

### 3. Manage Interns & Bulk Excel Import
<img width="1278" height="682" alt="Screenshot 2026-12-09 235719" src="https://github.com/user-attachments/assets/4f7e904e-4da2-4c7a-993d-6e3ba5d1c2e3" />
<img width="1273" height="680" alt="Screenshot 2026-12-09 235117" src="https://github.com/user-attachments/assets/460f12a8-4622-4b91-a7dd-79cd1218aff0" />


### 4. Automated SMTP Email Notification
<img width="711" height="406" alt="Screenshot 2026-12-09 235311" src="https://github.com/user-attachments/assets/e45da76b-5680-4cb9-a364-7c9b89989d6f" />


### 5. Intern Portal & Bilingual Survey (Arabic / English)
<img width="1279" height="670" alt="Screenshot 2026-12-09 235350" src="https://github.com/user-attachments/assets/a525ef09-2a35-43d3-b60d-5eb58256e9ab" />
<img width="1271" height="659" alt="Screenshot 2026-12-09 235425" src="https://github.com/user-attachments/assets/9b8a9d4a-ea51-4d92-9013-4f99692e3454" />
<img width="1275" height="659" alt="Screenshot 2026-12-09 235410" src="https://github.com/user-attachments/assets/6ae3274f-b473-47e6-b807-d0c56474fb8f" />

### 6. Survey Analytics & Detailed Responses
<img width="1279" height="681" alt="Screenshot 2026-12-10 000632" src="https://github.com/user-attachments/assets/6a998286-53c4-4c2c-a755-0a13be3e90e0" />

### 7. Relational Database Architecture (ERD)
<img width="1157" height="516" alt="Screenshot 2026-12-10 000025" src="https://github.com/user-attachments/assets/c45f81cc-4b6a-48ae-b868-0992fe3ddf71" />

