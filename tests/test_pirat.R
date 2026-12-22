library(Pirat)
library(Matrix)

data(subbouyssie)
data(subropers)

subbouyssie_sparse <- subbouyssie
subbouyssie_sparse$adj <- Matrix(subbouyssie_sparse$adj, sparse = TRUE)

stopifnot(
  inherits(subbouyssie_sparse$adj, "sparseMatrix"),
  identical(
    get_indexes_embedded_prots(subbouyssie$adj),
    get_indexes_embedded_prots(subbouyssie_sparse$adj)
  )
)

set.seed(12345)
split_dense <- split_large_pg(subbouyssie$adj, 5)
set.seed(12345)
split_sparse <- split_large_pg(subbouyssie_sparse$adj, 5)
stopifnot(
  inherits(split_sparse, "sparseMatrix"),
  identical(dim(split_sparse), dim(split_dense)),
  identical(unname(as.matrix(split_sparse)), unname(split_dense))
)

subropers_sparse <- subropers
subropers_sparse$adj <- Matrix(subropers_sparse$adj, sparse = TRUE)
idx_embedded <- get_indexes_embedded_prots(subropers_sparse$adj)
reduced_sparse <- rm_pg_from_idx_merge_pg(subropers_sparse, idx_embedded)
stopifnot(inherits(reduced_sparse$adj, "sparseMatrix"))
