# The association between painful clinical conditions and punctate mechanical pain sensitivity and threshold in children and adolescents: a systematic review and meta-analysis.

Data extraction table used to extract study-level data from included studies in this systematic review. The data and R code used to create Figure 4 forest plots and meta-analysis are provided. 

## Repository layout

- `code/Figure4.R`: R code used to generate Figure 4, which shows the forest plots and meta-analysis results for studies reporting MPS and MPT in children/adolescents with painful conditions compared to healthy controls. The x-axis is flipped for the MPT forest plot so that for both the MPT and MPS plots, positive values represent increased punctate sensitivity in the group with the painful condition.
- `data/Figure4A_MPT.xlsx`: Data required to create Figure 4A (top panel).
- `data/Figure4B_MPS.xlsx`: Data required to create Figure 4B (bottom panel). 
- `data/data_extraction_form.xlsx`: Study-level extracted data, including author details, funding sources, study design, MPS and MPT protocol methods and results, and study-level findings/limitations.
- `LICENSE_code`: The MIT License applies to code.
- `LICENSE_data`: Other materials are distributed under CC0.

## Running the analysis

1. Download this repository, and extract its ZIP file anywhere on your computer.
2. Open the MPT-MPS_SR.Rproj in RStudio. This sets the MPT-MPS_SR project folder as the working directory so that file paths do not need to be set manually when running the code.
3. If not already locally installed, the following R packages should be installed in the RStudio Console: "here", "meta", "readxl", "grid"
4. Open the script in code/ and click Source to run the whole script.
5. The script will create an output folder, and the created figure will appear in this folder.

Tested with RStudio Version 2025.05.0+496 on macOS.

## License

Code is licensed under the MIT License (see "LICENSE_code"); you may not use this file except in compliance with the License. 
Data extracted from the primary studies included in this review and meta-analysis are licensed under CC0 (see "LICENSE_data").
