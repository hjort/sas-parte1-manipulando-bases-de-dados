/* cap input rows for the captured run */
options obs=100;

/* 302-frequencia-cruzada.sas reads work.teste, which the repo builds two
 * scripts earlier in 204-criacao-variavel-data.sas (a plain DATA step, not
 * persisted to the alura library). We inline that same derivation here so
 * script.sas below can stay an unmodified copy of 302. */
libname alura "%sysfunc(getoption(work))";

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
7 SilentEvil Terror PS 201902 89.90
8 Starlight Outros XBOX 201608 19.90
;
run;

/* verbatim body of 204-criacao-variavel-data.sas */
data teste;
	set alura.cadastro_produto;

	if data > 201606 then
		lancamento = 1;
	else
		lancamento = 0;
run;
