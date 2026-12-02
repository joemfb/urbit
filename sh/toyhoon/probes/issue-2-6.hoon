=/  ud=type:th    [%atom %ud ~]
=/  x=wing        ~[%x]
=/  bang=naty:th  [%cnts ~[[%& 0]] ~]
=/  n=$-(@ naty:th)  |=(a=@ [%noun ud a])
=/  why  |=(t=tang `(list tape)`(murn t |=(a=tank ?:(?=([%leaf *] a) `p.a ~))))
=/  typ
  |=  [sut=type:th =naty:th]
  =/  r  (mule |.(-:(mint:th sut %noun naty)))
  ?:(?=(%& -.r) [%type p.r] [%crash (why p.r)])
=/  run
  |=  [sut=vase:th =naty:th]
  =/  r  (mule |.((slap:th sut %noun naty)))
  ?:(?=(%& -.r) [%vase p.r] [%crash (why p.r)])
:*
  ::  2: ?^ x, yes-branch returns -.x; x is [* @], value [[1 2] 3]
  ^=  i2  (run [[%face %x [%cell %noun ud]] [[1 2] 3]] [%wtkt x [%cnts ~[[%& 2] %x] ~] (n 0)])
  ::  3: ^+(`@ud`0 x) with x a cell
  ^=  i3  (run [[%face %x [%cell ud ud]] [1 2]] [%ktls (n 0) [%cnts x ~]])
  ::  4: a cell literal cast to $%([%1 @] [%2 @])
  ^=  i4
    =/  uni=type:th  [%bccn (my [1 %ud ud] [2 %ud ud] ~)]
    (typ %noun [%ktls [%noun uni [1 0]] [[%noun [%atom %ud `1] 1] (n 0)]])
  ::  5a: ?@ on an atom
  ^=  i5a  (typ [%face %x ud] [%wtpt x (n 1) (n 2)])
  ::  5b: ?% on the only tag; the no-branch returns x
  ^=  i5b  (typ [%face %x [%bccn (my [1 %ud ud] ~)]] [%wtcn x 1 (n 1) [%cnts x ~]])
  ::  5c: =>(!! 1) and =>(!! a)
  ^=  i5c  (typ %noun [%tsgr bang (n 1)])
  ^=  i5d  (typ %noun [%tsgr bang [%cnts ~[%a] ~]])
  ::  6a: [1 !!]
  ^=  i6a  (typ %noun [(n 1) bang])
  ::  6b: ?@(+2.x x 7), x is $@(@ [* @]), value [5 6]
  ^=  i6b
    %+  run  [[%face %x [%bcpt ud [%cell %noun ud]]] [5 6]]
    [%wtpt ~[[%& 2] %x] [%cnts x ~] (n 7)]
==
