/**
 * Retrieves the score display element by its ID.
 * @type {HTMLElement}
 */
const scoreDisplay = document.getElementById('scoreID');

/**
 * Retrieves the image element by its ID.
 * @type {HTMLElement}
 */
const image = document.getElementById('imageID');

/**
 * Retrieves the help button and list by their IDs.
 * @type {HTMLElement}
 */
const help = document.getElementById('help');
const helpList = document.getElementById('helpList');

/**
 * Tracks the state of the help list (shown or hidden).
 * @type {boolean}
 */
let helpListIsShown = false;

/**
 * Retrieves the upgrade button elements by their IDs.
 * @type {HTMLElement}
 */
const upgrade1 = document.getElementById('upgrade1');
const upgrade2 = document.getElementById('upgrade2');
const upgrade3 = document.getElementById('upgrade3');
const upgrade4 = document.getElementById('upgrade4');

/**
 * Retrieves the auto upgrade button elements by their IDs.
 * @type {HTMLElement}
 */
const upgrade1A = document.getElementById('upgrade1A');
const upgrade2A = document.getElementById('upgrade2A');
const upgrade3A = document.getElementById('upgrade3A');
const upgrade4A = document.getElementById('upgrade4A');

/**
 * Retrieves the cost display elements for each upgrade by their IDs.
 * @type {HTMLElement}
 */
const upgrade1cost = document.getElementById('upgrade1Cost');
const upgrade2cost = document.getElementById('upgrade2Cost');
const upgrade3cost = document.getElementById('upgrade3Cost');
const upgrade4cost = document.getElementById('upgrade4Cost');

/**
 * Retrieves the cost display elements for auto upgrades by their IDs.
 * @type {HTMLElement}
 */
const autoUpgrade1cost = document.getElementById('upgrade1Acost');
const autoUpgrade2cost = document.getElementById('upgrade2Acost');
const autoUpgrade3cost = document.getElementById('upgrade3Acost');
const autoUpgrade4cost = document.getElementById('upgrade4Acost');

/**
 * Retrieves the court upgrade button elements by their IDs.
 * @type {HTMLElement}
 */
const courtU1 = document.getElementById('u1');
const courtU2 = document.getElementById('u2');
const courtU3 = document.getElementById('u3');
const courtU4 = document.getElementById('u4');

/**
 * Retrieves the themed unlockable elements by their IDs.
 * @type {HTMLElement}
 */
const orange = document.getElementById('orange');
const purple = document.getElementById('purple');
const candy = document.getElementById('candy');
const gum = document.getElementById('gum');

/**
 * Retrieves the ball elements by their IDs.
 * @type {HTMLElement}
 */
const orangeBall = document.getElementById('orangeBall');
const wolvesBall = document.getElementById('wolvesBall');

/**
 * Retrieves the ball upgrade button elements by their IDs.
 * @type {HTMLElement}
 */
const ball1 = document.getElementById('b1');
const ball2 = document.getElementById('b2');

/**
 * Constants representing ball upgrade costs.
 * @type {number}
 */
const ball1UCost = 0;
const ball2UCost = 100000;

/**
 * Boolean variables indicating whether ball upgrades are unlocked.
 * @type {boolean}
 */
let ballUpgrade1Unlocked = true;
let ballUpgrade2Unlocked = false;

/**
 * Constants representing upgrade requirements for various upgrades.
 * @type {number}
 */
let upgrade1req = 50;
let upgrade2req = 500;
let upgrade3req = 10000;
let upgrade4req = 250000;

/**
 * Constants representing auto upgrade requirements.
 * @type {number}
 */
let autoUpgrade1req = 1000;
let autoUpgrade2req = 75000;
let autoUpgrade3req = 1000000000;
let autoUpgrade4req = 999999;

/**
 * Constants representing court upgrade costs.
 * @type {number}
 */
const court1UpgradeCost = 0;
const court2UpgradeCost = 500;
const court3UpgradeCost = 2500;
const court4UpgradeCost = 10000;

/**
 * Boolean variables indicating whether court upgrades are unlocked.
 * @type {boolean}
 */
let courtUpgrade1Unlocked = true;
let courtUpgrade2Unlocked = false;
let courtUpgrade3Unlocked = false;
let courtUpgrade4Unlocked = false;

