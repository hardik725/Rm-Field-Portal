enum CustomerStatus { hot, verified, pendingKyc, closed }

const dummyCustomers = [
  {
    'cif': '88492014',
    'name': 'Amit Verma',
    'segment': 'Retail Banking',
    'status': CustomerStatus.hot,
    'location': 'Thane West',
    'mobile': '+91 98200 11111',
    'email': 'amit.verma@mail.com',
    'panStatus': 'Verified',
    'currentProduct': 'Home Loan',
    'eligibleLimit': '₹25,00,000',
  }
  ,
  {
    'cif': '88492015',
    'name': 'Priya Nair',
    'segment': 'Premium',
    'status': CustomerStatus.verified,
    'location': 'Andheri East',
    'mobile': '+91 98200 22222',
    'email': 'priya.nair@mail.com',
    'panStatus': 'Verified',
    'currentProduct': 'Credit Card',
    'eligibleLimit': '₹5,00,000',
  }
];