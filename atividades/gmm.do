
* 1. Carregar a base
use "C:\repositorios\mpa_ecnt3_2026\dados\brutos\Invest1993.dta", clear

* 2. Classifica como painel
xtset cusip year

* 3. Instala o pacote estout
ssc install estout, replace

* 4. Estima o GMM e armazena

xtabond2 debta L.debta, ///
    gmmstyle(debta, laglimits(2 6) collapse) ///
    twostep robust small

estimates store GMM_SYS

* 5. Exporta os resultados para LateX

* Exportar coeficientes, erros-padrão e intervalos de confiança
esttab GMM_SYS using "resultado_gmm.tex", replace ///
    booktabs ///
    cells("b(fmt(4) star) se(fmt(4) par) ci(fmt(4) par)") ///
    stats(N N_g j ar1p ar2p hansenp sarganp, ///
    fmt(0 0 0 4 4 4 4) ///
    labels("Observações" ///
           "Empresas" ///
           "Instrumentos" ///
           "p-valor AR(1)" ///
           "p-valor AR(2)" ///
           "p-valor Hansen" ///
           "p-valor Sargan")) ///
    title("Resultados do System GMM") ///
    star(* 0.10 ** 0.05 *** 0.01)
	
* 6. Direciona para o repositório, para salvar onde eu quero
	
	esttab GMM_SYS using ///
"C:\repositorios\mpa_ecnt3_2026\dados\brutos\resultado_gmm.tex", ///
replace booktabs b(4) se(4) ///
star(* 0.10 ** 0.05 *** 0.01)

xtabond2 debta L.debta, ///
    gmmstyle(debta, laglimits(2 6) collapse) ///
    twostep robust small

ereturn list
