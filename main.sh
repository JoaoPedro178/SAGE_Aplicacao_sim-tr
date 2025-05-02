#!/bin/bash

APLICACAO="/export/home/sagetr1/sage/CELEO/aplicacao_sim-tr"
ARQUIVO_TR="${APLICACAO}/arquivo_sim"

printf "" > $ARQUIVO_TR

for TAC in $(awk '/ID(| )=.*/ {print $3}' $BD/dados/tac.dat); do
	echo "> LGO $TAC" >> $ARQUIVO_TR
	echo "> INT DIG $TAC" >> $ARQUIVO_TR
	echo "> ESP 1" >> $ARQUIVO_TR
	echo "> INT MED $TAC" >> $ARQUIVO_TR
done

##### PDS
if [[ $2 = 'dig' ]] || [[ -z $2 ]]; then
	if [[ $1 -eq 0 ]]; then
		for SINAL in $(awk '/ID( |)=.*/ {print $3}' $BD/dados/pds.dat); do
			echo "> VAR dig $SINAL                      VAL 0" >> $ARQUIVO_TR
		done
	fi

	if [[ $1 -eq 1 ]]; then
	        for SINAL in $(awk '/ID( |)=.*/ {print $3}' $BD/dados/pds.dat); do
	                echo "> VAR dig $SINAL                      VAL 1" >> $ARQUIVO_TR
	        done
	fi
fi

##### PAS
if [[ $2 = 'ana' ]] || [[ -z $2 ]]; then
	if [[ $1 -eq 0 ]]; then
	        for SINAL in $(awk '/ID( |)=.*/ {print $3}' $BD/dados/pas.dat); do
	                echo "> VAR med $SINAL                      VAL 0" >> $ARQUIVO_TR
	        done
	fi

	if [[ $1 -eq 1 ]]; then
	        for SINAL in $(awk '/ID( |)=.*/ {print $3}' $BD/dados/pas.dat); do
	                echo "> VAR med $SINAL                      VAL 999999999" >> $ARQUIVO_TR
	        done
	fi
fi

sed -i 's///g' $ARQUIVO_TR

time sim-tr $ARQUIVO_TR > /dev/null

