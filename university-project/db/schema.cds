namespace edu.university;

using { cuid } from '@sap/cds/common';

/* Reusable Types */
type Email : String(100);
type Phone : String(15);
type Percentage : Decimal(5,2);
type GradePoint : Decimal(3,2);
type Semester : Integer;

/* Enums */
type Designation : String enum {
  Assistant;
  Associate;
  Full;
  Distinguished;
};

type EnrollmentStatus : String enum {
  Enrolled;
  Dropped;
  Completed;
};

type Grade : String enum {
  A; B; C; D; F;
};

type ExamType : String enum {
  Midterm;
  Final;
  Quiz;
  Assignment;
};

/* Entities */

entity Departments {
  key code : String;
  name : String;
  building : String;
  headProfessor : String;
  establishedYear : Integer;
}

entity Professors : cuid {
  firstName : String;
  lastName : String;
  email : Email;
  phone : Phone;
  department : Association to Departments;
  designation : Designation;
  joinDate : Date;
  salary : Decimal(10,2);
  officeRoom : String;
}

entity Courses {
  key code : String;
  title : String;
  description : String;
  credits : Integer;
  maxStudents : Integer;
  currentEnrolled : Integer default 0;
  semester : Semester;
  department : Association to Departments;
  professor : Association to Professors;
  schedule : String;
  roomNumber : String;
  isActive : Boolean default true;
}

entity Students : cuid {
  rollNumber : String;
  firstName : String;
  lastName : String;
  email : Email;
  phone : Phone;
  dateOfBirth : Date;
  admissionYear : Integer;
  cgpa : Decimal(3,2);
  department : Association to Departments;
  isActive : Boolean default true;
}

entity Enrollments {
  key student : Association to Students;
  key course : Association to Courses;

  enrollmentDate : Date;
  status : EnrollmentStatus default 'Enrolled';
  grade : Grade;
  gradePoints : GradePoint;
  attendancePercent : Percentage;
}

entity Exams : cuid {
  course : Association to Courses;
  examType : ExamType;
  examDate : Date;
  maxMarks : Integer;
  weightagePercent : Percentage;
}