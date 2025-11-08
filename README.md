# Master mind!
Sviliupatori : Maksym Kirinaov

semplice implementazione del gioco mastermind per un'applicazione telefonica!

#regole del gioco
----

> Mastermind è un gioco per due giocatori in cui un giocatore, il programmatore, imposta segretamente un codice da quattro palline colorate, e l'altro giocatore, sempre il programmatore, cerca di indovinarlo nel minor numero di tentativi.

 Nella versione più comune, il giocatore gioca contro il computer, accumulando punti dopo ogni round.

 I punti vengono assegnati in base all'ordine di arrivo, con il punteggio più alto.

> Dopo ogni tentativo, il programmatore fornisce un feedback utilizzando segnali chiave: un cerchio nero per il colore corretto nella posizione corretta e un cerchio bianco per il colore corretto nella posizione sbagliata. Il gioco può essere giocato in uno o più round.

----

## Getting Started

La versione online del gioco Mastermind è stata utilizzata come riferimento durante lo sviluppo.
- [https://www.archimedes-lab.org/mastermind.html]

La struttura generale dell'interfaccia corrisponde a quella del gioco originale Mastermind: al centro c'è un campo in cui vengono visualizzate le mosse del decoder. 
Il pannello superiore mostra la sequenza desiderata. L'input avviene tramite il pannello inferiore. 
- Per semplificare l'interfaccia e l'interazione con l'utente, il colore cambia alternativamente premendo il pulsante. Questo riduce l'ingombro sullo schermo e lascia solo lo stretto necessario.

Da quanto sopra, c'è una modalità knockdown che riduce il numero di mosse e imposta un timer.

