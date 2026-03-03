const express = require('express');
const _ = require('lodash');
const jwt = require('jsonwebtoken');

const app = express();
const PORT = 3000;

app.use(express.json());

app.get('/', (req, res) => {
  res.json({ message: 'Vulnerable test app is running' });
});

app.get('/health', (req, res) => {
  res.json({ status: 'ok' });
});

app.post('/merge', (req, res) => {
  const target = {};
  _.merge(target, req.body);
  res.json(target);
});

app.post('/token', (req, res) => {
  const { username } = req.body;
  const token = jwt.sign({ username }, 'hardcoded-secret-key');
  res.json({ token });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
