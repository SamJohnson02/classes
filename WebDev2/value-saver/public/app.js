const currentValue = document.getElementById('cv')
const valueForm = document.getElementById('formVal')

async function fetchValue() {
  const res = await fetch('/value');
  const data = await res.json();
  currentValue.textContent = data.value || 'No Value';
}

valueForm.onsubmit = async (e) => {
  e.preventDefault();
  const value = document.getElementById('value');

  await fetch('/value', {
    method: 'POST',
    headers: {'Content-Type' :"application/json"},
    body: JSON.stringify({value})
  })
  fetchValue();
  valueForm.reset();
}

fetchValue();