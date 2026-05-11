* Stata data import for ICPSR 7441: Survey of Consumer Finances, 1961
* Converted from SPSS data definition statements (November 1977 version)

* Read fixed-width data

infix ///
   int    V1     1-3    ///
   int    V2     4-7    ///
   byte   V3     8-8    ///
   byte   V4     9-9    ///
   int    V5     10-11  ///
   int    V6     12-13  ///
   byte   V7     14-14  ///
   byte   V8     15-15  ///
   byte   V9     16-16  ///
   int    V10    17-18  ///
   int    V11    19-20  ///
   byte   V12    21-21  ///
   byte   V13    22-22  ///
   int    V14    23-24  ///
   int    V15    25-26  ///
   byte   V16    27-27  ///
   int    V17    28-29  ///
   int    V18    30-31  ///
   byte   V19    32-32  ///
   byte   V20    33-33  ///
   int    V21    34-35  ///
   byte   V22    36-36  ///
   int    V23    37-38  ///
   int    V24    39-40  ///
   byte   V25    41-41  ///
   byte   V26    42-42  ///
   byte   V27    43-43  ///
   byte   V28    44-44  ///
   int    V29    45-46  ///
   byte   V30    47-47  ///
   byte   V31    48-48  ///
   byte   V32    49-49  ///
   byte   V33    50-50  ///
   long   V34    51-54  ///
   byte   V35    55-55  ///
   byte   V36    56-56  ///
   byte   V37    57-57  ///
   int    V38    58-59  ///
   int    V39    60-61  ///
   byte   V40    62-62  ///
   long   V41    63-66  ///
   int    V42    67-68  ///
   int    V43    69-70  ///
   byte   V44    71-71  ///
   int    V45    72-73  ///
   byte   V46    74-74  ///
   int    V47    75-76  ///
   byte   V48    77-77  ///
   int    V49    78-79  ///
   byte   V50    80-80  ///
   int    V51    81-82  ///
   int    V52    83-84  ///
   long   V53    85-89  ///
   int    V54    90-91  ///
   long   V55    92-95  ///
   int    V56    96-97  ///
   str3   V57    98-100 ///
   int    V58    101-102 ///
   int    V59    103-104 ///
   int    V60    105-106 ///
   int    V61    107-108 ///
   byte   V62    109-109 ///
   byte   V63    110-110 ///
   byte   V64    111-111 ///
   byte   V65    112-112 ///
   int    V66    113-114 ///
   byte   V67    115-115 ///
   byte   V68    116-116 ///
   byte   V69    117-117 ///
   byte   V70    118-118 ///
   byte   V71    119-119 ///
   byte   V72    120-120 ///
   byte   V73    121-121 ///
   byte   V74    122-122 ///
   byte   V75    123-123 ///
   byte   V76    124-124 ///
   byte   V77    125-125 ///
   byte   V78    126-126 ///
   byte   V79    127-127 ///
   byte   V80    128-128 ///
   byte   V81    129-129 ///
   byte   V82    130-130 ///
   byte   V83    131-131 ///
   byte   V84    132-132 ///
   byte   V85    133-133 ///
   int    V86    134-135 ///
   byte   V87    136-136 ///
   int    V88    137-138 ///
   int    V89    139-140 ///
   int    V90    141-142 ///
   int    V91    143-144 ///
   byte   V92    145-145 ///
   int    V93    146-147 ///
   int    V94    148-149 ///
   int    V95    150-151 ///
   int    V96    152-153 ///
   byte   V97    154-154 ///
   int    V98    155-156 ///
   int    V99    157-158 ///
   int    V100   159-160 ///
   int    V101   161-162 ///
   int    V102   163-164 ///
   int    V103   165-166 ///
   int    V104   167-168 ///
   int    V105   169-170 ///
   byte   V106   171-171 ///
   byte   V107   172-172 ///
   int    V108   173-174 ///
   int    V109   175-176 ///
   int    V110   177-178 ///
   byte   V111   179-179 ///
   byte   V112   180-180 ///
   byte   V113   181-181 ///
   byte   V114   182-182 ///
   byte   V115   183-183 ///
   byte   V116   184-184 ///
   byte   V117   185-185 ///
   int    V118   186-187 ///
   int    V119   188-189 ///
   byte   V120   190-190 ///
   byte   V121   191-191 ///
   long   V122   192-195 ///
   byte   V123   196-196 ///
   byte   V124   197-197 ///
   long   V125   198-202 ///
   byte   V126   203-203 ///
   byte   V127   204-204 ///
   long   V128   205-208 ///
   byte   V129   209-209 ///
   long   V130   210-215 ///
   int    V131   216-217 ///
   int    V132   218-219 ///
   long   V133   220-225 ///
   int    V134   226-227 ///
   int    V135   228-229 ///
   int    V136   230-231 ///
   long   V137   232-236 ///
   long   V138   237-242 ///
   int    V139   243-244 ///
   long   V140   245-250 ///
   int    V141   251-252 ///
   int    V142   253-254 ///
   int    V143   255-256 ///
   int    V144   257-258 ///
   int    V145   259-260 ///
   int    V146   261-262 ///
   int    V147   263-264 ///
   byte   V148   265-265 ///
   int    V149   266-267 ///
   byte   V150   268-268 ///
   byte   V151   269-269 ///
   int    V152   270-271 ///
   int    V153   272-273 ///
   byte   V154   274-274 ///
   int    V155   275-276 ///
   byte   V156   277-277 ///
   long   V157   278-281 ///
   int    V158   282-283 ///
   long   V159   284-287 ///
   int    V160   288-289 ///
   long   V161   290-293 ///
   int    V162   294-295 ///
   long   V163   296-299 ///
   byte   V164   300-300 ///
   long   V165   301-304 ///
   byte   V166   305-305 ///
   long   V167   306-309 ///
   byte   V168   310-310 ///
   int    V169   311-312 ///
   int    V170   313-315 ///
   byte   V171   316-316 ///
   int    V172   317-318 ///
   int    V173   319-320 ///
   byte   V174   321-321 ///
   byte   V175   322-322 ///
   int    V176   323-324 ///
   byte   V177   325-325 ///
   byte   V178   326-326 ///
   byte   V179   327-327 ///
   byte   V180   328-328 ///
   long   V181   329-332 ///
   byte   V182   333-333 ///
   long   V183   334-337 ///
   byte   V184   338-338 ///
   long   V185   339-342 ///
   byte   V186   343-343 ///
   int    V187   344-345 ///
   int    V188   346-347 ///
   int    V189   348-349 ///
   int    V190   350-351 ///
   int    V191   352-353 ///
   int    V192   354-355 ///
   int    V193   356-357 ///
   int    V194   358-359 ///
   int    V195   360-361 ///
   int    V196   362-363 ///
   byte   V197   364-364 ///
   byte   V198   365-365 ///
   byte   V199   366-366 ///
   byte   V200   367-367 ///
   byte   V201   368-368 ///
   byte   V202   369-369 ///
   long   V203   370-373 ///
   byte   V204   374-374 ///
   int    V205   375-376 ///
   long   V206   377-380 ///
   long   V207   381-384 ///
   long   V208   385-388 ///
   long   V209   389-392 ///
   long   V210   393-396 ///
   long   V211   397-400 ///
   int    V212   401-402 ///
   int    V213   403-404 ///
   int    V214   405-406 ///
   int    V215   407-408 ///
   int    V216   409-410 ///
   byte   V217   411-411 ///
   byte   V218   412-412 ///
   byte   V219   413-413 ///
   byte   V220   414-414 ///
   int    V221   415-417 ///
   byte   V222   418-418 ///
   long   V223   419-424 ///
   int    V224   425-426 ///
   long   V225   427-431 ///
   long   V226   432-436 ///
   long   V227   437-441 ///
   long   V228   442-446 ///
   long   V229   447-452 ///
   long   V230   453-457 ///
   long   V231   458-463 ///
   int    V232   464-465 ///
   int    V233   466-467 ///
   int    V234   468-469 ///
   int    V235   470-471 ///
   int    V236   472-473 ///
   byte   V237   474-474 ///
   byte   V238   475-475 ///
   byte   V239   476-476 ///
   byte   V240   477-477 ///
   byte   V241   478-478 ///
   byte   V242   479-479 ///
   byte   V243   480-480 ///
   byte   V244   481-481 ///
   long   V245   482-486 ///
   byte   V246   487-487 ///
   byte   V247   488-488 ///
   byte   V248   489-489 ///
   byte   V249   490-490 ///
   byte   V250   491-491 ///
   byte   V251   492-492 ///
   byte   V252   493-493 ///
   byte   V253   494-494 ///
   byte   V254   495-495 ///
   byte   V255   496-496 ///
   byte   V256   497-497 ///
   byte   V257   498-498 ///
   int    V258   499-499 ///
   int    V259   500-500 ///
   int    V260   501-502 ///
   int    V261   503-504 ///
   byte   V262   505-505 ///
   byte   V263   506-506 ///
   byte   V264   507-507 ///
   int    V265   508-509 ///
   int    V266   510-511 ///
   byte   V267   512-512 ///
   byte   V268   513-513 ///
   byte   V269   514-514 ///
   byte   V270   515-515 ///
   byte   V271   516-516 ///
   byte   V272   517-517 ///
   int    V273   518-519 ///
   byte   V274   520-520 ///
   int    V275   521-522 ///
   byte   V276   523-523 ///
   byte   V277   524-524 ///
   int    V278   525-526 ///
   int    V279   527-528 ///
   byte   V280   529-529 ///
   byte   V281   530-530 ///
   int    V282   531-532 ///
   byte   V283   533-533 ///
   int    V284   534-535 ///
   int    V285   536-537 ///
   int    V286   538-539 ///
   byte   V287   540-540 ///
   byte   V288   541-541 ///
   byte   V289   542-542 ///
   byte   V290   543-543 ///
   byte   V291   544-544 ///
   byte   V292   545-545 ///
   byte   V293   546-546 ///
   byte   V294   547-547 ///
   byte   V295   548-548 ///
   byte   V296   549-549 ///
   byte   V297   550-550 ///
   byte   V298   551-551 ///
   byte   V299   552-552 ///
   byte   V300   553-553 ///
   long   V301   554-558 ///
   byte   V302   559-559 ///
   byte   V303   560-560 ///
   int    V304   561-562 ///
   byte   V305   563-563 ///
   byte   V306   564-564 ///
   long   V307   565-570 ///
   byte   V308   571-571 ///
   int    V309   572-573 ///
   long   V310   574-579 ///
   int    V311   580-581 ///
   int    V312   582-583 ///
   long   V313   584-589 ///
   int    V314   590-591 ///
   long   V315   592-597 ///
   int    V316   598-599 ///
   int    V317   600-601 ///
   long   V318   602-607 ///
   int    V319   608-609 ///
   int    V320   610-611 ///
   int    V321   612-613 ///
   byte   V322   614-614 ///
   byte   V323   615-615 ///
   byte   V324   616-616 ///
   int    V325   617-618 ///
   int    V326   619-620 ///
   byte   V327   621-621 ///
   byte   V328   622-622 ///
   byte   V329   623-623 ///
   int    V330   624-625 ///
   int    V331   626-627 ///
   byte   V332   628-628 ///
   int    V333   629-630 ///
   int    V334   631-632 ///
   byte   V335   633-633 ///
   byte   V336   634-634 ///
   byte   V337   635-635 ///
   int    V338   636-637 ///
   int    V339   638-639 ///
   int    V340   640-641 ///
   int    V341   642-643 ///
   int    V342   644-645 ///
   byte   V343   646-646 ///
   int    V344   647-648 ///
   int    V345   649-650 ///
   int    V346   651-652 ///
   int    V347   653-654 ///
   int    V348   655-656 ///
   byte   V349   657-657 ///
   byte   V350   658-658 ///
   byte   V351   659-659 ///
   byte   V352   660-660 ///
   byte   V353   661-661 ///
   byte   V354   662-662 ///
   byte   V355   663-663 ///
   byte   V356   664-664 ///
   byte   V357   665-665 ///
   byte   V358   666-666 ///
   byte   V359   667-667 ///
   byte   V360   668-668 ///
   byte   V361   669-669 ///
   byte   V362   670-670 ///
   int    V363   671-672 ///
   byte   V364   673-673 ///
   byte   V365   674-674 ///
   int    V366   675-676 ///
   int    V367   677-678 ///
   byte   V368   679-679 ///
   byte   V369   680-680 ///
   byte   V370   681-681 ///
   byte   V371   682-682 ///
   byte   V372   683-683 ///
   byte   V373   684-684 ///
   byte   V374   685-685 ///
   byte   V375   686-686 ///
   byte   V376   687-687 ///
   int    V377   688-689 ///
   byte   V378   690-690 ///
   byte   V379   691-691 ///
   int    V380   692-693 ///
   int    V381   694-695 ///
   int    V382   696-697 ///
   int    V383   698-699 ///
   int    V384   700-701 ///
   int    V385   702-703 ///
   int    V386   704-705 ///
   byte   V387   706-706 ///
   int    V388   707-708 ///
   int    V389   709-710 ///
   int    V390   711-712 ///
   byte   V391   713-713 ///
   int    V392   714-715 ///
   int    V393   716-717 ///
   int    V394   718-719 ///
   int    V395   720-721 ///
   byte   V396   722-722 ///
   long   V397   723-728 ///
   byte   V398   729-729 ///
   int    V399   730-731 ///
   int    V400   732-733 ///
   int    V401   734-735 ///
   int    V402   736-737 ///
   int    V403   738-739 ///
   int    V404   740-741 ///
   int    V405   742-743 ///
   int    V406   744-745 ///
   byte   V407   746-746 ///
   int    V408   747-748 ///
   long   V409   749-754 ///
   long   V410   755-760 ///
   long   V411   761-766 ///
   long   V412   767-772 ///
   long   V413   773-778 ///
   long   V414   779-784 ///
   using "07441-0001-Data.txt"

