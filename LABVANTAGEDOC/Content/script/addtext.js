function addText() {
    pText = document.getElementsByTagName("p");

    // STUFF HERE

    var newText;
	var newElem;
	var newText2;
	var newElem2;

	newText = document.createTextNode("Product Documentation");
	newElem = document.createElement("P");
	newElem.style.fontFamily="Verdana";
	newElem.style.fontSize="14pt";
	newElem.style.fontWeight="bold";
	newElem.style.color="#FFFFFF";
	newElem.style.marginLeft="178px";
	newElem.style.marginTop="4px";
	newElem.style.marginBottom="0px";
	newElem.appendChild(newText);
	document.body.appendChild(newElem);

	newText2 = document.createTextNode("Revision 999999 \u2022 LABVANTAGE 9.9.9");
	newElem2 = document.createElement("P");
	newElem2.style.fontFamily="Verdana";
	newElem2.style.fontSize="10pt";
	newElem2.style.fontWeight="normal";
	newElem2.style.color="#FFFFFF";
	newElem2.style.marginLeft="178px";
	newElem2.style.marginTop="0px";
	newElem2.appendChild(newText2);
	document.body.appendChild(newElem2);

    // Find the logo image, and insert the text snippets after it.

    h1headings = document.getElementsByTagName("h1");
    for (h = 0; h < h1headings.length; h++) {
        h1heading = h1headings[h];
        if (h1heading.getAttribute("class") == "logo") {
            h1heading.style.marginLeft="2px";
	    //h1heading.style.marginTop="0px";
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





