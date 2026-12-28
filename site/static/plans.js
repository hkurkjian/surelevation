// Affiche les dessins correspondant aux cases cochées.
// Les comparaisons d’une même vue conservent une échelle commune.
const plans = document.querySelector("#plans");
const vues = [...plans.querySelectorAll('input[name="plan-vue"]')];
const versions = [...plans.querySelectorAll('input[name="plan-version"]')];
const groupes = [...plans.querySelectorAll(".plans-group")];
const vide = plans.querySelector("#plans-empty");

function ajuster(groupe) {
    const images = [...groupe.querySelectorAll(".plan-result:not([hidden]) img")];
    if (!images.length || !images.every(img => img.complete && img.naturalWidth)) return;
    const largeurMax = Math.max(...images.map(img => img.naturalWidth));
    for (const img of images)
        img.style.width = (100 * img.naturalWidth / largeurMax) + "%";
}

function afficher() {
    const vue = vues.find(radio => radio.checked)?.value;
    const selection = new Set(versions.filter(casePlan => casePlan.checked).map(casePlan => casePlan.value));

    for (const groupe of groupes) {
        const actif = groupe.dataset.view === vue;
        groupe.hidden = !actif || selection.size === 0;
        for (const figure of groupe.querySelectorAll(".plan-result"))
            figure.hidden = !actif || !selection.has(figure.dataset.version);
        groupe.querySelector(".plans-images").style.setProperty("--nb", selection.size || 1);
        if (!groupe.hidden) ajuster(groupe);
    }
    vide.hidden = selection.size !== 0;
}

// Le changement de vue laisse intactes les cases de versions.
for (const controle of [...vues, ...versions])
    controle.addEventListener("change", afficher);
for (const groupe of groupes)
    for (const img of groupe.querySelectorAll("img"))
        img.addEventListener("load", () => { if (!groupe.hidden) ajuster(groupe); });

afficher();
