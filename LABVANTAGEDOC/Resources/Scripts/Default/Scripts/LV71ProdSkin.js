function addText() {
    pText = document.getElementsByTagName("p");

    // STUFF HERE

    var newText;
	var newElem;
	var newText2;
	var newElem2;

	newText = document.createTextNode("LabVantage Product Documentation");
	newElem = document.createElement("P");
	newElem.style.fontFamily="Verdana";
	newElem.style.fontSize="12pt";
	newElem.style.fontWeight="bold";
	newElem.style.color="#FFFFFF";
	newElem.style.marginLeft="45px";
	newElem.style.marginTop="11px";
	newElem.style.marginBottom="0px";
	newElem.appendChild(newText);
	document.body.appendChild(newElem);

	newText2 = document.createTextNode("Revision 220121-87 \u2022 LabVantage 8.7.x");
	newElem2 = document.createElement("P");
	newElem2.style.fontFamily="Verdana";
	newElem2.style.fontSize="10pt";
	newElem2.style.fontWeight="normal";
	newElem2.style.color="#FFFFFF";
	newElem2.style.marginLeft="45px";
	newElem2.style.marginTop="2px";
	newElem2.appendChild(newText2);
	document.body.appendChild(newElem2);

    // Find the logo image, and insert the text snippets after it.

    h1Headings = document.getElementsByTagName("h1");
    for (h = 0; h < h1Headings.length; h++) {
        h1Heading = h1Headings[h];
        if (h1Heading.getAttribute("class") == "logo") {
            h1Heading.style.marginLeft="7px";
	    //h1Heading.style.marginTop="0px";
        }
    }

    for (p = 0; p < pText.length; p++) {
        p0Text = pText[p];
        if (p0Text.getAttribute("class") == "logo") {
            sib = p0Text.parentNode.nextSibling;            // Parent node is <a>, and its next sibling is a <div>.
            sib.parentNode.insertBefore(newElem, sib);     // Insert the new snippet before the <div>
            sib.parentNode.insertBefore(newElem2, sib);     // Insert the new snippet before the <div>
        }
    }
}

window.onload = addText;

function showHideNavigation(){
    $("#show-hide-navigation").click();
}