* -----------------------------------------------------------------------
* Step 2: Missing values
* Replace sentinel values with Stata system missing (.)
* LO THRU -X  =>  replace var = . if var <= -X
* X THRU HI   =>  replace var = . if var >= X
* standalone 0 =>  replace var = . if var == 0
* -----------------------------------------------------------------------

* V1: LO THRU -9
replace V1 = . if V1 <= -9

* V2: LO THRU -9
replace V2 = . if V2 <= -9

* V3: 8 THRU HI
replace V3 = . if V3 >= 8

* V4: 9 THRU HI
replace V4 = . if V4 >= 9

* V5 V6: LO THRU -9, 0
foreach v of varlist V5 V6 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* V7: 9 THRU HI
replace V7 = . if V7 >= 9

* V8: 9 THRU HI, 0
replace V8 = . if V8 >= 9 | V8 == 0

* V9: 9 THRU HI
replace V9 = . if V9 >= 9

* V10 V11: LO THRU -9, 0
foreach v of varlist V10 V11 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* V12: 8 THRU HI
replace V12 = . if V12 >= 8

* V13: 9 THRU HI
replace V13 = . if V13 >= 9

* V14 V15: 99 THRU HI, 0
foreach v of varlist V14 V15 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V16: 8 THRU HI
replace V16 = . if V16 >= 8

