=/  ud=type:th  [%atom %ud ~]
::  issue 1, first row: $@(%1 [@ @]) joined with $@(%2 [^ @])
=/  a=type:th  [%bcpt [%bcwt (my [1 %ud] ~)] [%cell ud ud]]
=/  b=type:th  [%bcpt [%bcwt (my [2 %ud] ~)] [%cell [%cell %noun %noun] ud]]
=/  u  (make-union:th a b)
::  issue 8: x(+ 3) with x of type $@(@ [@ @]), then ?:(& x(+ 3) 5)
=/  sut=type:th  [%face %x [%bcpt ud [%cell ud ud]]]
=/  edit=naty:th  [%cnts ~[[%| 0 `%x]] ~[[~[[%& 3]] [%noun ud 3]]]]
=/  flag=type:th  [%bcwt (my [%& %f] [%| %f] ~)]
=/  cond=naty:th  [%wtcl [%noun flag 0] edit [%noun ud 5]]
:*  join=u
    nests=[a=(nest:th u a) b=(nest:th u b)]
    edit-type=(mule |.(-:(mint:th sut %noun edit)))
    cond=(mule |.((slap:th [sut [1 2]] %noun cond)))
==
