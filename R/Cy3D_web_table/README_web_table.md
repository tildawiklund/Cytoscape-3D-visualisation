***
This is an example of how node information presented in Cytoscape can be interactively selected when using the 3D viewer Cy3D to present only infromation for the currently selected nodes. In Cytoscape, the user switches toselection mode by clickin the button "Select", next to "Camera" and "Labels" in the 3D viewer window. When run, the code opens a new tab in the browser and creates a table. When no nodes are selected in Cytoscapes 3D view, the table is empty. When nodes are selected or de-selected, the table is updated to contain the information of the current selected nodes.

This coding exaample was done as a demonstration of something that can be done when aiming to create a hovering information table for use in 3D similar to the one available for 2D. For this task, programming the visualisation in Cy3D was outside the scope due to the app language being dominated by Java. Because of this, the exaple was made to investigate the possibility of creating a linked table that exits outside of cytoscape and presents the information found in Cytoscape in a different way.

Running this script requires installment of the R packages shiny, DT and RCy3, which can be installed and loaded with R using the following commands:

```R

install.packages(c("shiny", "DT", "RCy3"))

library(RCy3)
library(shiny)
library(DT)



***