* V17 V18: 99 THRU HI, 0
foreach v of varlist V17 V18 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V19 V20: 9 THRU HI, 0
foreach v of varlist V19 V20 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V21: 11 THRU HI, 0
replace V21 = . if V21 >= 11 | V21 == 0

* V22: 8 THRU HI
replace V22 = . if V22 >= 8

* V23 V24: 98 THRU HI, 0
foreach v of varlist V23 V24 {
    replace `v' = . if `v' >= 98 | `v' == 0
}

* V25 V26: 8 THRU HI
foreach v of varlist V25 V26 {
    replace `v' = . if `v' >= 8
}

* V27: 9 THRU HI
replace V27 = . if V27 >= 9

* V28: 8 THRU HI
replace V28 = . if V28 >= 8

* V29: 99 THRU HI, 0
replace V29 = . if V29 >= 99 | V29 == 0

* V30: 9 THRU HI
replace V30 = . if V30 >= 9

* V31 V32 V33: 9 THRU HI, 0
foreach v of varlist V31 V32 V33 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V34: LO THRU -999, 0
replace V34 = . if V34 <= -999 | V34 == 0

* V35: 9 THRU HI, 0
replace V35 = . if V35 >= 9 | V35 == 0

* V36: 9 THRU HI, 0
replace V36 = . if V36 >= 9 | V36 == 0

