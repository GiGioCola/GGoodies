# 🍋 Lemon Game - Il gioco del Limone

Un gioco di parole a catena: a ogni turno bisogna trovare una parola che prosegua quella precedente. Si può giocare contro il computer, in due oppure guardare una partita simulata tra due computer.


## Come si gioca

1. Scegliete la regola della partita: ultima sillaba, ultima lettera o sillaba con ripiego sull'ultima lettera.
2. La partita comincia con **LIMONE**.
3. A turno, ogni giocatore inserisce una parola valida che rispetti la regola scelta.
4. Non si può ripetere una parola già usata nella partita.
5. Si usano le parole nella forma base: i verbi all'infinito presente e i sostantivi al singolare.
6. Chi non riesce a trovare una parola valida perde.

### Regole di collegamento

- **Ultima sillaba:** la parola deve iniziare con l'ultima sillaba della precedente. Esempio: **LIMONE → NESPOLA** (*limone* termina con *ne*).
- **Ultima lettera:** la parola deve iniziare con l'ultima lettera della precedente.
- **Sillaba con ripiego:** si segue l'ultima sillaba; se non ci sono parole disponibili che iniziano con quella sillaba, si può usare l'ultima lettera. Per esempio, da *coniglio* si può ripartire da *o* se non ci sono parole disponibili che iniziano con *glio*.

## Il computer

Il computer sceglie tra le parole legali quella che lascia il maggior numero di continuazioni disponibili. È una strategia per mantenere aperte più possibilità, non una garanzia di vittoria.

La modalità di simulazione permette di osservare una partita tra due computer e di scegliere la velocità.

## Nota sul dizionario

Le parole vengono confrontate con il dizionario incluso nell'applicazione. Il dizionario potrebbe non contenere ogni parola corretta; inoltre, la sillabazione automatica può avere delle eccezioni. Il programma non verifica la forma grammaticale: in caso di dubbio, concordate tra voi se accettare la parola.

## Variante facoltativa

Se volete rendere la partita più rapida, potete aggiungere un limite di tempo per turno o per l'intera partita. Il timer non è incluso nell'applicazione.


Novità: [CHANGELOG.md](CHANGELOG.md)
