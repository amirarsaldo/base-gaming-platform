const leaderboardList = document.getElementById('leaderboard');
const refreshButton = document.getElementById('refreshButton');

async function fetchLeaderboard() {
  try {
    const response = await fetch('../api/leaderboard.js');
    const data = await response.json();

    leaderboardList.innerHTML = data.players
      .map(player => `<li><strong>${player.name}</strong>: ${player.score}</li>`)
      .join('');
  } catch (error) {
    leaderboardList.innerHTML = '<li>Unable to load leaderboard.</li>';
    console.error(error);
  }
}

refreshButton.addEventListener('click', fetchLeaderboard);
fetchLeaderboard();