/**
 * Retrieves the click strength and clicks per second (cps) display elements.
 * @type {HTMLElement}
 */
const clickStrength = document.getElementById('clickStrength');
const clicksPS = document.getElementById('cps');

/**
 * Variables representing game state values.
 * @type {number}
 */
let score = 0;
let increment = 1;
let clicksPerSec = 0;

/**
 * Boolean to track if auto clicker is active.
 * @type {boolean}
 */
let isClickingAuto = false;

/**
 * Variable for storing the auto clicker interval.
 * @type {number|undefined}
 */
let clickerVar;

/**
 * Starts the auto clicker, incrementing the score by clicksPerSec every second.
 */
function startAutoClicker() {
  clickerVar = setInterval(function() {
    score += clicksPerSec;
    console.log('ticking');
    update();
  }, 1000);
}

/**
 * Stops the auto clicker by clearing the interval.
 */
function stopAutoClicker() {
  clearInterval(clickerVar);
}

/**
 * Updates the score display and checks button colors.
 */
function update() {
  scoreDisplay.textContent = score;
  checkColors();
}

/**
 * Checks if the score has reached infinity, stops the auto clicker, and shows an alert if the player has won.
 */
function checkInfinity() {
  if (score === Infinity) {
    if (isClickingAuto) {
      stopAutoClicker();
    }
    alert('Congratulations, You Won!!!');
    console.log("You Won!");
  }
}

/**
 * Changes the background color of upgrade buttons based on score and requirements.
 * @param {HTMLElement} upgradeButton - The button to change the background color of.
 * @param {number} upgradeReq - The score requirement for the upgrade.
 */
function colorChecker(upgradeButton, upgradeReq) {
  if (score >= upgradeReq) {
    upgradeButton.style.backgroundColor = 'lightgreen';
  } else {
    upgradeButton.style.backgroundColor = 'gray';
  }
}

/**
 * Changes the background color of court upgrade buttons based on score, requirements, and unlock status.
 * @param {HTMLElement} upgradeButton - The button to change the background color of.
 * @param {number} upgradeReq - The score requirement for the court upgrade.
 * @param {boolean} x - The unlock status of the court upgrade.
 */
function colorCheckerCourt(upgradeButton, upgradeReq, x) {
  if (score >= upgradeReq || x) {
    upgradeButton.style.backgroundColor = 'lightgreen';
  } else {
    upgradeButton.style.backgroundColor = 'gray';
  }
}

/**
 * Calls the colorChecker functions to update the background colors of all upgrade buttons based on score and requirements.
 */
function checkColors() {
  colorChecker(upgrade1, upgrade1req);
  colorChecker(upgrade2, upgrade2req);
  colorChecker(upgrade3, upgrade3req);
  colorChecker(upgrade4, upgrade4req);
  colorChecker(upgrade1A, autoUpgrade1req);
  colorChecker(upgrade2A, autoUpgrade2req);
  colorChecker(upgrade3A, autoUpgrade3req);
  colorChecker(upgrade4A, autoUpgrade4req);
  colorCheckerCourt(courtU1, court1UpgradeCost, courtUpgrade1Unlocked);
  colorCheckerCourt(courtU2, court2UpgradeCost, courtUpgrade2Unlocked);
  colorCheckerCourt(courtU3, court3UpgradeCost, courtUpgrade3Unlocked);
  colorCheckerCourt(courtU4, court4UpgradeCost, courtUpgrade4Unlocked);
  colorCheckerCourt(ball1, ball1UCost, ballUpgrade1Unlocked);
  colorCheckerCourt(ball2, ball2UCost, ballUpgrade2Unlocked);
}

/**
 * Increases the score by the increment value when the image is clicked.
 * Updates the score display and checks for color or infinity conditions.
 */
image.addEventListener('click', function() {
  score += increment;
  scoreDisplay.textContent = score;
  checkColors();
  checkInfinity();
});

/**
 * Handles the first manual upgrade, which increases the click strength by 1.
 * Deducts the upgrade cost from the score and updates the cost for the next upgrade.
 */
upgrade1.addEventListener('click', function() {
  if (score >= upgrade1req) {
    score -= upgrade1req;
    increment += 1;
    clickStrength.textContent = increment;
    upgrade1req += 50;
    upgrade1cost.textContent = upgrade1req;
    update();
  }
});