* V37: 8 THRU HI
replace V37 = . if V37 >= 8

* V38 V39: 99 THRU HI, 0
foreach v of varlist V38 V39 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V40: 9 THRU HI
replace V40 = . if V40 >= 9

* V41: LO THRU -999, 0
replace V41 = . if V41 <= -999 | V41 == 0

* V42: 9 THRU HI, 0
replace V42 = . if V42 >= 9 | V42 == 0

* V43: LO THRU -9, 0
replace V43 = . if V43 <= -9 | V43 == 0

* V44: 9 THRU HI, 0
replace V44 = . if V44 >= 9 | V44 == 0

* V45: LO THRU -9, 0
replace V45 = . if V45 <= -9 | V45 == 0

* V46: 9 THRU HI, 0
replace V46 = . if V46 >= 9 | V46 == 0

* V47: LO THRU -9, 0
replace V47 = . if V47 <= -9 | V47 == 0

* V48: 9 THRU HI, 0
replace V48 = . if V48 >= 9 | V48 == 0

* V49: LO THRU -9, 0
replace V49 = . if V49 <= -9 | V49 == 0

* V50: 9 THRU HI, 0
replace V50 = . if V50 >= 9 | V50 == 0

* V51: LO THRU -9, 0
replace V51 = . if V51 <= -9 | V51 == 0

* V52: LO THRU -9
replace V52 = . if V52 <= -9

* V54 V55: LO THRU -9
foreach v of varlist V54 V55 {
    replace `v' = . if `v' <= -9
}

