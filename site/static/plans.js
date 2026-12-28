// Les JPEG sont tous produits à la même résolution et à la même échelle.
// Dans chaque ligne, conserver la largeur relative des dessins.
for (const ligne of document.querySelectorAll(".plans-table tbody tr")) {
    const images = [...ligne.querySelectorAll("img")];
    function ajuster() {
        if (!images.every(img => img.complete && img.naturalWidth)) return;
        const largeurMax = Math.max(...images.map(img => img.naturalWidth));
        for (const img of images)
            img.style.width = (100 * img.naturalWidth / largeurMax) + "%";
    }
    for (const img of images) img.addEventListener("load", ajuster);
    ajuster();
}
