const express = require('express');
const app = express();

app.get('/', (req, res) => {
  res.send('✅ Production DevSecOps App Running');
});

app.listen(3000, () => console.log('Running on 3000'));