/**
 * Handles the second manual upgrade, doubling the current click strength.
 * Deducts the upgrade cost from the score and doubles the cost for the next upgrade.
 */
upgrade2.addEventListener('click', function() {
  if (score >= upgrade2req) {
    score -= upgrade2req;
    increment *= 2;
    clickStrength.textContent = increment;
    upgrade2req *= 2;
    upgrade2cost.textContent = upgrade2req;
    update();
  }
});

/**
 * Handles the third manual upgrade, squaring the current click strength.
 * Deducts the upgrade cost from the score and multiplies the cost by 100 for the next upgrade.
 */
upgrade3.addEventListener('click', function() {
  if (score >= upgrade3req) {
    score -= upgrade3req;
    increment *= increment;
    clickStrength.textContent = increment;
    upgrade3req *= 100;
    upgrade3cost.textContent = upgrade3req;
    update();
  }
});

/**
 * Handles the fourth manual upgrade, resetting the click strength to zero.
 * Deducts the upgrade cost from the score and doubles the cost for the next upgrade.
 */
upgrade4.addEventListener('click', function() {
  if (score >= upgrade4req) {
    score -= upgrade4req;
    increment = 0;
    clickStrength.textContent = increment;
    upgrade4req *= 2;
    upgrade4cost.textContent = upgrade4req;
    update();
  }
});

/**
 * Handles the first auto-upgrade, increasing clicks per second by 10.
 * Starts the auto-clicker if not already running, deducts the upgrade cost, and updates the cost for the next upgrade.
 */
upgrade1A.addEventListener('click', function() {
  if (score >= autoUpgrade1req) {
    if (!isClickingAuto) {
      startAutoClicker();
    }
    isClickingAuto = true;
    score -= autoUpgrade1req;
    clicksPerSec += 10;
    clicksPS.textContent = clicksPerSec;
    autoUpgrade1req *= 2;
    autoUpgrade1cost.textContent = autoUpgrade1req;
    update();
  }
});

/**
 * Handles the second auto-upgrade, increasing clicks per second by 500.
 * Starts the auto-clicker if not already running, deducts the upgrade cost, and multiplies the cost by 4 for the next upgrade.
 */
upgrade2A.addEventListener('click', function() {
  if (score >= autoUpgrade2req) {
    if (!isClickingAuto) {
      startAutoClicker();
    }
    isClickingAuto = true;
    score -= autoUpgrade2req;
    clicksPerSec += 500;
    clicksPS.textContent = clicksPerSec;
    autoUpgrade2req *= 4;
    autoUpgrade2cost.textContent = autoUpgrade2req;
    update();
  }
});

/**
 * Handles the third auto-upgrade, multiplying clicks per second by 10.
 * Starts the auto-clicker if not already running, deducts the upgrade cost, and multiplies the cost by 10 for the next upgrade.
 */
upgrade3A.addEventListener('click', function() {
  if (score >= autoUpgrade3req) {
    if (!isClickingAuto) {
      startAutoClicker();
    }
    isClickingAuto = true;
    score -= autoUpgrade3req;
    clicksPerSec *= 10;
    clicksPS.textContent = clicksPerSec;
    autoUpgrade3req *= 10;
    autoUpgrade3cost.textContent = autoUpgrade3req;
    update();
  }
});

/**
 * Handles the fourth auto-upgrade, reducing clicks per second by 500.
 * Starts the auto-clicker if not already running, deducts the upgrade cost, and doubles the cost for the next upgrade.
 */
upgrade4A.addEventListener('click', function() {
  if (score >= autoUpgrade4req) {
    if (!isClickingAuto) {
      startAutoClicker();
    }
    isClickingAuto = true;
    score -= autoUpgrade4req;
    clicksPerSec = -500;
    clicksPS.textContent = clicksPerSec;
    autoUpgrade4req *= 2;
    autoUpgrade4cost.textContent = autoUpgrade4req;
    update();
  }
});

/**
 * Toggles the help list visibility when the help button is clicked.
 * Shows or hides the help list depending on its current state.
 */
help.addEventListener('click', function() {
  if (helpListIsShown === false) {
    helpList.style.display = 'block';
    helpListIsShown = true;
  } else {
    helpList.style.display = 'none';
    helpListIsShown = false;
  }
});

