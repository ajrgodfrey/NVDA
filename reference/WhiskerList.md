# Replacement fields for Whisker templates

A named list identifying the text fields that must be supplied when each
Whisker R Markdown template is used. Each list element is a character
vector containing the unique placeholder names found in that template,
in order of first appearance.

## Usage

``` r
WhiskerList
```

## Format

A named list. Names are template filenames; each element is a character
vector of replacement field names.

## Examples

``` r
names(WhiskerList)
#>  [1] "ANCOVA.Rmd"            "Bartlett.Rmd"          "Boxplots.Rmd"         
#>  [4] "Brewsch.Rmd"           "ChiSquareTest.Rmd"     "Dotplots.Rmd"         
#>  [7] "Dunnett.Rmd"           "DurbinWatson.Rmd"      "EMMeans.Rmd"          
#> [10] "EmptyChunk.Rmd"        "FittedLinePlot.Rmd"    "Fligner.Rmd"          
#> [13] "Friedman.Rmd"          "GetData.Rmd"           "GetLibs.Rmd"          
#> [16] "HeaderYAML.Rmd"        "Heterogeneity.Rmd"     "Histograms.Rmd"       
#> [19] "Kruskal.Rmd"           "LatinSquare.Rmd"       "Levene.Rmd"           
#> [22] "Linearity.Rmd"         "ModelReductionAIC.Rmd" "ModelReductionF.Rmd"  
#> [25] "OneWayLM.Rmd"          "OneWayTest.Rmd"        "PolyReg.Rmd"          
#> [28] "Quade.Rmd"             "RCB.Rmd"               "RCB_RandomBlock.Rmd"  
#> [31] "ResidualAnalysis.Rmd"  "ScatterPlot.Rmd"       "SimpleRegression.Rmd" 
#> [34] "SplitPlot.Rmd"         "ThreeWay.Rmd"          "TukeyHSD.Rmd"         
#> [37] "TwoPredictors.Rmd"     "TwoWay.Rmd"            "UniDesc.Rmd"          
WhiskerList[["GetData.Rmd"]]
#> [1] "DataName" "FileName"
```