* V56: 99 THRU HI
replace V56 = . if V56 >= 99

* V58: 99 THRU HI
replace V58 = . if V58 >= 99

* V59: 9 THRU HI
replace V59 = . if V59 >= 9

* V60: LO THRU -9
replace V60 = . if V60 <= -9

* V61: 99 THRU HI
replace V61 = . if V61 >= 99

* V62 V63 V64 V65: 9 THRU HI
foreach v of varlist V62 V63 V64 V65 {
    replace `v' = . if `v' >= 9
}

* V66: LO THRU -9
replace V66 = . if V66 <= -9

* V67: 9 THRU HI
replace V67 = . if V67 >= 9

* V68 V69 V70 V71: 9 THRU HI, 0
foreach v of varlist V68 V69 V70 V71 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V72 V73 V74: 9 THRU HI
foreach v of varlist V72 V73 V74 {
    replace `v' = . if `v' >= 9
}

* V75: 9 THRU HI, 0
replace V75 = . if V75 >= 9 | V75 == 0

* V76 V77: 9 THRU HI
foreach v of varlist V76 V77 {
    replace `v' = . if `v' >= 9
}

* V78: 9 THRU HI, 0
replace V78 = . if V78 >= 9 | V78 == 0

* V79 V80 V81 V82 V83 V84 V85: 9 THRU HI
foreach v of varlist V79 V80 V81 V82 V83 V84 V85 {
    replace `v' = . if `v' >= 9
}

* V86: LO THRU -9
replace V86 = . if V86 <= -9

* V87: 9 THRU HI
replace V87 = . if V87 >= 9

* V88 V89 V90 V91: LO THRU -9
foreach v of varlist V88 V89 V90 V91 {
    replace `v' = . if `v' <= -9
}

* V92: 9 THRU HI
replace V92 = . if V92 >= 9

* V93 V94 V95 V96: LO THRU -9
foreach v of varlist V93 V94 V95 V96 {
    replace `v' = . if `v' <= -9
}

* V97: 9 THRU HI, 0
replace V97 = . if V97 >= 9 | V97 == 0

* V98: LO THRU -9, 0
replace V98 = . if V98 <= -9 | V98 == 0

* V99 V100 V101 V102 V103 V104 V105: LO THRU -9
foreach v of varlist V99 V100 V101 V102 V103 V104 V105 {
    replace `v' = . if `v' <= -9
}

* V106 V107: 9 THRU HI
foreach v of varlist V106 V107 {
    replace `v' = . if `v' >= 9
}

* V108: 11 THRU HI
replace V108 = . if V108 >= 11

* V109 V110: LO THRU -9
foreach v of varlist V109 V110 {
    replace `v' = . if `v' <= -9
}

* V111 V112 V113 V114 V115 V116: 9 THRU HI, 0
foreach v of varlist V111 V112 V113 V114 V115 V116 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V117: 8 THRU HI
replace V117 = . if V117 >= 8

* V118 V119: 99 THRU HI, 0
foreach v of varlist V118 V119 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V120: 9 THRU HI
replace V120 = . if V120 >= 9

* V121: 9 THRU HI, 0
replace V121 = . if V121 >= 9 | V121 == 0

* V122: LO THRU -999, 0
replace V122 = . if V122 <= -999 | V122 == 0

* V123: 9 THRU HI, 0
replace V123 = . if V123 >= 9 | V123 == 0

* V124: 9 THRU HI, 0
replace V124 = . if V124 >= 9 | V124 == 0

* V125: LO THRU -9999, 0
replace V125 = . if V125 <= -9999 | V125 == 0

* V126: 9 THRU HI, 0
replace V126 = . if V126 >= 9 | V126 == 0

* V127: 9 THRU HI
replace V127 = . if V127 >= 9

* V128: 9999 THRU HI, 0
replace V128 = . if V128 >= 9999 | V128 == 0

* V129: 9 THRU HI, 0
replace V129 = . if V129 >= 9 | V129 == 0

* V130: 0
replace V130 = . if V130 == 0

* V131: 99 THRU HI
replace V131 = . if V131 >= 99

* V132: LO THRU -9
replace V132 = . if V132 <= -9

* V133: 0
replace V133 = . if V133 == 0

* V134: LO THRU -9
replace V134 = . if V134 <= -9

* V135 V136 V137: LO THRU -9
foreach v of varlist V135 V136 V137 {
    replace `v' = . if `v' <= -9
}

* V138: 0
replace V138 = . if V138 == 0

* V139: LO THRU -9
replace V139 = . if V139 <= -9

