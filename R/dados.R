# Carrega o Dry Bean Dataset (Koklu & Ozkan, 2020; UCI, licença CC BY 4.0).
#
# Na primeira execução, baixa o arquivo oficial do UCI Machine Learning
# Repository e salva uma cópia em data/dry_bean.csv. Nas execuções
# seguintes, lê essa cópia local.

UCI_URL <- "https://archive.ics.uci.edu/static/public/602/dry+bean+dataset.zip"

carregar_dados <- function(caminho = "data/dry_bean.csv") {
  if (!file.exists(caminho)) {
    dir.create(dirname(caminho), showWarnings = FALSE, recursive = TRUE)
    zip <- tempfile(fileext = ".zip")
    utils::download.file(UCI_URL, zip, mode = "wb", quiet = TRUE)
    pasta <- tempfile()
    utils::unzip(zip, exdir = pasta)
    xlsx <- list.files(pasta, pattern = "\\.xlsx$", recursive = TRUE,
                       full.names = TRUE)[1]
    bruto <- as.data.frame(readxl::read_excel(xlsx))
    utils::write.csv(bruto, caminho, row.names = FALSE)
  }

  dados <- utils::read.csv(caminho, fileEncoding = "UTF-8-BOM")
  dados$Class <- as.factor(dados$Class)

  stopifnot(nrow(dados) == 13611, ncol(dados) == 17, nlevels(dados$Class) == 7)
  dados
}
