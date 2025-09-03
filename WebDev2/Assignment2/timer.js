const countDownElement = document.getElementById('countdown');
const getTimeElement = document.getElementById("input");
const startButton = document.getElementById("button");

let counter = parseInt(getTimeElement.value);

button.addEventListener('click', function(){
  let intervalId = setInterval(function() {
    counter--;
  
    if (counter === 0) {
      clearInterval(intervalId);
      alert('hny');
    }
  }, 1000);
});