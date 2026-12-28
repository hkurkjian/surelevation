// Affiche les dessins correspondant aux cases cochées.
// Les comparaisons d’une même vue conservent une échelle commune.
const plans = document.querySelector("#plans");
const choix = [...plans.querySelectorAll("input[data-plan]")];
const groupes = [...plans.querySelectorAll(".plans-group")];
const compteur = plans.querySelector("#plans-count");
const effacer = plans.querySelector("#plans-clear");

function ajuster(groupe) {
    const images = [...groupe.querySelectorAll(".plan-result:not([hidden]) img")];
    if (!images.length || !images.every(img => img.complete && img.naturalWidth)) return;
    const largeurMax = Math.max(...images.map(img => img.naturalWidth));
    for (const img of images)
        img.style.width = (100 * img.naturalWidth / largeurMax) + "%";
}

function afficher() {
    let n = 0;
    for (const casePlan of choix) {
        document.getElementById(casePlan.dataset.plan).hidden = !casePlan.checked;
        if (casePlan.checked) n++;
    }
    for (const groupe of groupes) {
        const visibles = [...groupe.querySelectorAll(".plan-result:not([hidden])")];
        groupe.hidden = visibles.length === 0;
        groupe.querySelector(".plans-images").style.setProperty("--nb", visibles.length || 1);
        ajuster(groupe);
    }
    compteur.textContent = n === 0 ? "Aucun dessin sélectionné" :
        n + (n === 1 ? " dessin sélectionné" : " dessins sélectionnés");
    effacer.disabled = n === 0;
}

for (const casePlan of choix) casePlan.addEventListener("change", afficher);
for (const groupe of groupes)
    for (const img of groupe.querySelectorAll("img"))
        img.addEventListener("load", () => ajuster(groupe));

effacer.addEventListener("click", () => {
    for (const casePlan of choix) casePlan.checked = false;
    afficher();
});
afficher();
