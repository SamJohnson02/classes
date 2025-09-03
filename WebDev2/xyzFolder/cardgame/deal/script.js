const cardsImages = [
  'images/cards/2_of_hearts.png',
  'images/cards/ace_of_spades.png',
  'images/cards/king_of_dimaonds.png',
  'images/cards/6_of_clubs.png'
];

function displayCards() {
  const handContainer = document.getElementById('hand');
  handContainer.innerHTML = '';

  cardsImages.forEach((imagePath, index) => {
    const cardElement = document.createElement('div');
    cardElement.classList.add('card');
    cardElement.style.backgroundImage = `url(${imagePath})`;
  })

  setTimeout(() => {
    cardElement.classList.add('deal-animation');
  })

  handContainer.appendChild(cardElement);
}

document.getElementById('dealButton').addEventListener('click', displayCards());


