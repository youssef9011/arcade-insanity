const express = require('express');
const path = require('path');
const fs = require('fs');

const app = express();
const PORT = process.env.PORT || 3000;

app.use(express.json());
app.use(express.static(__dirname));
app.use('/games', express.static(path.join(__dirname, 'games')));

const SCORES_FILE = path.join(__dirname, 'scores.json');

function readScores() {
  try {
    if (fs.existsSync(SCORES_FILE)) {
      return JSON.parse(fs.readFileSync(SCORES_FILE, 'utf8'));
    }
  } catch (e) { /* ignore */ }
  return [];
}

function writeScores(scores) {
  fs.writeFileSync(SCORES_FILE, JSON.stringify(scores, null, 2));
}

app.get('/api/scores', (req, res) => {
  const scores = readScores();
  scores.sort((a, b) => b.score - a.score);
  res.json(scores.slice(0, 10));
});

app.post('/api/scores', (req, res) => {
  const { name, score } = req.body;
  if (!name || typeof score !== 'number') {
    return res.status(400).json({ error: 'Name and score required' });
  }
  const scores = readScores();
  scores.push({ name: name.slice(0, 20), score, date: new Date().toISOString() });
  writeScores(scores);
  scores.sort((a, b) => b.score - a.score);
  res.json(scores.slice(0, 10));
});

app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'index.html'));
});

app.listen(PORT, () => {
  console.log(`ARCADE INSANITY running at http://localhost:${PORT}`);
  console.log(`20 insane arcade games ready to play!`);
});
