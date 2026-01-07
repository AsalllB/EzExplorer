required_packages <- c("devtools", "rmarkdown", "knitr", "testthat")

install_if_missing <- function(packages) {
    new_packages <- packages[!(packages %in% installed.packages()[,"Package"])]
    
    if(length(new_packages)) {
        message("Installing missing packages: ", paste(new_packages, collapse = ", "))
        install.packages(new_packages, repos = "http://cran.us.r-project.org")
    } else {
        message("All required packages are already installed!")
    }
}

install_if_missing(required_packages)

if (file.exists("UniExplorer")) {
    devtools::load_all(".")
}