\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{pollubthesis}[2026/12/05 Praca dyplomowa PL WEiI]

% Opcje: twoside (domyślnie) albo oneside; reszta trafia do klasy report.
\newcommand*{\pollub@strony}{twoside}
\DeclareOption{oneside}{\renewcommand*{\pollub@strony}{oneside}}
\DeclareOption{twoside}{\renewcommand*{\pollub@strony}{twoside}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{report}}
\ProcessOptions\relax
\PassOptionsToClass{\pollub@strony}{report}
\LoadClass[12pt,a4paper,openany]{report}


%% Język i czcionki ----------------------------------------------------------
\RequirePackage{iftex}
\RequireLuaTeX                            % luavlna i pollubthesis-wyrazy.lua działają tylko w LuaTeX-u
\RequirePackage[english,polish]{babel}
\RequirePackage{mathptmx}                 % Times w trybie matematycznym
\RequirePackage[no-math]{fontspec}        % OpenType: polskie litery poprawnie w warstwie tekstowej PDF
\setmainfont{TeX Gyre Termes}
\setsansfont{TeX Gyre Heros}
\setmonofont{Latin Modern Mono}
\RequirePackage{microtype}
\RequirePackage{etoolbox}

% Sierotki: jednoliterowe wyrazy (luavlna) i wybrane krótkie wyrazy (własny moduł Lua)
\RequirePackage{luavlna}
\singlechars{polish}{AaIiOoUuWwZz}
\directlua{pollubthesis_wyrazy = require("pollubthesis-wyrazy")}
\newcommand*{\nierozdzielajpo}[2]{%
  \directlua{pollubthesis_wyrazy.set(\the\csname l@#1\endcsname, "\luaescapestring{#2}")}}
\nierozdzielajpo{polish}{do od na po za ze we ku bo że iż aż}


%% Strona i akapit -----------------------------------------------------------
\RequirePackage[a4paper, top=2.5cm, bottom=2cm, inner=3.5cm, outer=2cm,
  footskip=1cm]{geometry}
\RequirePackage{emptypage}                % puste strony bez numeru
\RequirePackage[bottom]{footmisc}
\raggedbottom

\RequirePackage{setspace}
\setstretch{1.4329}                       % „1,5 wiersza” jak w szablonie Worda
\setlength{\parindent}{0.85cm}
\setlength{\parskip}{0pt}
\RequirePackage{indentfirst}

\clubpenalty=10000                        % bez wdów i bękartów
\widowpenalty=10000
\AtBeginDocument{%                        % bez dzielenia wyrazów (babel ustawia je przy starcie)
  \hyphenpenalty=10000 \emergencystretch=3em \hbadness=10000}


%% Pakiety ogólne --------------------------------------------------------------
\RequirePackage[table]{xcolor}
\definecolor{pollubtekst}{HTML}{231F20}  % kolor tekstu na stronie tytułowej
\RequirePackage{graphicx}
\graphicspath{{grafika/}}
\RequirePackage{array}
\RequirePackage{tabularx}
\RequirePackage{multirow}
\RequirePackage{float}                    % [H], czyli „dokładnie tutaj”
\RequirePackage{amsmath}
\RequirePackage{amssymb}
\RequirePackage{siunitx}
\sisetup{output-decimal-marker={,}, group-separator={\,}, mode=text}


%% Nagłówki --------------------------------------------------------------------
\RequirePackage{titlesec}
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}

% Numer w polu o stałej szerokości (jak tabulator w Wordzie); dłuższy numer + 0.5em odstępu.
\newsavebox{\pollub@numerbox}
\newcommand{\pollub@numer}[2]{%
  \sbox{\pollub@numerbox}{#2}%
  \ifdim\wd\pollub@numerbox<#1\relax
    \makebox[#1][l]{\usebox{\pollub@numerbox}}%
  \else
    \usebox{\pollub@numerbox}\hspace{0.5em}%
  \fi}

% Nagłówek tuż pod nagłówkiem: odstęp jak w Wordzie, czyli większy z „po” poprzedniego
% i „przed” bieżącego. Każdy nagłówek zapamiętuje swoje „po”, a \ttl@titlespace (titlesec
% woła je tylko w tej sytuacji) dokłada brakującą różnicę. Opcja largestsep daje co innego.
\newskip\pollub@ostatniepo
\newskip\pollub@roznica
\renewcommand{\ttl@titlespace}[1]{%
  \pollub@roznica=#1\relax
  \advance\pollub@roznica-\pollub@ostatniepo
  \ifdim\pollub@roznica>\z@ \vspace{\pollub@roznica}\fi}

\titleformat{\chapter}[hang]{\normalfont\fontsize{14}{17}\selectfont\bfseries}
  {\pollub@numer{0.75cm}{\thechapter.}}{0pt}{}[\global\pollub@ostatniepo=18pt]
\titlespacing{\chapter}{0pt}{-24pt}{18pt}         % ujemne „przed”: tytuł przy górnym marginesie

\titleformat{\section}[hang]{\normalfont\normalsize\bfseries}
  {\pollub@numer{1cm}{\thesection.}}{0pt}{}[\global\pollub@ostatniepo=6pt]
\titlespacing{\section}{0pt}{18pt}{6pt}

\titleformat{\subsection}[hang]{\normalfont\normalsize\itshape}
  {\pollub@numer{1.25cm}{\thesubsection.}}{0pt}{}[\global\pollub@ostatniepo=6pt]
\titlespacing{\subsection}{0pt}{12pt}{6pt}

\titleformat{\subsubsection}[hang]{\normalfont\normalsize\itshape}{}{0pt}{}[\global\pollub@ostatniepo=6pt]
\titlespacing{\subsubsection}{0pt}{12pt}{6pt}


%% Spis treści -----------------------------------------------------------------
\RequirePackage{tocloft}
\renewcommand{\cfttoctitlefont}{\normalfont\fontsize{14}{17}\selectfont\bfseries}
\renewcommand{\cftaftertoctitle}{}
\setlength{\cftbeforetoctitleskip}{-17.7pt}       % tytuł na tej samej wysokości co tytuły rozdziałów
\setlength{\cftaftertoctitleskip}{-8.6pt}
\tocloftpagestyle{empty}
\renewcommand{\cftchapfont}{\normalfont}
\renewcommand{\cftchappagefont}{\normalfont}
\renewcommand{\cftchapleader}{\normalfont\cftdotfill{\cftdotsep}}
\renewcommand{\cftdotsep}{0.6}
\renewcommand{\cftchapaftersnum}{.}
\renewcommand{\cftsecaftersnum}{.}
\renewcommand{\cftsubsecaftersnum}{.}
\setlength{\cftchapindent}{0pt}      \setlength{\cftchapnumwidth}{24pt}
\setlength{\cftsecindent}{12pt}      \setlength{\cftsecnumwidth}{36pt}
\setlength{\cftsubsecindent}{24pt}   \setlength{\cftsubsecnumwidth}{48pt}
\setlength{\cftbeforechapskip}{6.25bp}
\setlength{\cftbeforesecskip}{6.25bp}
\setlength{\cftbeforesubsecskip}{6.25bp}

% Spis treści bez numerów stron i bez wpisu o sobie samym (zostaje zakładka w PDF).
\newcommand{\spistresci}{%
  \clearpage
  \pagestyle{empty}%
  \pdfbookmark[0]{\contentsname}{spistresci}%
  \tableofcontents
  \clearpage
  \pagestyle{plain}}


%% Podpisy, numeracja, obiekty pływające -----------------------------------
\RequirePackage{caption}
\DeclareCaptionFont{pollubpodpis}{\fontsize{10}{12}\selectfont}
\captionsetup{font={singlespacing,pollubpodpis}, labelsep=period,
  justification=centering, skip=6pt}
\captionsetup[table]{position=top}
\addto\captionspolish{%
  \renewcommand{\figurename}{Rys.}%
  \renewcommand{\tablename}{Tabela}}
\counterwithin{figure}{chapter}                   % Rys. 2.1, Tabela 2.1, (2.1)
\counterwithin{table}{chapter}
\counterwithin{equation}{chapter}

% Tabele 11 pt. Musi być w \@floatboxreset: ono wywołuje \normalsize, więc zwykły
% \AtBeginEnvironment{table} zostałby nadpisany.
\newcommand*{\pollub@table}{table}
\g@addto@macro\@floatboxreset{%
  \ifx\@captype\pollub@table \fontsize{11}{13.2}\selectfont \fi}

\setlength{\intextsep}{6pt}
\setlength{\textfloatsep}{12pt}
\setlength{\floatsep}{12pt}

% Wzory: 6 pt przed i za. \normalsize resetuje te odstępy, więc dopisujemy się do niego.
\g@addto@macro\normalsize{%
  \setlength{\abovedisplayskip}{6pt}%
  \setlength{\belowdisplayskip}{6pt}%
  \setlength{\abovedisplayshortskip}{6pt}%
  \setlength{\belowdisplayshortskip}{6pt}}


%% Listy -----------------------------------------------------------------------
\RequirePackage{enumitem}
\setlist{nosep}
\setlist[itemize,enumerate]{labelindent=0.635cm, labelwidth=0.635cm, labelsep=0pt,
  leftmargin=!, align=left}
\setlist[itemize,1]{label=\textbullet}
\setlist[itemize,2]{label=\texttt{o}}
\setlist[itemize,3]{label=\tiny$\blacksquare$}
\setlist[enumerate,1]{label=\arabic*.}
\setlist[enumerate,2]{label=\alph*)}


%% Listingi kodu ---------------------------------------------------------------
\RequirePackage{listings}
\renewcommand{\lstlistingname}{Listing}
\renewcommand{\lstlistlistingname}{Spis listingów}
\lstdefinelanguage{Rust}{
  morekeywords={as,async,await,break,const,continue,crate,dyn,else,enum,extern,false,fn,for,
    if,impl,in,let,loop,match,mod,move,mut,pub,ref,return,self,Self,static,struct,super,
    trait,true,type,unsafe,use,where,while},
  morekeywords=[2]{bool,char,f32,f64,i8,i16,i32,i64,i128,isize,str,u8,u16,u32,u64,u128,
    usize,String,Vec,Option,Result,Box,Some,None,Ok,Err},
  sensitive=true,
  morecomment=[l]{//},
  morecomment=[s]{/*}{*/},
  morestring=[b]",
}
\lstset{
  basicstyle=\ttfamily\footnotesize\setstretch{1},
  keywordstyle=\bfseries,
  keywordstyle=[2]\bfseries,
  commentstyle=\itshape\color{black!60},
  numbers=left, numberstyle=\tiny\color{black!50}, numbersep=6pt,
  frame=single, rulecolor=\color{black!40},
  columns=fullflexible, keepspaces=true,
  breaklines=true, showstringspaces=false, tabsize=4,
  captionpos=b, numberbychapter=true,             % „Listing 2.1.”, jak rysunki
  literate={ą}{{\k{a}}}1 {ć}{{\'c}}1 {ę}{{\k{e}}}1 {ł}{{\l{}}}1 {ń}{{\'n}}1 {ó}{{\'o}}1
           {ś}{{\'s}}1 {ź}{{\'z}}1 {ż}{{\.z}}1 {Ą}{{\k{A}}}1 {Ć}{{\'C}}1 {Ę}{{\k{E}}}1
           {Ł}{{\L{}}}1 {Ń}{{\'N}}1 {Ó}{{\'O}}1 {Ś}{{\'S}}1 {Ź}{{\'Z}}1 {Ż}{{\.Z}}1,
}


%% Bibliografia: wpisy APA 7, cytowania numeryczne [1] -------------------------
\RequirePackage{csquotes}
\RequirePackage[backend=biber, bibstyle=apa, citestyle=numeric, labelnumber,
  sortcites]{biblatex}
\renewcommand*{\bibfont}{\normalfont\raggedright}
\setlength{\bibitemsep}{0pt}

% Autorzy „A, B, C” zamiast „A, B, \& C”; redaktorzy „A i B”
\DeclareDelimFormat[bib,biblist]{finalnamedelim}{%
  \ifcurrentname{editor}
    {\addspace\bibstring{and}\space}
    {\addcomma\addspace}}
% „red.” małą literą (biblatex-apa daje „Red.”)
\renewbibmacro*{apaeditorstrg}[1]{%
  \iffieldundef{#1type}
    {\ifthenelse{\value{#1}>1\OR\ifandothers{#1}}
       {\bibstring{editors}}
       {\bibstring{editor}}}
    {\ifthenelse{\value{#1}>1\OR\ifandothers{#1}}
       {\bibstring{\thefield{#1type}s}}
       {\bibstring{\thefield{#1type}}}}}
% „wyd. 2” zamiast „2nd ed.”
\DeclareFieldFormat{edition}{%
  \ifinteger{#1}
    {\bibstring{edition}\addnbspace#1}
    {#1\isdot}}

% Styl apa nie ma numerów w wykazie: lista z etykietą „[1]” wyrównaną do lewej.
\DeclareFieldFormat{labelnumberwidth}{\mkbibbrackets{#1}}
\defbibenvironment{bibliography}
  {\list
     {\printtext[labelnumberwidth]{%
        \printfield{labelprefix}%
        \printfield{labelnumber}}}
     {\setlength{\labelwidth}{\labelnumberwidth}%
      \setlength{\labelsep}{1em}%
      \setlength{\leftmargin}{\labelwidth}%
      \addtolength{\leftmargin}{\labelsep}%
      \setlength{\itemindent}{\z@}%
      \setlength{\itemsep}{\bibitemsep}%
      \setlength{\parsep}{\bibparsep}}%
      \renewcommand*{\makelabel}[1]{##1\hss}}
  {\endlist}
  {\item}

%% Dane pracy (ustawiane w metadane.tex) ---------------------------------------
\newcommand*{\autor}[1]{\gdef\PracaAutor{#1}}
\newcommand*{\nralbumu}[1]{\gdef\PracaNrAlbumu{#1}}
\newcommand*{\rodzajpracy}[1]{\gdef\PracaRodzaj{#1}}
\newcommand*{\kierunek}[1]{\gdef\PracaKierunek{#1}}
\newcommand*{\blokdyplomowania}[1]{\gdef\PracaBlokDyplomowania{#1}}
\newcommand*{\tytul}[1]{\gdef\PracaTytul{#1}}
\newcommand*{\tytulang}[1]{\gdef\PracaTytulAng{#1}}
\newcommand*{\promotor}[1]{\gdef\PracaPromotor{#1}}
\newcommand*{\miejscowosc}[1]{\gdef\PracaMiejscowosc{#1}}
\newcommand*{\rok}[1]{\gdef\PracaRok{#1}}
\autor{Imię Nazwisko}
\nralbumu{00000}
\rodzajpracy{magisterska}
\kierunek{Informatyka}
\blokdyplomowania{}
\tytul{Tytuł pracy po polsku}
\tytulang{Thesis title in English}
\promotor{tytuł Imię Nazwisko}
\miejscowosc{Lublin}
\rok{\the\year}

%% Streszczenie / Abstract
\newif\if@pollub@pierwszestreszczenie \@pollub@pierwszestreszczenietrue
\newenvironment{streszczenie}[1][Streszczenie]
  {\if@pollub@pierwszestreszczenie
     \clearpage\global\@pollub@pierwszestreszczeniefalse
   \else
     \par\vspace{2\baselineskip}%
   \fi
   \pdfbookmark[0]{#1}{streszczenie.#1}%
   {\centering\normalfont\fontsize{14}{17}\selectfont\bfseries#1\par}%
   \vspace{6pt}}
  {\par}
\newcommand{\slowakluczowe}[2][Słowa kluczowe]{%
  \par\vspace{\baselineskip}\noindent #1: #2\par}


% Hiperłącza (ładowane na końcu)
\RequirePackage[hidelinks, bookmarksnumbered, unicode]{hyperref}
\RequirePackage{bookmark}
\urlstyle{same}
\AtBeginDocument{\hypersetup{pdftitle={\PracaTytul}, pdfauthor={\PracaAutor}}}
