/* cap input rows for the captured run */
options obs=100;

/* The upstream script's LIBNAME alura points at a local SAS-Studio folder
 * (see 102-preparo-bibliotecas.sas); here we point it at a scratch work
 * directory so the same two-level names (alura.cadastro_produto etc.) used
 * throughout the repo's scripts resolve without editing the scripts. */
libname alura "%sysfunc(getoption(work))";

/* Mock alura library: the upstream script points `alura` at a local
 * SAS-Studio folder (see 102-preparo-bibliotecas.sas). Here we populate the
 * same two tables with a small representative sample built from the shape
 * and columns of the repo's own cadastro_cliente.sas7bdat and
 * cadastro_produto.sas7bdat (checked via `strings` — Numero/Nome/Genero/
 * Plataforma/Data/Preco and CPF/Nome/Nascimento/Sexo/Est_civil/Email/
 * Telefone/CEP). */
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

data alura.cadastro_cliente;
	length CPF $14 Nome $20 Nascimento $10 Sexo $1 Est_civil $8 Email $30 Telefone $15 CEP $10;
	input CPF $ Nome $ Nascimento $ Sexo $ Est_civil $ Email $ Telefone $ CEP $;
	datalines;
520.017.343-01 ReginaldPeters 1991-03-06 M Solteiro rpeters@drupal.org (78)78861-9709 64117-975
437.566.711-51 AnaSilby 1996-10-02 M Solteiro asilby@webnode.com (46)69258-7627 05071-530
629.681.648-43 AddaMacKenzie 1991-01-09 M Solteiro amackenzie@webs.com (77)90403-5009 08501-183
881.223.868-21 StaciaDeerr 1997-12-25 F Casado sdeerr@loc.gov (27)95626-8792 20672-390
161.145.928-70 SamueleSeager 1981-06-15 F Solteiro sseager@github.com (88)09083-6272 30320-000
;
run;
