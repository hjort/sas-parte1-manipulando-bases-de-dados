/* cap input rows for the captured run */
options obs=100;

/* The upstream script's LIBNAME alura points at a local SAS-Studio folder
 * (see 102-preparo-bibliotecas.sas); here we point it at a scratch work
 * directory so alura.cadastro_cliente resolves without editing the script.
 * Columns match the repo's own cadastro_cliente.sas7bdat (CPF/Nome/
 * Nascimento/Sexo/Est_civil/Email/Telefone/CEP, checked via `strings`),
 * with CEP values spanning the state bands the script's IF/ELSE ladder
 * checks (Grande SP, Interior SP, Rio de Janeiro, Minas Gerais, Parana,
 * and one outside all of them to hit "Demais estados"). */
libname alura "%sysfunc(getoption(work))";

data alura.cadastro_cliente;
	length CPF $14 Nome $20 Nascimento $10 Sexo $1 Est_civil $8 Email $30 Telefone $15 CEP $10;
	infile datalines dsd delimiter='|';
	input CPF $ Nome $ Nascimento $ Sexo $ Est_civil $ Email $ Telefone $ CEP $;
	datalines;
520.017.343-01|Reginald Peters|1991-03-06|M|Solteiro|rpeters@drupal.org|(78) 78861-9709|05071-530
437.566.711-51|Ana Silby|1996-10-02|M|Solteiro|asilby@webnode.com|(46) 69258-7627|15573-951
629.681.648-43|Adda MacKenzie|1991-01-09|M|Solteiro|amackenzie@webs.com|(77) 90403-5009|25071-530
881.223.868-21|Stacia Deerr|1997-12-25|F|Casado|sdeerr@loc.gov|(27) 95626-8792|35071-183
161.145.928-70|Samuele Seager|1981-06-15|F|Solteiro|sseager@github.com|(88) 09083-6272|85071-975
439.045.671-48|Wilow Simonitto|1990-12-05|F|Casado|wsimonitto@who.int|(11) 69257-2081|92071-242
;
run;
