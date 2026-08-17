/* cap input rows for the captured run */
options obs=100;

/* The upstream script's LIBNAME alura points at a local SAS-Studio folder
 * (see 102-preparo-bibliotecas.sas); here we point it at a scratch work
 * directory so alura.cadastro_produto resolves without editing the script. */
libname alura "%sysfunc(getoption(work))";

/* Mock alura.cadastro_produto: columns/values match the repo's own
 * cadastro_produto.sas7bdat (checked via `strings`). Data is YYYYMM as in
 * the original (the script tests `data > 201606`), spanning both sides of
 * that cutoff so the derived `lancamento` flag takes both values. */
data alura.cadastro_produto;
	length Numero 8 Nome $20 Genero $8 Plataforma $8 Data 8 Preco 8;
	input Numero Nome $ Genero $ Plataforma $ Data Preco;
	datalines;
1 Soccer Esportes PS 201709 59.90
2 Fireshock Acao PS 201512 79.90
3 ForgottenEcho Aventura XBOX 201411 49.90
4 Voxelmaps Outros PS 201803 29.90
5 Dataville Aventura NINTENDO 201501 39.90
6 BulletTales Acao PS 201607 69.90
;
run;
