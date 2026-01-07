#' Quick Analysis of Numeric Data
#'
#' This function takes a dataframe, filters numeric columns,
#' calculates mean and standard deviation, and plots histograms.
#'
#' @param df A dataframe containing data.
#' @return A list containing a summary table of numeric columns.
#' @examples
#' data(iris)
#' quick_analyze(iris)
#' @export 
quick_analyze <- function(df) {
    if (!is.data.frame(df)) {
        stop("Input must be a dataframe!")
    }

    nums <- unlist(lapply(df, is.numeric))
    data_numeric <- df[ , nums]

    if (ncol(data_numeric) == 0) {
        stop("No numeric columns found in the data.")
    }

    means <- colMeans(data_numeric, na.rm = TRUE)
    sds <- apply(data_numeric, 2, stats::sd, na.rm = TRUE)

    summary_table <- data.frame(
        Variable = names(means),
        Mean = means,
        SD = sds
    )

    par(mfrow = c(1, ncol(data_numeric))) # Arrange plots in one row
    for (col in names(data_numeric)) {
        hist(data_numeric[[col]], main = col, xlab = "Value", col = "lightblue")
    }
    par(mfrow = c(1, 1)) # Reset plot layout

    message("Analysis Complete! Here is the summary:")
    print(summary_table)

    return(invisible(summary_table))
}