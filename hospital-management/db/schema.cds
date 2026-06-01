namespace hospital.management;

using { cuid } from '@sap/cds/common';

type Name : String(100);
type Phone : String(15);
type Email : String(100);
type Amount : Decimal(10,2);
type MedicalNote : String(500);

type Gender : String enum {
    Male;
    Female;
    Other;
};

type BloodGroup : String enum {
    APlus = 'A+';
    BPlus = 'B+';
    OPlus = 'O+';
    ABPlus = 'AB+';
    AMinus = 'A-';
    BMinus = 'B-';
    OMinus = 'O-';
    ABMinus = 'AB-';
};

type AppointmentStatus : String enum {
    Scheduled;
    Completed;
    Cancelled;
    NoShow;
};

entity Departments : cuid {
    name        : Name;
    floor       : Integer;
    head        : String;
    capacity    : Integer;
    phone       : Phone;
    isActive    : Boolean default true;
}

entity Doctors : cuid {
    firstName       : Name;
    lastName        : Name;
    specialization  : String;
    qualification   : String;
    experience      : Integer;
    fee             : Amount;
    department      : Association to Departments;
    phone           : Phone;
    email           : Email;
    availableDays   : String;
    isActive        : Boolean default true;
}

entity Patients : cuid {
    firstName        : Name;
    lastName         : Name;
    dateOfBirth      : Date;
    gender           : Gender;
    bloodGroup       : BloodGroup;
    phone            : Phone;
    email            : Email;
    address          : String;
    emergencyContact : Phone;
    registrationDate : Date;
}

entity Appointments : cuid {
    patient         : Association to Patients;
    doctor          : Association to Doctors;
    appointmentDate : Date;
    appointmentTime : Time;
    status          : AppointmentStatus default 'Scheduled';
    reason          : String;
    notes           : MedicalNote;
    fee             : Amount;
}

entity MedicalRecords : cuid {
    patient      : Association to Patients;
    doctor       : Association to Doctors;
    appointment  : Association to Appointments;
    diagnosis    : String;
    prescription : String;
    testRecommended : String;
    recordDate   : Date;
}
