T = 135;
if (T < 0) exit("Choisissez d'abord T");

dir = getDirectory("Dossier images");
out = getDirectory("Dossier results");
list = getFileList(dir);

run("Set Measurements...", "area area_fraction limit display redirect=None decimal=4");
run("Clear Results");

for (i = 0; i < list.length; i++) {
if (startsWith(list[i], "IHC_")) {
open(dir + list[i]);
title = getTitle();
run("Colour Deconvolution", "vectors=[H DAB]");
selectWindow(title + "-(Colour_2)");
setThreshold(0, T);
run("Measure");
run("Close All");
}
}

saveAs("Results", out + "fiji_ihc.csv");