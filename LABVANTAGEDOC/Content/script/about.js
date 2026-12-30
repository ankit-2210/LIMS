function aboutLVDOCwindow() 
{
 var width  = 300;
 var height = 130;
 var left   = (screen.width/2)  - (width/2);
 var top    = (screen.height/2) - (height/2);
 var params = 'width='+width+', height='+height;
 params += ', top='+top+', left='+left;
 params += ', directories=no';
 params += ', location=no';
 params += ', menubar=no';
 params += ', resizable=no';
 params += ', scrollbars=no';
 params += ', status=no';
 params += ', toolbar=no';
 params += ', titlebar=no';
 newwin=window.open("../Content/base/aboutlvdoc.htm", "aboutlvdocwindow", params);
 //if (window.focus) {newwin.focus()};
 return false;
}

