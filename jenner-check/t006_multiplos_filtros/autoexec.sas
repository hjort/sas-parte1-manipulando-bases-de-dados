/* cap input rows for the captured run */
options obs=100;

/* The upstream script's LIBNAME alura points at a local SAS-Studio folder
 * (see 102-preparo-bibliotecas.sas); here we point it at a scratch work
 * directory so alura.cadastro_produto_v2 resolves without editing the
 * script. cadastro_produto_v2 is built two scripts earlier
 * (309-persistencia-tabela-criada.sas) from cadastro_produto plus a
 * `flag_lancamento` column; we mock it directly with the same columns
 * (Numero/Nome/Genero/Plataforma/Data/Preco/flag_lancamento, checked via
 * `strings` on the repo's own cadastro_produto_v2.sas7bdat), including
 * some rows with a missing `Data` and titles with embedded spaces (e.g.
 * "Forgotten Echo") since the script's WHERE clauses filter on exactly
 * those three names. */
libname alura "%sysfunc(getoption(work))";

data alura.cadastro_produto_v2;
	length Numero 8 Nome $20 Genero $8 Plataforma $8 Data 8 Preco 8 flag_lancamento 8;
	infile datalines dsd delimiter='|';
	input Numero Nome $ Genero $ Plataforma $ Data Preco flag_lancamento;
	datalines;
1|Soccer|Esportes|PS|201709|59.90|1
2|Fireshock|Acao|PS|.|79.90|0
3|Forgotten Echo|Aventura|XBOX|201411|49.90|0
4|Voxelmaps|Outros|PS|201803|29.90|1
5|Dataville|Aventura|NINTENDO|.|39.90|0
6|Fireshock|Acao|NINTENDO|201706|69.90|1
;
run;
