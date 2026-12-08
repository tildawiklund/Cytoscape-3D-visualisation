# csVisuNet

<img src="images/VIsuNet_logo2.png" width=200; align="middle">

*** 
This is a fork from komorowskilab/csVisuNet. The code supports 3D-visualisation of the csVisuNet in Cytoscape. For this to work, Cy3D needs to be downloaded and connected to Cytoscape. Follow these instructions: https://cy3d.readthedocs.io/en/latest/Installing.html.

In addition from csVisuNet and the function visunetcyto(), the following three parameters are available:

- @param Z chooses which metric to decide the values of the Z axis. Available metrics to choose from: "NodeConnection", "meanDecisionCoverage", "meanAcc", "meanSupp". Default is NodeConnection.
- @param format specifies the layout in the xy plane. Available layouts are "force-directed" and "circular". Default is "force-directed" and looks like the 2D networks.
- @param axis Boolean that tells whether or not to show the z axis. Default is FALSE.

Updated/introduced R scripts:
- addAxis.R
- addGOannotations.R
- generate_object3D.R
- generateNet3D.R
- restructureNetworkDataframe.R
- visunetcyto3D.R


How to run the 3D visualisation in Cytoscape: 

```R
library(R.ROSETTA)
library(devtools)
library(RCy3)


# Get functions for 3D implementation
devtools::install_github("tildawiklund/Cytoscape-3D-visualisation")

# If you have the folder locally on your computer:
#devtools::load_all("path to/Cytoscape-3D-visualisation")

# Run Rosetta
ros <- rosetta(autcon) # or rds file of choice

# Have cytoscape app open on computer
cytoscapePing() # to see if Cytoscape is open

# Make sure to have Cy3D downloaded
commandsRun("cy3d set renderer rendererID=org.baderlab.cy3d")

# VisuNet on Cytoscape in 3D format
vis <- visunetcyto3D(ros$main, title="Networks", )
```


*** 
VisuNet is an interactive tool for network visualization of complex rule-based classifiers. VisuNet can be applied to any classification problem and is commonly used with complex health-related decision tasks. The rule networks produced can clearly identify driving genes (metabolites, methylation sites, etc) and their expression levels. 

VisuNet is implemented in R and uses the  [Shiny Gadgets](https://shiny.rstudio.com/articles/gadgets.html) attributes. The tool includes construction, filtration, visualization and customization of networks from rule-based models.
While csVIsuNet is the migrated version of VisuNet into Cytoscape. (https://cytoscape.org)



***
Installation
```R
devtools::install_github("tildawiklund/Cytoscape-3D-visualisation")
```

***
See the [documentation](https://komorowskilab.github.io/VisuNet/).
* The documentation reflects the previous version and not the current one!

