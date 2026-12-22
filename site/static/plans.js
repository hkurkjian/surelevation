// Les deux sélecteurs sont indépendants.
const plans = document.querySelectorAll(".plan");
const comparer = document.querySelector("#comparer");

function afficher() {
  plans[1].hidden = !comparer.checked;
  for (const plan of plans) {
    const choix = plan.querySelector("select").selectedOptions[0];
    const image = plan.querySelector("img");
    image.src = choix.value;
    image.alt = choix.text;
    plan.querySelector("a").href = choix.value;
  }
}

document.querySelector("#plans").addEventListener("change", afficher);
afficher();
