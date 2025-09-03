remotes::install_github("mlverse/chattr", force = TRUE)
remove.packages("chattr")
install.packages("chattr")
Sys.setenv(OPENAI_API_KEY = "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")
library(chattr)
chattr_use(x = 'gpt4o')
chattr_defaults(prompt = "do NOT write equations in LaTeX format")
chattr_app()

0?chattr_use

install.packages("png")
library(png)
.u10_1_1 <- readPNG("/Users/samjohnson/Code/Stats/u10_1_1.png")
.u10_1_2 <- readPNG("/Users/samjohnson/Code/Stats/u10_1_2.png")
.u10_1_3 <- readPNG("/Users/samjohnson/Code/Stats/u10_1_3.png")
grid::grid.raster(.u10_1_1)
grid::grid.raster(.u10_1_2)
grid::grid.raster(.u10_1_3)