* V140: 0
replace V140 = . if V140 == 0

* V141 V142 V143 V144: LO THRU -9
foreach v of varlist V141 V142 V143 V144 {
    replace `v' = . if `v' <= -9
}

* V145: LO THRU -9, 0
replace V145 = . if V145 <= -9 | V145 == 0

* V146 V147: 99 THRU HI, 0
foreach v of varlist V146 V147 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V148: 9 THRU HI, 0
replace V148 = . if V148 >= 9 | V148 == 0

* V149: 99 THRU HI, 0
replace V149 = . if V149 >= 99 | V149 == 0

* V150: 9 THRU HI, 0
replace V150 = . if V150 >= 9 | V150 == 0

* V151: 9 THRU HI, 0
replace V151 = . if V151 >= 9 | V151 == 0

* V152 V153: 99 THRU HI, 0
foreach v of varlist V152 V153 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V154: 9 THRU HI, 0
replace V154 = . if V154 >= 9 | V154 == 0

* V155: 99 THRU HI, 0
replace V155 = . if V155 >= 99 | V155 == 0

* V156: 9 THRU HI, 0
replace V156 = . if V156 >= 9 | V156 == 0

* V157: 0
replace V157 = . if V157 == 0

* V158: LO THRU -9, 0
replace V158 = . if V158 <= -9 | V158 == 0

* V159: 0
replace V159 = . if V159 == 0

* V160: LO THRU -9, 0
replace V160 = . if V160 <= -9 | V160 == 0

* V161: 0
replace V161 = . if V161 == 0

* V162: LO THRU -9, 0
replace V162 = . if V162 <= -9 | V162 == 0

* V163: 0
replace V163 = . if V163 == 0

* V164: 9 THRU HI, 0
replace V164 = . if V164 >= 9 | V164 == 0

* V165: LO THRU -999, 0
replace V165 = . if V165 <= -999 | V165 == 0

* V166: 9 THRU HI, 0
replace V166 = . if V166 >= 9 | V166 == 0

* V167: LO THRU -999, 0
replace V167 = . if V167 <= -999 | V167 == 0

* V168: 9 THRU HI, 0
replace V168 = . if V168 >= 9 | V168 == 0

* V169: LO THRU -9, 0
replace V169 = . if V169 <= -9 | V169 == 0

* V170: LO THRU -99, 0
replace V170 = . if V170 <= -99 | V170 == 0

* V171: 9 THRU HI, 0
replace V171 = . if V171 >= 9 | V171 == 0

* V172 V173: 99 THRU HI, 0
foreach v of varlist V172 V173 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V174 V175: 9 THRU HI, 0
foreach v of varlist V174 V175 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V176: 99 THRU HI, 0
replace V176 = . if V176 >= 99 | V176 == 0

* V177 V178 V179: 9 THRU HI, 0
foreach v of varlist V177 V178 V179 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V180: 9 THRU HI
replace V180 = . if V180 >= 9

* V181: LO THRU -999, 0
replace V181 = . if V181 <= -999 | V181 == 0

* V182: 9 THRU HI, 0
replace V182 = . if V182 >= 9 | V182 == 0

* V183: LO THRU -999, 0
replace V183 = . if V183 <= -999 | V183 == 0

* V184: 9 THRU HI, 0
replace V184 = . if V184 >= 9 | V184 == 0

* V185: LO THRU -999, 0
replace V185 = . if V185 <= -999 | V185 == 0

* V186: 9 THRU HI, 0
replace V186 = . if V186 >= 9 | V186 == 0

* V187-V196: LO THRU -9, 0
foreach v of varlist V187 V188 V189 V190 V191 V192 V193 V194 V195 V196 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* V197-V202: 9 THRU HI, 0
foreach v of varlist V197 V198 V199 V200 V201 V202 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V203: LO THRU -999, 0
replace V203 = . if V203 <= -999 | V203 == 0

* V204: 9 THRU HI, 0
replace V204 = . if V204 >= 9 | V204 == 0

* V205: LO THRU -9
replace V205 = . if V205 <= -9

* V206 V207 V208 V209 V210: 0
foreach v of varlist V206 V207 V208 V209 V210 {
    replace `v' = . if `v' == 0
}

* V211: LO THRU -999, 0
replace V211 = . if V211 <= -999 | V211 == 0

* V212 V213 V214 V215 V216: LO THRU -9, 0
foreach v of varlist V212 V213 V214 V215 V216 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* V217 V218 V219 V220: 9 THRU HI, 0
foreach v of varlist V217 V218 V219 V220 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V221: 999 THRU HI, 0
replace V221 = . if V221 >= 999 | V221 == 0

