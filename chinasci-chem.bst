%% SPDX-License-Identifier: MIT
%% Unsorted numeric bibliography for chemistry review articles.
ENTRY { author title journal journaltitle shortjournal year volume pages eid doi addendum publisher booktitle note } {} {}
INTEGERS { i n }
FUNCTION {authors}
{ author empty$ {skip$}
  { #1 'i := author num.names$ 'n :=
    {i n #1 + <}
    {i #1 > {", " write$} 'skip$ if$
     author i "{vv~}{ll}{ f{}}{, jj}" format.name$ write$
     i #1 + 'i := } while$
    ". " write$ } if$ }
FUNCTION {item}
{ newline$ "\bibitem{" cite$ * "}" * write$ newline$ authors }
FUNCTION {article}
{ item
  "\emph{" write$
  shortjournal empty$
    { journal empty$ {journaltitle empty$ {title write$} {journaltitle write$} if$} {journal write$} if$}
    {shortjournal write$} if$
  "}" write$
  year empty$ 'skip$ {", " year * write$} if$
  volume empty$ 'skip$ {", " volume * write$} if$
  pages empty$
    {eid empty$ {doi empty$ 'skip$ {", doi: \href{https://doi.org/" doi * "}{" * doi * "}" * write$} if$}
     {": " eid * write$} if$}
    {": " pages * write$} if$
  addendum empty$ 'skip$ {" " addendum * write$} if$
  newline$ }
FUNCTION {default.type}
{ item title empty$ 'skip$ {title write$} if$
  booktitle empty$ 'skip$ {". In: " booktitle * write$} if$
  publisher empty$ 'skip$ {". " publisher * write$} if$
  year empty$ 'skip$ {", " year * write$} if$
  note empty$ 'skip$ {". " note * write$} if$ newline$ }
FUNCTION {book} {default.type}
FUNCTION {incollection} {default.type}
FUNCTION {misc} {default.type}
FUNCTION {start} { "\begin{thebibliography}{99}" write$ newline$ }
FUNCTION {finish} { "\end{thebibliography}" write$ newline$ }
READ
EXECUTE {start}
ITERATE {call.type$}
EXECUTE {finish}
