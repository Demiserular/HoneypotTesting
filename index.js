require('dotenv').config();
const express = require('express');
const app = express();

// Using environment variables (including honeypot credentials)
const port = process.env.PORT || 3000;
const dbUrl = process.env.DATABASE_URL;
const apiKey = process.env.STRIPE_SECRET_KEY;

app.get('/', (req, res) => {
  res.json({
    message: 'HoneyHub Demo App',
    environment: process.env.NODE_ENV,
    database: dbUrl ? 'Connected' : 'Not configured',
    api: apiKey ? 'Configured' : 'Not configured'
  });
});

app.listen(port, () => {
  console.log(\Demo app running on port \\);
  console.log(\Database: \\);
});
