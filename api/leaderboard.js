const leaderboard = {
  players: [
    { name: 'Nova', score: 9800 },
    { name: 'Echo', score: 8450 },
    { name: 'Blaze', score: 7900 }
  ]
};

module.exports = (req, res) => {
  res.setHeader('Content-Type', 'application/json');
  res.end(JSON.stringify(leaderboard, null, 2));
};