/**
 * Shrinks the image on click and restores its size after a short delay.
 * Animates the basketball image to simulate a bounce effect.
 */
image.addEventListener('click', function() {
  image.style.width = '266px'; 
  image.style.height = '266px';
  image.style.bottom = 'calc(50vh - 133px)';
  setTimeout(function() {
    image.style.width = '276px'; 
    image.style.height = '276px';
    image.style.bottom = 'calc(50vh - 138px)';
  }, 100);
});

/**
 * Unlocks and applies the first court upgrade, changing the background image to a basic court.
 */
courtU1.addEventListener('click', function() {
  document.body.style.backgroundImage = "url('images/bbcourt.png')";
  update();
});

/**
 * Unlocks and applies the second court upgrade, changing the background image to a purple court.
 * Deducts the cost if not already unlocked.
 */
courtU2.addEventListener('click', function() {
  if (score >= court2UpgradeCost || courtUpgrade2Unlocked) {
    if (!courtUpgrade2Unlocked) {
      score -= court2UpgradeCost;
      courtUpgrade2Unlocked = true;
    }
    document.body.style.backgroundImage = "url('images/bbcourtPurple.png')";
    purple.textContent = 'Unlocked';
    update();
  }
});

/**
 * Unlocks and applies the third court upgrade, changing the background image to a candy-themed court.
 * Deducts the cost if not already unlocked.
 */
courtU3.addEventListener('click', function() {
  if (score >= court3UpgradeCost || courtUpgrade3Unlocked) {
    if (!courtUpgrade3Unlocked) {
      score -= court3UpgradeCost;
      courtUpgrade3Unlocked = true;
    }
    document.body.style.backgroundImage = "url('images/bbcourtCandy.png')";
    candy.textContent = 'Unlocked';
    update();
  }
});

/**
 * Unlocks and applies the fourth court upgrade, changing the background image to a gum-themed court.
 * Deducts the cost if not already unlocked.
 */
courtU4.addEventListener('click', function() {
  if (score >= court4UpgradeCost || courtUpgrade4Unlocked) {
    if (!courtUpgrade4Unlocked) {
      score -= court4UpgradeCost;
      courtUpgrade4Unlocked = true;
    }
    document.body.style.backgroundImage = "url('images/bbcourtGum.png')";
    gum.textContent = 'Unlocked';
    update();
  }
});

/**
 * Changes the basketball image to the default basketball when selected.
 */
ball1.addEventListener('click', function() {
  document.getElementById('imageID').src = 'images/basketball.png';
  update();
});

/**
 * Unlocks and applies the wolves basketball skin, changing the basketball image.
 * Deducts the cost if not already unlocked.
 */
ball2.addEventListener('click', function() {
  if (score >= ball2UCost || ballUpgrade2Unlocked) {
    if (!ballUpgrade2Unlocked) {
      score -= ball2UCost;
      ballUpgrade2Unlocked = true;
    }
    document.getElementById('imageID').src = 'images/wolves.png';
    wolvesBall.textContent = 'Unlocked';
    update();
  }
});

/**
 * An array representing the cheat code sequence that the player must input.
 * The correct sequence is ['e', 'x', 't', 'r', 'a'].
 */
let cheat = ['e', 'x', 't', 'r', 'a'];

/**
 * Tracks the current position in the cheat code sequence.
 * Increments as the player inputs the correct characters.
 */
let position = 0;

/**
 * An array to store the player's current input for the cheat code.
 * Resets once the cheat code sequence is completed or incorrect.
 */
let emptyCheat = [];

/**
 * Listens for keypress events and checks for a specific cheat code sequence.
 * If the correct sequence is entered, the cheat activates and grants infinite score.
 */
document.addEventListener('keydown', function(event) {
  if (event.key === cheat[position]) {
    emptyCheat.push(cheat[position]);
    position++;
  }
  if (position === cheat.length) {
    if (JSON.stringify(cheat) === JSON.stringify(emptyCheat)) {
      console.log('cheat works');
      score += Infinity;
      update();
    }
    emptyCheat = [];
    position = 0;
  }
});

document.addEventListener('keydown', function(event) {
  if (event.key === 't') {
    score += 10000;
  }
  update();
})