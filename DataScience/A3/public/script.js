const enterButton = document.getElementById('enterButton');
const textField = document.getElementById('guess');
const displayedHighscore = document.getElementById('highscore');
const message = document.getElementById('message');
const numberOfGuessesShown = document.getElementById('numGuesses');
const guessListShown = document.getElementById('guessList');
const list = document.getElementById('list');

list.style.display = 'none';

var highscoreValue;
var randomNum;
var currentGuess;
var numberOfGuesses = 0;
var guessList = [];

/**
 * Event listener for the enter button click event.
 */
enterButton.addEventListener('click', () => {
  if (list.style.display === 'none') {
    list.style.display = 'block';
  }
  currentGuess = parseInt(textField.value);
  guessList.push(' ' + currentGuess + ' ');
  checkValue();
  textField.value = '';
  guessListShown.textContent = guessList;
});

/**
 * Event listener for the keydown event, triggers the enter button click when Enter key is pressed.
 * @param {KeyboardEvent} event - The keyboard event object.
 */
document.addEventListener('keydown', (event) => {
  if (event.key === 'Enter') {
    enterButton.click();
  }
});

/**
 * Checks the current guess against the random number and updates the message accordingly.
 */
function checkValue() {
  numberOfGuesses++;
  numberOfGuessesShown.textContent = numberOfGuesses;
  if(parseInt(currentGuess) === parseInt(randomNum)) {
    winningFunction();
  } else if(parseInt(currentGuess) > parseInt(randomNum)) {
    message.textContent = 'Too High! Try Again';
  } else if(parseInt(currentGuess) < parseInt(randomNum)) {
    message.textContent = 'Too Low! Try Again';
  } else {
    message.textContent = 'Please Try a Number.';
  }
}

/**
 * Executes when the correct guess is made, updates the highscore if needed, and resets the game.
 */
function winningFunction() {
  message.textContent = `Correct! You Won in ${numberOfGuesses} guesses`;
  guessList = [];
  if (numberOfGuesses < highscoreValue) {
    setHighscore(numberOfGuesses);
    highscoreValue = numberOfGuesses;
    displayedHighscore.textContent = highscoreValue;
    message.textContent = `Wow, new highscore of ${numberOfGuesses}`
  }
  getRandomNum();
  numberOfGuesses = 0;
  numberOfGuessesShown.textContent = 0;
  list.style.display = 'none';
}

/**
 * Generates a random number between 0 and 100.
 */
function getRandomNum() {
  randomNum = Math.floor(Math.random() * 101);
  console.log(randomNum);
}

/**
 * Fetches the highscore from the server and updates the displayed highscore.
 */
async function getHighscore() {
  const response = await fetch('/highscore');
  const highscore = await response.text(); // Extract the text content from the response
  highscoreValue = parseInt(highscore);
  displayedHighscore.textContent = highscoreValue;
}

/**
 * Sends the new highscore to the server to be updated.
 */
async function setHighscore() {
  await fetch('/highscore', {
    method: 'POST',
    headers: {'Content-Type': 'text/plain'}, 
    body: numberOfGuesses.toString()
  });
}

/**
 * Runs functions on page load to get the highscore and a new random number.
 */
document.addEventListener('DOMContentLoaded', () => {
  getHighscore(); 
  getRandomNum(); 
});
