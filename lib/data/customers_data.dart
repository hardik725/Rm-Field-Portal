import '../models/customer_model.dart';

const List<Customer> dummyCustomers = [
  Customer(cif: '88492014', 
  name: 'Amit Verma', 
  segment: 'Retail Banking', 
  status: CustomerStatus.hot, 
  location: 'Thane West', 
  mobile: '+91 98200 11111', 
  email: 'amit.verma@mail.com', 
  panStatus: 'Verified', 
  currentProduct: 'Home Loan', 
  eligibleLimit: '₹25,00,000'),
  
  Customer(cif: '88492015', 
  name: 'Priya Nair', 
  segment: 'Premium', 
  status: CustomerStatus.verified, 
  location: 'Andheri East', 
  mobile: '+91 98200 22222', 
  email: 'priya.nair@mail.com', 
  panStatus: 'Verified', 
  currentProduct: 'Credit Card', 
  eligibleLimit: '₹5,00,000'
  ),

  Customer(cif: '88492016', 
  name: 'Rohan Desai', 
  segment: 'SME', 
  status: CustomerStatus.pendingKyc, 
  location: 'Dadar',
   mobile: '+91 98200 33333', 
   email: 'rohan.desai@mail.com', 
   panStatus: 'Pending', 
   currentProduct: 'Business Loan', 
   eligibleLimit: '₹40,00,000'
   ),

  Customer(cif: '88492017', 
  name: 'Sneha Kulkarni', 
  segment: 'Retail Banking', 
  status: CustomerStatus.hot, 
  location: 'Powai', 
  mobile: '+91 98200 44444', 
  email: 'sneha.k@mail.com', 
  panStatus: 'Verified', 
  currentProduct: 'Personal Loan', 
  eligibleLimit: '₹8,00,000'
  ),

  Customer(cif: '88492018', 
  name: 'Vikram Singh', 
  segment: 'Premium', 
  status: CustomerStatus.verified, 
  location: 'Bandra', 
  mobile: '+91 98200 55555', 
  email: 'vikram.s@mail.com', 
  panStatus: 'Verified', 
  currentProduct: 'Savings Plus', 
  eligibleLimit: '₹12,00,000'
  ),

  Customer(cif: '88492019', 
  name: 'Meera Joshi',
   segment: 'Retail Banking', 
   status: CustomerStatus.closed, 
   location: 'Thane West', 
   mobile: '+91 98200 66666', 
   email: 'meera.j@mail.com', 
   panStatus: 'Verified', 
   currentProduct: 'Car Loan',
    eligibleLimit: '₹0'
    ),
];