* V222: 9 THRU HI, 0
replace V222 = . if V222 >= 9 | V222 == 0

* V223: 0
replace V223 = . if V223 == 0

* V224: 11 THRU HI
replace V224 = . if V224 >= 11

* V225 V226 V227 V228: LO THRU -9999, 0
foreach v of varlist V225 V226 V227 V228 {
    replace `v' = . if `v' <= -9999 | `v' == 0
}

* V229 V230 V231: 0
foreach v of varlist V229 V230 V231 {
    replace `v' = . if `v' == 0
}

* V232 V233 V234 V235 V236: LO THRU -9
foreach v of varlist V232 V233 V234 V235 V236 {
    replace `v' = . if `v' <= -9
}

* V237-V244: 9 THRU HI
foreach v of varlist V237 V238 V239 V240 V241 V242 V243 V244 {
    replace `v' = . if `v' >= 9
}

* V245: LO THRU -9999, 0
replace V245 = . if V245 <= -9999 | V245 == 0

* V246-V252: 9 THRU HI
foreach v of varlist V246 V247 V248 V249 V250 V251 V252 {
    replace `v' = . if `v' >= 9
}

* V253-V257: 8 THRU HI
foreach v of varlist V253 V254 V255 V256 V257 {
    replace `v' = . if `v' >= 8
}

* V258 V259: 9 THRU HI, 0
foreach v of varlist V258 V259 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V260 V261: LO THRU -9
foreach v of varlist V260 V261 {
    replace `v' = . if `v' <= -9
}

* V262: 9 THRU HI
replace V262 = . if V262 >= 9

* V263 V264: 9 THRU HI, 0
foreach v of varlist V263 V264 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V265: 99 THRU HI
replace V265 = . if V265 >= 99

* V266: 99 THRU HI, 0
replace V266 = . if V266 >= 99 | V266 == 0

* V267-V272: 9 THRU HI, 0
foreach v of varlist V267 V268 V269 V270 V271 V272 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V273: LO THRU -9, 0
replace V273 = . if V273 <= -9 | V273 == 0

* V274: 9 THRU HI, 0
replace V274 = . if V274 >= 9 | V274 == 0

* V275: 11 THRU HI
replace V275 = . if V275 >= 11

* V276 V277: 9 THRU HI, 0
foreach v of varlist V276 V277 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V278 V279: 11 THRU HI, 0
foreach v of varlist V278 V279 {
    replace `v' = . if `v' >= 11 | `v' == 0
}

* V280 V281: 9 THRU HI, 0
foreach v of varlist V280 V281 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V282: 11 THRU HI
replace V282 = . if V282 >= 11

* V283: 9 THRU HI, 0
replace V283 = . if V283 >= 9 | V283 == 0

* V284 V285: 99 THRU HI, 0
foreach v of varlist V284 V285 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* V286-V295: 9 THRU HI, 0
foreach v of varlist V286 V287 V288 V289 V290 V291 V292 V293 V294 V295 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V296 V297: 8 THRU HI, 0
foreach v of varlist V296 V297 {
    replace `v' = . if `v' >= 8 | `v' == 0
}

* V298 V299 V300: 9 THRU HI, 0
foreach v of varlist V298 V299 V300 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V301: LO THRU -9999, 0
replace V301 = . if V301 <= -9999 | V301 == 0

* V302: 9 THRU HI, 0
replace V302 = . if V302 >= 9 | V302 == 0

* V303: 9 THRU HI
replace V303 = . if V303 >= 9

* V304: LO THRU -9, 0
replace V304 = . if V304 <= -9 | V304 == 0

* V305 V306: 9 THRU HI, 0
foreach v of varlist V305 V306 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V307: LO THRU -99999, 0
replace V307 = . if V307 <= -99999 | V307 == 0

* V308: 9 THRU HI
replace V308 = . if V308 >= 9

* V309: LO THRU -9
replace V309 = . if V309 <= -9

* V310: 0
replace V310 = . if V310 == 0

* V311 V312: LO THRU -9, 0
foreach v of varlist V311 V312 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* V313: 0
replace V313 = . if V313 == 0

* V314: LO THRU -9, 0
replace V314 = . if V314 <= -9 | V314 == 0

* V315: 0
replace V315 = . if V315 == 0

* V316 V317: LO THRU -9, 0
foreach v of varlist V316 V317 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* V318: 0
replace V318 = . if V318 == 0

