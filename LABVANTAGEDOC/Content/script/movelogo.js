function moveLogo() {
    h1headings = document.getElementsByTagName("h1");
    for (h = 0; h < h1headings.length; h++) {
        h1heading = h1headings[h];
        if (h1heading.getAttribute("class") == "logo") {
            h1heading.setAttribute("style", "margin-left : 2px");
        }
    }
}

window.onload = moveLogo;