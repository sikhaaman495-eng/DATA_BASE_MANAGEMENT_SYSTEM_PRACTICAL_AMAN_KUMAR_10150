// Practical 5 Part B: Hospital Management System (MongoDB)
// Run in mongosh: load("practical5_hospital_mongodb.js")

db = db.getSiblingDB("HospitalDB");

db.patients.insertMany([
  { patient_id: 1, name: "Ani", age: 20, gender: "Male" },
  { patient_id: 2, name: "Priya", age: 22, gender: "Female" },
  { patient_id: 3, name: "Rahul", age: 25, gender: "Male" },
  { patient_id: 4, name: "Sneha", age: 21, gender: "Female" },
  { patient_id: 5, name: "Aman", age: 30, gender: "Male" }
]);

db.doctors.insertMany([
  { doctor_id: 1, name: "Dr. Mehta", specialization: "Cardiology" },
  { doctor_id: 2, name: "Dr. Singh", specialization: "Neurology" },
  { doctor_id: 3, name: "Dr. Khan", specialization: "Orthopedics" },
  { doctor_id: 4, name: "Dr. Rao", specialization: "Pediatrics" },
  { doctor_id: 5, name: "Dr. Das", specialization: "Dermatology" }
]);

db.appointments.insertMany([
  { appointment_id: 101, patient_id: 1, doctor_id: 1, date: "2026-12-22" },
  { appointment_id: 102, patient_id: 2, doctor_id: 2, date: "2026-12-23" },
  { appointment_id: 103, patient_id: 3, doctor_id: 3, date: "2026-12-24" },
  { appointment_id: 104, patient_id: 4, doctor_id: 4, date: "2026-12-25" },
  { appointment_id: 105, patient_id: 5, doctor_id: 5, date: "2026-12-26" }
]);

print("All patients:");
printjson(db.patients.find().toArray());

print("Patient with patient_id 1:");
printjson(db.patients.find({ patient_id: 1 }).toArray());

db.patients.updateOne({ patient_id: 1 }, { $set: { age: 21 } });
db.patients.deleteOne({ patient_id: 5 });

print("Appointments per doctor (aggregation):");
printjson(db.appointments.aggregate([
  { $group: { _id: "$doctor_id", total_appointments: { $sum: 1 } } },
  { $sort: { _id: 1 } }
]).toArray());

print("Average patient age (aggregation):");
printjson(db.patients.aggregate([
  { $group: { _id: null, average_age: { $avg: "$age" } } }
]).toArray());