* V319 V320 V321: LO THRU -9, 0
foreach v of varlist V319 V320 V321 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* V322 V323 V324: 9 THRU HI, 0
foreach v of varlist V322 V323 V324 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V325 V326: 10 THRU HI, 0
foreach v of varlist V325 V326 {
    replace `v' = . if `v' >= 10 | `v' == 0
}

* V327: 9 THRU HI
replace V327 = . if V327 >= 9

* V328 V329: 9 THRU HI, 0
foreach v of varlist V328 V329 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V330: 99 THRU HI, 0
replace V330 = . if V330 >= 99 | V330 == 0

* V331: 11 THRU HI, 0
replace V331 = . if V331 >= 11 | V331 == 0

* V332: 9 THRU HI, 0
replace V332 = . if V332 >= 9 | V332 == 0

* V333 V334: 11 THRU HI, 0
foreach v of varlist V333 V334 {
    replace `v' = . if `v' >= 11 | `v' == 0
}

* V335 V336 V337: 9 THRU HI, 0
foreach v of varlist V335 V336 V337 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V338: 10 THRU HI, 0
replace V338 = . if V338 >= 10 | V338 == 0

* V339 V340 V341 V342: 11 THRU HI, 0
foreach v of varlist V339 V340 V341 V342 {
    replace `v' = . if `v' >= 11 | `v' == 0
}

* V343 V344 V345 V346: 9 THRU HI, 0
foreach v of varlist V343 V344 V345 V346 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V347: 11 THRU HI, 0
replace V347 = . if V347 >= 11 | V347 == 0

* V348: LO THRU -9
replace V348 = . if V348 <= -9

* V349-V360: 9 THRU HI, 0
foreach v of varlist V349 V350 V351 V352 V353 V354 V355 V356 V357 V358 V359 V360 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V361: 9 THRU HI
replace V361 = . if V361 >= 9

* V362: 9 THRU HI, 0
replace V362 = . if V362 >= 9 | V362 == 0

* V363: 11 THRU HI, 0
replace V363 = . if V363 >= 11 | V363 == 0

* V364 V365: 9 THRU HI, 0
foreach v of varlist V364 V365 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V366 V367: 10 THRU HI
foreach v of varlist V366 V367 {
    replace `v' = . if `v' >= 10
}

* V368-V376: 9 THRU HI, 0
foreach v of varlist V368 V369 V370 V371 V372 V373 V374 V375 V376 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* V377: LO THRU -9
replace V377 = . if V377 <= -9

* V378 V379: 9 THRU HI
foreach v of varlist V378 V379 {
    replace `v' = . if `v' >= 9
}

* V380: LO THRU -9, 99
replace V380 = . if V380 <= -9 | V380 == 99

* V381: 11 THRU HI
replace V381 = . if V381 >= 11

* V382: LO THRU -9
replace V382 = . if V382 <= -9

* V383: LO THRU -9, 9
replace V383 = . if V383 <= -9 | V383 == 9

* V384 V385: LO THRU -9
foreach v of varlist V384 V385 {
    replace `v' = . if `v' <= -9
}

* V386: LO THRU -9, 9
replace V386 = . if V386 <= -9 | V386 == 9

* V387: 9 THRU HI, 0
replace V387 = . if V387 >= 9 | V387 == 0

* V388 V389 V390: 10 THRU HI
foreach v of varlist V388 V389 V390 {
    replace `v' = . if `v' >= 10
}

* V391: 9 THRU HI, 0
replace V391 = . if V391 >= 9 | V391 == 0

* V392 V393: 10 THRU HI
foreach v of varlist V392 V393 {
    replace `v' = . if `v' >= 10
}

* V394: 11 THRU HI, 0
replace V394 = . if V394 >= 11 | V394 == 0

* V395: 10 THRU HI
replace V395 = . if V395 >= 10

* V396: 9 THRU HI
replace V396 = . if V396 >= 9

* V397: LO THRU -99999, 0
replace V397 = . if V397 <= -99999 | V397 == 0

* V398: 9 THRU HI
replace V398 = . if V398 >= 9

* V399-V405: 11 THRU HI, 0
foreach v of varlist V399 V400 V401 V402 V403 V404 V405 {
    replace `v' = . if `v' >= 11 | `v' == 0
}

* V406: LO THRU -9, 0
replace V406 = . if V406 <= -9 | V406 == 0

* V407: 9 THRU HI
replace V407 = . if V407 >= 9

* V408: 10 THRU HI
replace V408 = . if V408 >= 10

* V409-V414: LO THRU -99999, 0
foreach v of varlist V409 V410 V411 V412 V413 V414 {
    replace `v' = . if `v' <= -99999 | `v' == 0
}

* Save dataset

save "SCF_1961.dta", replace
