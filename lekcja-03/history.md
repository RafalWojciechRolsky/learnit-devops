    1  sudo apr update && sudo apt upgarde -y
    2  sudo apt update && sudo apt upgarde -y
    3  sudo apt update && sudo apt upgrade -y
    4  cat /etc/passwd
    5  adduser rosky
    6  cat /etc/passwd
    7  usermod -aG sudo rosky
    8  sudo rolsky
    9  sudo - rolsky
   10  cat /etc/passwd
   11  sudo - rosky
   12  sudo rosky
   13  su rosky
   14  exit
   15  date 
   16  hash
   17  nano ~/.bash_alises
   18  nano ~/.bashrc 
   19  bash -n ~/.bashrc
   20  bash -n ~/.bash_aliases
   21  nano ~/.bash_aliases
   22  bash -n ~/.bashrc
   23  bash -n ~/.bash_aliases 
   24  type ll
   25  type mkcd
   26  bash -n ~/.bash_aliases 
   27  nano ~/.bash_aliases 
   28  bash -n ~/.bashrc
   29  rg bash_aliases ~/.bashrc
   30  type ll
   31  type mkcd
   32  bash -n ~/.bash_aliases
   33  source ~/.bashrc
   34  type ll
   35  type mkcd
   36  cat ~/.bashrc 
   37  nano ~/.bashrc 
   38  type mkcd
   39  cat ~/.profile 
   40  echo "$PATH" | tr ':' '\n'
   41  cat /etc/environment
   42  ll /etc/profile.d/
   43  type mkcd
   44  command -v mkcd
   45  which mkcd
   46  command mkcd
   47  ll
   48  echbo "pierwsza"
   49  echo "pierwsza"
   50  echo "druga"
   51  ~~
   52  echo "pierwsza"
   53  echo "druga"
   54  mkdir /tmp/test-historii
   55  cd /tmp/test-historii
   56  pwd
   57  cd ~
   58  rmdir /tmp/test-historii/
   59  echo "pierwsza"
   60  echo {1..3}
   61  echo {a,b}.txt
   62  echo ~
   63  "katalog: $HOME"
   64  echo "katalog: $HOME"
   65  echo "data: $(date +%F)"
   66  echo "sumaL: $((2+4))"
   67  echo "suma: $((2+4))"
   68  N=3
   69  echo {1..$N}
   70  echo "suma: $(2+4)"
   71  echo "suma: $((...))"
   72  echo "$(date +%F)"
   73  echo "$((2+2))"
   74  echo {1..$N}
   75  mkdir -p ~/piaskownica/glob && cd ~/piaskownica/glob
   76  touch raport1.txt raport2.txt raporty.md dane.csv notatka.txt
   77  ll
   78  ls raport?.txt
   79  ls [a-n]*
   80  touch kopia-{2026-01,2026-02}.txt
   81  ll
   82  echo serwer-{01..03}.example.com
   83  ll
   84  echo rm *.txt
   85  ll
   86  printf 'ac\nabc\nabbbc\nadc\n' > wzorce.txt
   87  grep 'ab*c' wzorce.txt
   88  grep -E 'ab?c' wzorce.txt
   89  grep 'a.c' wzorce.txt
   90  pwd
   91  cd ..
   92  KATALOG="moje raporty"
   93  ll
   94  echo 'Zmienna $KATALOG i gwiazdka *'
   95  echo "Zmienna $KATALOG i gwiazdka *"
   96  ls $KATALOG
   97  ll $KATALOG
   98  ls "$KATALOG"
   99  echo "w cudzysłowach: $#"
  100  printf '<%s>\n' $KATALOG
  101  printf '<%s>\n' "$KATALOG"
  102  ls "$KATALOG"
  103  touch "$KATALOG/przyklad.txt"
  104  ls "$KATALOG"
  105  set -- $KATALOG
  106  Po set -- alfa beta gamma masz
  107  set -- alfa beta gamma masz
  108  set --
  109  echo $#
  110  ls /etc /nie-istnieje > wyniki.txt 2> bledy.txt
  111  wc -l wyniki.txt bledy.txt
  112  ls /etc /nie-istnieje 2>/dev/null
  113  echo "pierwsza" > dziennik.txt
  114  echo "druga" >> dziennik.txt
  115  echo "druga" >> dziennik.tx
  116  ls /etc | grep '\.conf$' | wc -l
  117  grep '/bin/bash' /etc/passwd | cut -d: -f1 | sort
  118  ps -eo user= | sort | uniq -c | sort -rn | head -5
  119  pgrep -c bash
  120  ps aux | grep -c '[b]ash'
  121  echo "ala ma kota" | wc -w
  122  ls /etc /nie-istnieje | wc -l
  123  printf 'b\na\nb\n' | sort | uniq -c
  124  printf 'b\na\nb\n'
  125  printf 'b\na\nb\n' | sort 
  126  printf 'b\na\nb\n' | sort | uniq -c
  127  ps aux | grep bash | wc -l
  128  pgrep -c bash
  129  ps aux
  130  echo $SHELL
  131  ps -p $$ -o comm=
  132  cat /etc/shells 
  133  ps -p $$
  134  hash
  135  hash -r
  136  hash
  137  echo $PATH
  138  PROJEKT=DevTAsk
  139  echo $PROJEKT
  140  OPIS="System zarządzania zadaniami"
  141  echo $PROJEKT
  142  echo "$PROJEKT"
  143  echo "$PROJEKT_backup"
  144  echo "${PROJEKT}_backup"
  145  unset PROJEKT
  146  echo "${PROJEKT}_backup"
  147  LOKALNA="widzę tylko ja"
  148  export GLOBALNA="widzą tez moje dzieci"
  149  bash -c 'echo "LOKALNA=[$LOKALNA]"; echo "GLOBALNA=[$GLOBALNA]"
  150  bash -c 'echo "LOKALNA=[$LOKALNA]"; echo "GLOBALNA=[$GLOBALNA]"'
  151  bash -c 'GLOBALNA="zmienione w potonku"; echo "w potoku: $GLOBALNA"'
  152  echo $GLOBALNA
  153  LOKALNA="teraz też pojadę dalej"
  154  export LOKALNA
  155  bash -c 'echo "LOKALNA=[$LOKALNA]"; echo "GLOBALNA=[$GLOBALNA]"'
  156  JEZYK=pl bash -c 'echo "JEZYK w potomku: $JEZYK"'
  157  echo "JEZYK u rodzica: [$JEZYK]"
  158  clear
  159  printenv
  160  env
  161  declare -p LOKALNA
  162  declare -p JEZYK
  163  export -p
  164  printenv | sort | head -10
  165  env -i bash 'echo "PATH w pustym env: [$PATH]"'
  166  bash 'echo "PATH w pustym env: [$PATH]"'
  167  bash 'echo "PATH w pustym envs: [$PATH]"'
  168  bash -c 'echo "PATH w pustym envs: [$PATH]"'
  169  env -i bash -c 'echo "PATH w pustym env: [$PATH]"'
  170  echo ~
  171  echo $LANG
  172  echo $LC_ALL
  173  echo $EDITOR
  174  echo $PS1
  175  echo $?
  176  echo $$
  177  echo $HISTFILE
  178  echo $HISTSIZE
  179  cat /etc/profile
  180  cat /etc/bash.bashrc 
  181  clear
  182  cat >> ~/.bashrc <<'EOF'export KURS_DEVOPS="w trakcie"alias lll='ls -alF --color=auto'alias ..='cd ..'EOF
  183  cat >> ~/.bashrc <<'EOF'export KURS_DEVOPS="w trakcie"alias lll='ls -alF --color=auto'alias ..='cd ..'EOF
  184  ip -br link
  185  ll /etc/ | grep .conf | wc -l
  186  ll /etc/ | grep '\.conf$' | wc -l
  187  ll /etc | grep '\.conf$' | wc -l
  188  ls /etc | grep '\.conf$' | wc -l
  189  cat /etc/passwd | sort | grep bash | wc -l
  190  grep /etc/passwd bash | wc -l
  191  grep bash /etc/passwd | wc -l
  192  grep -c 'bin/bash$' /etc/passwd
  193  ps -eo user=
  194  ps -eo user= | head -10
  195  ps -eo user= | sort | uniq -c /wc -l
  196  ps -eo user= | sort | uniq -c | wc -l
  197  ps -eo user= | sort | uniq -c | sort -rn | head -5
  198  grep ' install ' /var/log/dpkg.log | head -3
  199  grep 'installed' /var/log/dpkg.log | head -3
  200  echo $((grep -c ' install ' /var/log/dpkg.log + grep -c 'installed' /var/log/dpkg.log)) 
  201  grep -c ' install ' /var/log/dpkg.log > test.txt && grep -c 'installed' /var/log/dpkg.log >> test.txt 
  202  grep ' install ' /var/log/dpkg.log | wc -l
  203  grep -c ' install ' /var/log/dpkg.log
  204  ls /etc/ | grep -c '^s'
  205  cut -d: -f7 /etc/passwd | head -10
  206  cut -d: -f7 /etc/passwd | head -10 | sort | uniq -c | sort -rn
  207  cut -d: -f7 /etc/passwd | sort | uniq -c | sort -rn
  208  ls /etc | grep -o '\.[^.]*$' | head
  209  ls /etc | grep -o '\.[^.]*$' | sort | uniq -c | sort -rn  | head -5
  210  tail -n 2 /var/log/dpkg.log
  211  tail -nf 2 /var/log/dpkg.log
  212  tail -f /var/log/dpkg.log
  213  grep -c krakow ~/piaskownica/potoki/dane.txt
  214  grep -v krakow ~/piaskownica/potoki/dane.txt | wc -l
  215  tail -n 2 ~/piaskownica/potoki/dane.txt
  216  sort -n dane.txt
  217  sort -n ~/piaskownica/potoki/dane.txt 
  218  sort -r ~/piaskownica/potoki/dane.txt 
  219  sort -k3 -n -r ~/piaskownica/potoki/dane.txt 
  220  cut -d' ' -f1 ~/piaskownica/potoki/dane.txt 
  221  cat ~/piaskownica/potoki/dane.txt 
  222  cut -d' ' ~/piaskownica/potoki/dane.txt 
  223  cut -d' '-f2 ~/piaskownica/potoki/dane.txt 
  224  cut -d' '-f1 ~/piaskownica/potoki/dane.txt 
  225  cut -d' ' -f2 ~/piaskownica/potoki/dane.txt 
  226  cut -d' ' -f3 ~/piaskownica/potoki/dane.txt 
  227  cut -d'a' -f1 ~/piaskownica/potoki/dane.txt 
  228  cut -c1-3 ~/piaskownica/potoki/dane.txt 
  229  tr ' ' '\n' < ~/piaskownica/potoki/dane.txt 
  230  tr -s ' '  
  231  tr -d 'a' ~/piaskownica/potoki/dane.txt 
  232  cut -d' ' -f1 ~/piaskownica/potoki/dane.txt | sort | uniq -c | sort -rn
  233  sort -k3 -n -r ~/piaskownica/potoki/dane.txt | head -3
  234  cut -d' ' -f2 ~/piaskownica/potoki/dane.txt | sort -u
  235  tr -d 'a' < ~/piaskownica/potoki/dane.txt 
  236  cat ~/piaskownica/potoki/dane.txt | tr -d 'a'
  237  cut -d' ' -f1 ~/piaskownica/potoki/dane.txt | sort | uniq -c | sort -rn
  238  cat ~/piaskownica/potoki/dane.txt 
  239  cut -d' ' -f1 ~/piaskownica/potoki/dane.txt | sort | uniq -c | wc -l
  240  cut -d' ' -f3 ~/piaskownica/potoki/dane.txt | sort -n 
  241  cut -d' ' -f3 ~/piaskownica/potoki/dane.txt | sort -n | head -3
  242  sort -k3 -n -r ~/piaskownica/potoki/dane.txt 
  243  sort -k3 -n -r ~/piaskownica/potoki/dane.txt | tail -n 3
  244  sort -k3 -n ~/piaskownica/potoki/dane.txt | head  -3
  245  tr ' ' ',' < ~/piaskownica/potoki/dane.txt 
  246  cut -d' ' -f2 ~/piaskownica/potoki/dane.txt 
  247*  
  248  tr ' ' ',' < ~/piaskownica/potoki/dane.txt 
  249  man cut
  250  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -f 1,3 
  251  man cut
  252  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -d',' -f 1,3 
  253  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -d, -f2
  254  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -d, -f2 | sort | uniq -c
  255  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -d, -f2 | sort
  256  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -d, -f2 
  257  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -d, -f2 | sort
  258  tr ' ' ',' < ~/piaskownica/potoki/dane.txt | cut -d, -f2 | sort |uniq -c
  259  cat -A ~/piaskownica/potoki/dane.txt 
  260  grep -i 'krakow' ~/piaskownica/potoki/dane.txt 
  261  grep -i 'krakow' ~/piaskownica/potoki/dane.txt | sort -k3 -nr 
  262  grep -i 'krakow' ~/piaskownica/potoki/dane.txt | sort -k3 -n 
  263  clear
  264  ls /etc > /dev/null; echo $?
  265  ls /nie-istnieje 2>/dev/null; echo $?
  266  grep 'nie-ma' /etc/passwd; echo $?
  267  ls ~/.bashrc > /dev/null 2>&1 && echo "istnieje" || echo "brak"
  268  ls ~/.bashr > /dev/null 2>&1 && echo "istnieje" || echo "brak"
  269  grep root /etc/passwd > /dev/null && echo "root jest" || echo "brak roota"
  270  grep rootA /etc/passwd > /dev/null && echo "root jest" || echo "brak roota"
  271  DUP=root
  272  grep $DUP /etc/passwd > /dev/null && echo "$DUP jest" || echo "brak DUP"
  273  DUP=roota
  274  grep $DUP /etc/passwd > /dev/null && echo "$DUP jest" || echo "brak DUP"
  275  DUP=root
  276  grep $DUP /etc/passwd > /dev/null && echo "$DUP jest" || echo "brak $DUP"
  277  DUP=roota
  278  grep $DUP /etc/passwd > /dev/null && echo "$DUP jest" || echo "brak $DUP"
  279  sleep 300 &
  280  jobs
  281  gg %1
  282  fg %1
  283  jobs
  284  kill %1
  285  kill %2
  286  jobs
  287  man 5 passwd | head -10
  288  sort --help | head -5
  289  help cd
  290  apropos copy | head -5
  291  clear
  292  apt update
  293  apt policy htop
  294  apt install -y htop
  295  dpkg -S "$(command -v htop)"
  296  htop
  297  apt policy htop i dpkg -S'
  298  apt policy htop i dpkg -S
  299  echo "Użytkownik $USER pracuje w powłoce $SHELL, katalog domowy: $HOME"
  300  ps -p $$ -o comm=
  301  ps aux | grep bash | wc -l
  302  pgrep -c bash
  303  ps aux | grep -c '[b]ash'
  304  pgrep -a bash
  305  ps aux | grep '[b]ash'
  306  PROJEKT=KursDevOps
  307  echo $PROJEKT
  308  echo "[$PROJEKT]"
  309  bash -c 'echo "[$PROJEKT]"'
  310  export PROJEKT
  311  bash -c 'echo "[$PROJEKT]"'
  312  PROJEKT=KursDevOps
  313  export $PROJEKT
  314  env | grep -E 'PROJEKT|KursDevOps'
  315  env | grep PROJEKT
  316  unset PROJEKT KursDevOps
  317  export -p | grep -E 'PROJEKT|KursDevOps'
  318  PROJEKT=KursDevOps
  319  export -p | grep -E 'PROJEKT|KursDevOps'
  320  env | grep -E 'PROJEKT|KursDevOps'
  321  export PROJEKT
  322  export -p | grep PROJEKT
  323  env | grep PROJEKT
  324  export -p | grep PROJEKT
  325  bash -c 'echo "[$PROJEKT]"'
  326  echo "[$PROJEKT]"
  327  su - root -c 'echo "[$PROJEKT]"'
  328  rg PROJEKT ~/.bashrc ~/.profile
  329  ls /etc | grep -c conf
  330  ls /etc | grep -c '\.conf$'
  331  ls /etc | grep conf | grep -v '\.conf$'
  332  ls /etc | grep '\.conf$' | sort | head -5
  333  clear
  334  ls -l /var/log/dpkg.log
  335  head -3 /var/log/dpkg.log
  336  tail -3 /var/log/dpkg.log
  337  ls -ld ~/piaskownica
  338  grep -c ' install ' /var/log/dpkg.log
  339  head -1 /var/log/dpkg.log | cut -d' ' -f1
  340  tail -1 /var/log/dpkg.log | cut -d' ' -f1
  341  grep ' install ' /var/log/dpkg.log | cut -d' ' -f4 | cut -d: -f1 | sort | uniq -c | sort -rn | head -10
  342  grep ' install ' /var/log/dpkg.log | sort | uniq -c | sort -rn | head -10
  343  grep ' install ' /var/log/dpkg.log | cut -d' ' -f4 | cut -d: -f1 | sort | uniq -c | sort -rn | head -10
  344  grep ' install ' /var/log/dpkg.log | cut -d' ' -f4  sort | uniq -c | sort -rn | head -10
  345  grep ' install ' /var/log/dpkg.log | cut -d' ' -f4 | sort | uniq -c | sort -rn | head -10
  346  grep ' install ' /var/log/dpkg.log | cut -d' ' -f4 | cut -d: -f1 | sort | uniq -c | sort -rn | head -10
  347  {    │   echo "Liczba instalacji:";    │   grep -c ' install ' /var/log/dpkg.log;    │   echo "Pierwsza data:";    │   head -1 /var/log/dpkg.log | cut -d' ' -f1;    │   echo "Ostatnia data:";    │   tail -1 /var/log/dpkg.log | cut -d' ' -f1;    │   echo "Top 10 pakietów:";    │   grep ' install ' /var/log/dpkg.log | cut -d' ' -f4 | cut -d: -f1 | sort | uniq -c | sort -rn | head -10 │ } | tee ~/piaskownica/raport-pakietow.txt; 
  348  grep -c ' install ' /var/log/dpkg.log | tee ~/piaskownica/raport-pakietow.txt
  349  head -1 /var/log/dpkg.log | cut -d' ' -f1 | tee -a ~/piaskownica/raport-pakietow.txt
  350  tail -1 /var/log/dpkg.log | cut -d' ' -f1 | tee -a ~/piaskownica/raport-pakietow.txt
  351  grep ' install ' /var/log/dpkg.log | cut -d' ' -f4 | cut -d: -f1 | sort | uniq -c | sort -rn | head -10 | tee -a ~/piaskownica/raport-pakietow.txt
  352  cat ~/piaskownica/raport-pakietow.txt
  353  clear
  354  ls -la ~/.bash_profile ~/.profile ~/.bashrc ~/.bash_aliases
  355  tail -5 ~/.bashrc
  356  tail -5 ~/.bash_aliases
  357  cat ~/.profile
  358  echo $BASH
  359  cp -a ~/.profile ~/.profile.backup-2026-12-28
  360  cp -a ~/.bashrc ~/.bashrc.backup-2026-12-28
  361  cp -a ~/.bash_aliases ~/.bash_aliases.backup-2026-12-28
  362  ls -l ~/.profile.backup-2026-12-28 ~/.bashrc.backup-2026-12-28 ~/.bash_aliases.backup-2026-12-28
  363  echo 'export STATUS_KURSU=w_trakcie' >> ~/.profile
  364  cat ~/.profile
  365  bash -c 'echo "$STATUS_KURSU"'
  366  source ~/.profile
  367  echo "zmienna: [$STATUS_KURSU]"
  368  env | grep STATUS_KURSU
  369  env
  370  type ll
  371  type mkcd
  372  bash -c 'echo "$STATUS_KURSU"'
  373  echo "$STATUS_KURSU"
  374  bash -c 'echo "$STATUS_KURSU"'
  375  sudo -- bash -c 'echo "$STATUS_KURSU"'
  376  sudo STATUS_KURSU="$STATUS_KURSU" bash -c 'echo "$STATUS_KURSU"'
  377  sudo -E bash -c 'echo "$STATUS_KURSU"'
  378  type ll
  379  type mkcd
  380  clear
  381  ORIG_PATH="$PATH"
  382  mkdir -p ~/piaskownica/bin
  383  printf '#!/bin/bash\necho "to jest moje data z piaskownicy"\n' > ~/piaskownica/bin/data
  384  chmod +x ~/piaskownica/bin/data
  385  ~/piaskownica/bin/data 
  386  ls -l ~/piaskownica/bin/data
  387  export PATH="$HOME/piaskownica/bin:$PATH"
  388  hash -r
  389  type -a data
  390  data
  391  export PATH="$ORIG_PATH:$HOME/piaskownica/bin"
  392  hash -r
  393  type -a data
  394  data 
  395  data() { echo "to jest funkcja data"; }
  396  type -a data
  397  data
  398  type data'
  399  type data
  400  type -a data
  401  alias data='echo "to jest alias data"'
  402  typ -a data
  403  type -a data
  404  data
  405  unalias data
  406  unset -f data
  407  export PATH="$ORIG_PATH"
  408  hash -r
  409  type -a data
  410  echo "$PATH" | tr ':' '\n' | grep piaskownica
  411  apt show htop | head -15
  412  command -v awk
  413  history | awk '{print $2}' | sort | uniq -c | sort -rn | head -5
  414  mc
  415  git clone https://github.com/RafalWojciechRolsky/learnit-1-2.git ~/devops-kurs
  416  ls -ld ~/devops-kurs
  417  command -v awk
  418  history | awk '{print $2}' | sort | uniq -c | sort -rn | head -5
  419  git -C ~/devops-kurs config user.name
  420* git -C ~/devops-kurs config 
  421  git -C ~/devops-kurs config user.name
  422  git -C ~/devops-kurs config user.email
  423  git -C ~/devops-kurs status --short --branch
  424  pwd
  425  git -C ~/devops-kurs config user.name
  426  cd ./devops-kurs/
  427  git config user.name
  428  git config user.email
  429  git status --short --branch
  430  history | awk '{print $2}' | sort | uniq -c | sort -rn | head -5
  431  git switch master
  432  git pull
  433  git switch -c lekcja-03
  434  git status --short --branch
  435  git config user.name
  436  git config user.email
  437  git config user.name
  438  git config user.name "Rafał Majewski"
  439  git config user.email "raaf.em@gmail.com"
  440  git config user.name
  441  git config user.email
  442  for c in echo grep ls type bash; do echo "=== $c ==="; type -a "$c"; command -v "$c"; which "$c"; done
  443  dpkg -S /usr/bin/echo /usr/bin/grep /usr/bin/ls /usr/bin/bash
  444  mkdir -p ~/devops-kurs/lekcja-03
  445  ls
  446  ls ./lekcja-03/
  447  git commit -m "lekcja 3: mapa powłoki"
  448  git status --short --branch
  449  git atstus
  450  git status
  451  git add . 
  452  git status
  453  git commit -m "lekcja 3: mapa powłoki"
  454  git status --short --branch
  455  git commit -m "lekcja 3: mapa powłoki"
  456  git switch master
  457  git merge --ff-only lekcja-03
  458  git push origin master
  459  git config --global credential.helper store
  460  git push origin master
  461  git config --global credential.username RafalWojciechRolsky
  462  git push origin master
  463  cat ./lekcja-03/mapa-powloki.md 
  464  history | awk '{print $2}' | sort | uniq -c | sort -rn | head -5
  465  cat ./lekcja-03/notatka-cudzyslowy.md 
  466  cd ~/piaskownica/cudzyslowy
  467  PLIKI="*.txt"
  468  echo $PLIKI
  469  echo "$PLIKI"
  470  set -x
  471  echo $PLIKI
  472  echo "$PLIKI"
  473  set +x
  474  clear
  475  test
  476  nic
  477  ls
  478  clear
  479  ls
  480  echo *
  481  echo '*.txt'
  482  echo *.txt
  483  printf '<%s>\n' *
  484  KATALOG="katalog ze spacja"
  485  ls $KATALOG
  486  ls "$KATALOG"
  487  cd "$KATALOG" && pwd
  488  ll
  489  ..
  490  cd ..
  491  cd $KATALOG
  492  cd "$KATALOG"
  493  pwd
  494  cd ..
  495  for f in $PLIKI; do echo "-> $f"; done
  496  for f in "$PLIKI"; do echo "-> $f"; done
  497  set -- $PLIKI; echo $#
  498  set -- "$PLIKI"; echo $#
  499  set -- $PLIKI
  500  echo "1: $1"
  501  echo "2: $2"
  502  echo "liczba: $#"
  503  set -- "$PLIKI"
  504  echo "1: $1"
  505  echo "2: $2"
  506  echo "liczba: $#"
  507  history > ~/devops-kurs/lekcja-03/history.md
  508  wc -l ~/devops-kurs/lekcja-03/history.md
  509  cd ~/devops-kurs
  510  git add lekcja-03/notatka-cudzyslowy.md lekcja-03/history.md
  511  git commit -m "lekcja 3: notatka o cudzysłowach i historia"
  512  git push
  513  mkdir -p ~/piaskownica/dzienniki/istnieje
  514  cd ~/piaskownica/dzienniki
  515  touch istnieje/plik.txt
  516  ls istnieje nieistnieje
  517  ls istnieje nieistnieje > wyniki.txt
  518  cat wyniki.txt
  519  ls istnieje nieistnieje 2> bledy.txt
  520  cat bledy.txt
  521  ls istnieje nieistnieje > wszystko.txt 2>&1
  522  cat wszystko.txt
  523  ls -l wyniki.txt bledy.txt wszystko.txt
  524  history > ~/devops-kurs/lekcja-03/history.md
  525  cd ~/devops-kurs
  526  cat lekcja-03/rozdzielone-dzienniki.md
  527  git add . 
  528  git commit -m "lekcja 3: rozdzielone dzienniki"
  529  git push
  530  nano ~/.bash_aliases
  531  source ~/.bashrc
  532  type ll
  533  type la
  534  type ..
  535  type ..gst
  536  type .gst
  537  type gst
  538  type glog
  539  type mkcd
  540  type gclone
  541  bash -ic 'type ll la gst glog mkcd gclone'
  542  mkdir -p ~/devops-kurs/dotfiles
  543  cp ~/.bash_aliases ~/devops-kurs/dotfiles/bash_aliases
  544  git ad d. 
  545  git add .
  546  git commit -m "lekcja 3: osobisty zestaw skrótów"
  547  git push
  548  apt policy ufw
  549  clerar
  550  clear
  551  apt policy ufw
  552  apt show ufw
  553  apt-cache depends ufw
  554  dpkg -L ufw | wc -l
  555  dpkg -L ufw | grep '^/etc/'
  556  history > ~/devops-kurs/lekcja-03/history.md
  557  cd ~/devops-kurs
  558  cat lekcja-03/karta-pakietu-ufw.md
  559  git add . 
  560  git commit -m "lekcja 3: karta pakietu ufw"
  561  git push
  562  ./lekcja-03/raport-dpkg.sh 
  563  ls -l ~/piaskownica/raport-dpkg-2026-12-28.txt
  564  cat /var/log/dpkg.log
  565  grep 'install' /var/log/dpkg.log
  566  grep ' install ' /var/log/dpkg.log
  567  grep -c ' install ' /var/log/dpkg.log
  568  grep ' install ' /var/log/dpkg.log | uniq -c
  569  grep ' install ' /var/log/dpkg.log | uniq -c | wc -l
  570  echo  'grep " install " /var/log/dpkg.log | uniq -c | wc -l'
  571  echo  grep " install " /var/log/dpkg.log | uniq -c | wc -l
  572  echo  grep ' install   /var/log/dpkg.log | uniq -c | wc -l
  573  echo  grep ' install ' /var/log/dpkg.log | uniq -c | wc -l
  574  echo grep ' install ' /var/log/dpkg.log | uniq -c | wc -l
  575  grep ' install ' /var/log/dpkg.log | uniq -c | wc -l
  576  echo "łączną liczbę operacji: "; grep -c  /var/log/dpkg.log 
  577  echo "łączną liczbę operacji: " && grep -c  /var/log/dpkg.log 
  578  echo "łączną liczbę operacji: " grep -c  /var/log/dpkg.log 
  579  echo "łączną liczbę operacji: " && grep -c  /var/log/dpkg.log 
  580  echo "łączną liczbę operacji: " && cat /var/log/dpkg.log | wc -l
  581  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l
  582  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep ' install ' /var/log/dpkg.log 
  583  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log 
  584  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4
  585  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log
  586  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10
  587* 
  588  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | head -5
  589  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | head -10
  590  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | cut -d' ' -f1 
  591  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | cut -d' ' -f1 | uniq -c | head -5
  592  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | cut -d' ' -f1 | uniq -c 
  593  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; echo "Datat: "; cut -d' ' -f4 /var/log/dpkg.log | sort | cut -d' ' -f1 | uniq -c 
  594  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; echo "Datat: "; cut -d' ' -f4 /var/log/dpkg.log | sort | cut -d' ' -f1 | uniq -c | head -5
  595  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; echo "Datat: "; cut -d' ' -f4 /var/log/dpkg.log | sort | cut -d' ' -f1 |
  596* echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; echo "Datat: "; cut -d' ' -f4 /var/log/dpkg.log | sort | cut -
  597  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | head -10
  598  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | head -5 
  599  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c
  600  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | head -5 
  601  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c
  602  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c | cut -d' ' -f2 
  603  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c | cut -d' ' -f1 
  604  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c 
  605  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c | cut -d' '
  606  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c | cut -d' ' -f1
  607  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c | cut -d' ' -f2
  608  echo "łączną liczbę operacji: " ;  cat /var/log/dpkg.log | wc -l ; echo "liczbę operacji instalacji: " ; grep -c ' install ' /var/log/dpkg.log ; echo "dziesięć najczęściej występujących pakietów:  " ; cut -d' ' -f4 /var/log/dpkg.log | sort | uniq -c | head -10 ; echo "data pierwszej instalacji: "; sort -k1 /var/log/dpkg.log | cut -d' ' -f1 | uniq -c | head -1 ; echo "data ostatniej instalacji: " ; sort -k1 -r /var/log/dpkg.log | cut -d' ' -f1 | uniq -c | tail -n 1  
  609  echo "Wszystkie operacje: $(wc -l < /var/log/dpkg.log)"
  610  echo "Operacje instalacji: $(grep -c ' install ' /var/log/dpkg.log)"
  611  echo "Top 10 pakietów:"; grep ' install ' /var/log/dpkg.log | cut -d' ' -f4 | cut -d: -f1 | sort | uniq -c | sort -rn | head -10
  612  echo "Pierwszy wpis: $(head -1 /var/log/dpkg.log | cut -d' ' -f1)"
  613  echo "Ostatni wpis: $(tail -1 /var/log/dpkg.log | cut -d' ' -f1)"
  614  ./lekcja-03/raport-dpkg.sh
  615  ls -l ~/piaskownica/raport-dpkg-2026-12-28.txt
  616  md5sum ~/piaskownica/raport-dpkg-2026-12-28.txt
  617  ./lekcja-03/raport-dpkg.sh /var/log/nieistnieje.log
  618  history > ~/devops-kurs/lekcja-03/history.md
  619  git add . 
  620  git commit -m "lekcja 3: raport z dpkg.log"
  621  git push
  622  cat audyt-ai.md
  623  cat lekcja-03/audyt-ai.md 
  624  history > ~/devops-kurs/lekcja-03/history.md
