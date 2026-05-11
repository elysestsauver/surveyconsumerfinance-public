* Survey of Consumer Finances, 1962 (ICPSR 7442)
* Stata data definition file

* STEP 1: Read the fixed-width data file
infix ///
   int    v1      1-3    ///
   int    v2      4-7    ///
   byte   v3      8-8    ///
   byte   v4      9-9    ///
   byte   v5      10-11  ///
   byte   v6      12-13  ///
   byte   v7      14-14  ///
   byte   v8      15-15  ///
   byte   v9      16-16  ///
   byte   v10     17-18  ///
   byte   v11     19-20  ///
   byte   v12     21-21  ///
   byte   v13     22-22  ///
   byte   v14     23-23  ///
   byte   v15     24-24  ///
   byte   v16     25-25  ///
   byte   v17     26-27  ///
   byte   v18     28-29  ///
   byte   v19     30-30  ///
   byte   v20     31-31  ///
   byte   v21     32-32  ///
   byte   v22     33-33  ///
   byte   v23     34-34  ///
   byte   v24     35-35  ///
   byte   v25     36-37  ///
   byte   v26     38-39  ///
   byte   v27     40-40  ///
   byte   v28     41-41  ///
   byte   v29     42-42  ///
   byte   v30     43-43  ///
   byte   v31     44-44  ///
   byte   v32     45-45  ///
   byte   v33     46-46  ///
   byte   v34     47-48  ///
   byte   v35     49-49  ///
   byte   v36     50-50  ///
   byte   v37     51-51  ///
   int    v38     52-55  ///
   byte   v39     56-56  ///
   byte   v40     57-57  ///
   byte   v41     58-59  ///
   byte   v42     60-61  ///
   byte   v43     62-62  ///
   int    v44     63-66  ///
   byte   v45     67-67  ///
   byte   v46     68-68  ///
   byte   v47     69-69  ///
   byte   v48     70-70  ///
   byte   v49     71-71  ///
   byte   v50     72-72  ///
   byte   v51     73-73  ///
   byte   v52     74-74  ///
   byte   v53     75-75  ///
   byte   v54     76-77  ///
   byte   v55     78-79  ///
   byte   v56     80-80  ///
   byte   v57     81-81  ///
   byte   v58     82-82  ///
   long   v59     83-87  ///
   byte   v60     88-88  ///
   byte   v61     89-89  ///
   byte   v62     90-91  ///
   byte   v63     92-92  ///
   byte   v64     93-94  ///
   byte   v65     95-96  ///
   str3   v66     97-99  ///
   byte   v67     100-101 ///
   byte   v68     102-103 ///
   byte   v69     104-104 ///
   byte   v70     105-106 ///
   byte   v71     107-107 ///
   byte   v72     108-108 ///
   byte   v73     109-109 ///
   byte   v74     110-110 ///
   byte   v75     111-111 ///
   byte   v76     112-112 ///
   byte   v77     113-113 ///
   byte   v78     114-114 ///
   byte   v79     115-115 ///
   int    v80     116-119 ///
   int    v81     120-123 ///
   byte   v82     124-124 ///
   byte   v83     125-125 ///
   byte   v84     126-126 ///
   byte   v85     127-127 ///
   byte   v86     128-128 ///
   byte   v87     129-129 ///
   byte   v88     130-130 ///
   byte   v89     131-131 ///
   byte   v90     132-132 ///
   byte   v91     133-133 ///
   byte   v92     134-134 ///
   byte   v93     135-135 ///
   byte   v94     136-136 ///
   byte   v95     137-137 ///
   byte   v96     138-138 ///
   byte   v97     139-139 ///
   byte   v98     140-140 ///
   byte   v99     141-141 ///
   byte   v100    142-142 ///
   byte   v101    143-144 ///
   byte   v102    145-145 ///
   byte   v103    146-146 ///
   byte   v104    147-147 ///
   byte   v105    148-148 ///
   byte   v106    149-150 ///
   byte   v107    151-152 ///
   byte   v108    153-154 ///
   byte   v109    155-156 ///
   byte   v110    157-157 ///
   byte   v111    158-158 ///
   byte   v112    159-159 ///
   byte   v113    160-161 ///
   byte   v114    162-162 ///
   byte   v115    163-163 ///
   byte   v116    164-164 ///
   byte   v117    165-165 ///
   int    v118    166-168 ///
   byte   v119    169-169 ///
   long   v120    170-175 ///
   byte   v121    176-177 ///
   byte   v122    178-178 ///
   byte   v123    179-179 ///
   long   v124    180-184 ///
   byte   v125    185-185 ///
   byte   v126    186-186 ///
   long   v127    187-191 ///
   byte   v128    192-192 ///
   int    v129    193-195 ///
   byte   v130    196-196 ///
   int    v131    197-199 ///
   byte   v132    200-200 ///
   byte   v133    201-201 ///
   byte   v134    202-202 ///
   int    v135    203-206 ///
   byte   v136    207-207 ///
   byte   v137    208-208 ///
   long   v138    209-213 ///
   byte   v139    214-214 ///
   byte   v140    215-215 ///
   byte   v141    216-216 ///
   byte   v142    217-217 ///
   long   v143    218-223 ///
   byte   v144    224-224 ///
   byte   v145    225-226 ///
   byte   v146    227-227 ///
   byte   v147    228-228 ///
   byte   v148    229-230 ///
   byte   v149    231-231 ///
   byte   v150    232-232 ///
   byte   v151    233-234 ///
   byte   v152    235-236 ///
   byte   v153    237-238 ///
   byte   v154    239-239 ///
   byte   v155    240-241 ///
   byte   v156    242-243 ///
   byte   v157    244-244 ///
   byte   v158    245-245 ///
   byte   v159    246-247 ///
   byte   v160    248-248 ///
   byte   v161    249-249 ///
   byte   v162    250-251 ///
   byte   v163    252-253 ///
   byte   v164    254-254 ///
   byte   v165    255-256 ///
   byte   v166    257-257 ///
   int    v167    258-261 ///
   byte   v168    262-263 ///
   int    v169    264-267 ///
   byte   v170    268-269 ///
   int    v171    270-273 ///
   byte   v172    274-275 ///
   str4   v173    276-279 ///
   byte   v174    280-280 ///
   int    v175    281-284 ///
   byte   v176    285-285 ///
   int    v177    286-289 ///
   byte   v178    290-290 ///
   byte   v179    291-291 ///
   int    v180    292-294 ///
   byte   v181    295-295 ///
   byte   v182    296-297 ///
   byte   v183    298-299 ///
   byte   v184    300-300 ///
   byte   v185    301-301 ///
   byte   v186    302-302 ///
   byte   v187    303-303 ///
   byte   v188    304-304 ///
   byte   v189    305-305 ///
   byte   v190    306-306 ///
   byte   v191    307-308 ///
   byte   v192    309-309 ///
   byte   v193    310-311 ///
   byte   v194    312-313 ///
   int    v195    314-317 ///
   byte   v196    318-318 ///
   int    v197    319-322 ///
   byte   v198    323-323 ///
   int    v199    324-327 ///
   byte   v200    328-328 ///
   byte   v201    329-330 ///
   byte   v202    331-331 ///
   byte   v203    332-333 ///
   byte   v204    334-335 ///
   byte   v205    336-336 ///
   byte   v206    337-337 ///
   byte   v207    338-338 ///
   byte   v208    339-339 ///
   byte   v209    340-340 ///
   byte   v210    341-341 ///
   byte   v211    342-342 ///
   byte   v212    343-343 ///
   byte   v213    344-344 ///
   byte   v214    345-345 ///
   byte   v215    346-346 ///
   byte   v216    347-347 ///
   byte   v217    348-349 ///
   byte   v218    350-350 ///
   byte   v219    351-351 ///
   byte   v220    352-352 ///
   byte   v221    353-353 ///
   byte   v222    354-354 ///
   int    v223    355-358 ///
   byte   v224    359-359 ///
   byte   v225    360-360 ///
   byte   v226    361-361 ///
   byte   v227    362-362 ///
   byte   v228    363-363 ///
   byte   v229    364-364 ///
   byte   v230    365-365 ///
   byte   v231    366-366 ///
   byte   v232    367-367 ///
   byte   v233    368-368 ///
   byte   v234    369-369 ///
   byte   v235    370-370 ///
   byte   v236    371-371 ///
   byte   v237    372-372 ///
   byte   v238    373-373 ///
   byte   v239    374-374 ///
   byte   v240    375-375 ///
   byte   v241    376-376 ///
   byte   v242    377-377 ///
   byte   v243    378-378 ///
   int    v244    379-382 ///
   int    v245    383-386 ///
   int    v246    387-390 ///
   int    v247    391-394 ///
   int    v248    395-398 ///
   int    v249    399-401 ///
   int    v250    402-405 ///
   int    v251    406-409 ///
   byte   v252    410-410 ///
   byte   v253    411-411 ///
   byte   v254    412-412 ///
   byte   v255    413-413 ///
   byte   v256    414-414 ///
   byte   v257    415-415 ///
   byte   v258    416-416 ///
   byte   v259    417-417 ///
   byte   v260    418-418 ///
   byte   v261    419-419 ///
   int    v262    420-423 ///
   byte   v263    424-424 ///
   int    v264    425-428 ///
   byte   v265    429-429 ///
   int    v266    430-433 ///
   byte   v267    434-434 ///
   int    v268    435-438 ///
   byte   v269    439-439 ///
   int    v270    440-442 ///
   byte   v271    443-443 ///
   byte   v272    444-444 ///
   byte   v273    445-445 ///
   byte   v274    446-446 ///
   byte   v275    447-448 ///
   byte   v276    449-450 ///
   byte   v277    451-451 ///
   byte   v278    452-452 ///
   byte   v279    453-453 ///
   byte   v280    454-454 ///
   byte   v281    455-456 ///
   long   v282    457-461 ///
   long   v283    462-466 ///
   long   v284    467-471 ///
   long   v285    472-476 ///
   long   v286    477-482 ///
   long   v287    483-487 ///
   long   v288    488-493 ///
   byte   v289    494-495 ///
   byte   v290    496-497 ///
   byte   v291    498-499 ///
   byte   v292    500-501 ///
   byte   v293    502-503 ///
   byte   v294    504-504 ///
   byte   v295    505-505 ///
   byte   v296    506-506 ///
   byte   v297    507-507 ///
   byte   v298    508-508 ///
   byte   v299    509-509 ///
   long   v300    510-514 ///
   byte   v301    515-515 ///
   byte   v302    516-516 ///
   byte   v303    517-517 ///
   byte   v304    518-518 ///
   byte   v305    519-519 ///
   byte   v306    520-520 ///
   byte   v307    521-521 ///
   byte   v308    522-522 ///
   byte   v309    523-523 ///
   byte   v310    524-524 ///
   byte   v311    525-525 ///
   byte   v312    526-526 ///
   byte   v313    527-527 ///
   byte   v314    528-529 ///
   byte   v315    530-531 ///
   byte   v316    532-532 ///
   byte   v317    533-534 ///
   byte   v318    535-535 ///
   byte   v319    536-536 ///
   byte   v320    537-538 ///
   byte   v321    539-540 ///
   byte   v322    541-541 ///
   byte   v323    542-542 ///
   byte   v324    543-543 ///
   byte   v325    544-544 ///
   byte   v326    545-545 ///
   byte   v327    546-546 ///
   long   v328    547-551 ///
   byte   v329    552-552 ///
   long   v330    553-557 ///
   byte   v331    558-558 ///
   byte   v332    559-559 ///
   byte   v333    560-560 ///
   long   v334    561-565 ///
   byte   v335    566-566 ///
   byte   v336    567-567 ///
   byte   v337    568-569 ///
   byte   v338    570-570 ///
   byte   v339    571-571 ///
   long   v340    572-577 ///
   byte   v341    578-578 ///
   long   v342    579-584 ///
   byte   v343    585-585 ///
   byte   v344    586-586 ///
   byte   v345    587-587 ///
   long   v346    588-592 ///
   byte   v347    593-593 ///
   byte   v348    594-594 ///
   byte   v349    595-595 ///
   byte   v350    596-596 ///
   byte   v351    597-598 ///
   byte   v352    599-600 ///
   byte   v353    601-601 ///
   byte   v354    602-602 ///
   byte   v355    603-603 ///
   byte   v356    604-604 ///
   byte   v357    605-605 ///
   byte   v358    606-606 ///
   byte   v359    607-608 ///
   byte   v360    609-609 ///
   int    v361    610-613 ///
   byte   v362    614-614 ///
   byte   v363    615-615 ///
   byte   v364    616-616 ///
   byte   v365    617-617 ///
   byte   v366    618-619 ///
   byte   v367    620-620 ///
   long   v368    621-626 ///
   byte   v369    627-627 ///
   byte   v370    628-628 ///
   long   v371    629-634 ///
   byte   v372    635-635 ///
   long   v373    636-641 ///
   byte   v374    642-642 ///
   byte   v375    643-643 ///
   byte   v376    644-644 ///
   long   v377    645-650 ///
   byte   v378    651-651 ///
   byte   v379    652-652 ///
   long   v380    653-658 ///
   byte   v381    659-659 ///
   byte   v382    660-660 ///
   byte   v383    661-661 ///
   byte   v384    662-662 ///
   byte   v385    663-664 ///
   byte   v386    665-665 ///
   long   v387    666-670 ///
   byte   v388    671-672 ///
   byte   v389    673-674 ///
   byte   v390    675-676 ///
   byte   v391    677-678 ///
   byte   v392    679-680 ///
   long   v393    681-686 ///
   byte   v394    687-687 ///
   byte   v395    688-688 ///
   long   v396    689-694 ///
   byte   v397    695-695 ///
   long   v398    696-701 ///
   byte   v399    702-702 ///
   byte   v400    703-703 ///
   long   v401    704-709 ///
   byte   v402    710-710 ///
   byte   v403    711-711 ///
   byte   v404    712-712 ///
   byte   v405    713-713 ///
   byte   v406    714-714 ///
   byte   v407    715-715 ///
   byte   v408    716-716 ///
   long   v409    717-722 ///
   byte   v410    723-723 ///
   long   v411    724-729 ///
   byte   v412    730-730 ///
   byte   v413    731-731 ///
   long   v414    732-737 ///
   byte   v415    738-738 ///
   byte   v416    739-739 ///
   byte   v417    740-740 ///
   byte   v418    741-741 ///
   byte   v419    742-742 ///
   byte   v420    743-743 ///
   byte   v421    744-744 ///
   byte   v422    745-745 ///
   byte   v423    746-746 ///
   byte   v424    747-748 ///
   int    v425    749-751 ///
   byte   v426    752-753 ///
   byte   v427    754-754 ///
   byte   v428    755-755 ///
   long   v429    756-761 ///
   byte   v430    762-762 ///
   long   v431    763-768 ///
   byte   v432    769-769 ///
   long   v433    770-775 ///
   byte   v434    776-776 ///
   long   v435    777-782 ///
   byte   v436    783-783 ///
   long   v437    784-789 ///
   byte   v438    790-790 ///
   long   v439    791-796 ///
   byte   v440    797-797 ///
   long   v441    798-803 ///
   byte   v442    804-804 ///
   long   v443    805-810 ///
   byte   v444    811-811 ///
   byte   v445    812-813 ///
   byte   v446    814-814 ///
   byte   v447    815-815 ///
   byte   v448    816-816 ///
   byte   v449    817-817 ///
   byte   v450    818-818 ///
   byte   v451    819-819 ///
   byte   v452    820-820 ///
   byte   v453    821-821 ///
   byte   v454    822-822 ///
   byte   v455    823-823 ///
   byte   v456    824-824 ///
   byte   v457    825-825 ///
   byte   v458    826-826 ///
   byte   v459    827-827 ///
   byte   v460    828-828 ///
   byte   v461    829-829 ///
   byte   v462    830-830 ///
   byte   v463    831-831 ///
   byte   v464    832-832 ///
   byte   v465    833-834 ///
   byte   v466    835-835 ///
   byte   v467    836-836 ///
   byte   v468    837-837 ///
   byte   v469    838-838 ///
   byte   v470    839-839 ///
   byte   v471    840-840 ///
   byte   v472    841-841 ///
   byte   v473    842-842 ///
   byte   v474    843-843 ///
   byte   v475    844-844 ///
   byte   v476    845-845 ///
   byte   v477    846-846 ///
   long   v478    847-851 ///
   byte   v479    852-852 ///
   int    v480    853-855 ///
   byte   v481    856-856 ///
   byte   v482    857-857 ///
   byte   v483    858-858 ///
   byte   v484    859-859 ///
   byte   v485    860-860 ///
   byte   v486    861-861 ///
   byte   v487    862-863 ///
   byte   v488    864-864 ///
   byte   v489    865-866 ///
   byte   v490    867-867 ///
   byte   v491    868-868 ///
   byte   v492    869-869 ///
   int    v493    870-872 ///
   byte   v494    873-873 ///
   int    v495    874-877 ///
   byte   v496    878-878 ///
   byte   v497    879-879 ///
   byte   v498    880-880 ///
   byte   v499    881-881 ///
   byte   v500    882-883 ///
   byte   v501    884-884 ///
   byte   v502    885-885 ///
   byte   v503    886-886 ///
   byte   v504    887-888 ///
   byte   v505    889-889 ///
   byte   v506    890-890 ///
   byte   v507    891-891 ///
   byte   v508    892-892 ///
   byte   v509    893-893 ///
   byte   v510    894-894 ///
   byte   v511    895-895 ///
   byte   v512    896-896 ///
   byte   v513    897-898 ///
   byte   v514    899-900 ///
   byte   v515    901-902 ///
   byte   v516    903-904 ///
   byte   v517    905-905 ///
   byte   v518    906-906 ///
   byte   v519    907-907 ///
   byte   v520    908-908 ///
   byte   v521    909-909 ///
   byte   v522    910-910 ///
   byte   v523    911-911 ///
   byte   v524    912-912 ///
   byte   v525    913-913 ///
   byte   v526    914-914 ///
   byte   v527    915-915 ///
   byte   v528    916-917 ///
   byte   v529    918-919 ///
   byte   v530    920-921 ///
   byte   v531    922-923 ///
   byte   v532    924-924 ///
   byte   v533    925-925 ///
   byte   v534    926-926 ///
   byte   v535    927-927 ///
   byte   v536    928-928 ///
   byte   v537    929-929 ///
   byte   v538    930-930 ///
   byte   v539    931-931 ///
   byte   v540    932-932 ///
   byte   v541    933-933 ///
   byte   v542    934-934 ///
   byte   v543    935-935 ///
   byte   v544    936-936 ///
   byte   v545    937-937 ///
   byte   v546    938-938 ///
   byte   v547    939-939 ///
   byte   v548    940-940 ///
   byte   v549    941-942 ///
   byte   v550    943-944 ///
   byte   v551    945-945 ///
   byte   v552    946-946 ///
   long   v553    947-952 ///
   long   v554    953-958 ///
   long   v555    959-964 ///
   long   v556    965-970 ///
   long   v557    971-976 ///
   long   v558    977-982 ///
   long   v559    983-988 ///
   long   v560    989-994 ///
   long   v561    995-1000 ///
   long   v562    1001-1006 ///
   long   v563    1007-1012 ///
   int    v564    1013-1015 ///
   byte   v565    1016-1017 ///
   int    v566    1018-1020 ///
   byte   v567    1021-1022 ///
   byte   v568    1023-1023 ///
   byte   v569    1024-1024 ///
   byte   v570    1025-1025 ///
   byte   v571    1026-1027 ///
   byte   v572    1028-1028 ///
   byte   v573    1029-1030 ///
   byte   v574    1031-1031 ///
   byte   v575    1032-1033 ///
   byte   v576    1034-1035 ///
   byte   v577    1036-1036 ///
   long   v578    1037-1042 ///
   int    v579    1043-1046 ///
   long   v580    1047-1052 ///
   long   v581    1053-1058 ///
   long   v582    1059-1064 ///
   long   v583    1065-1070 ///
   long   v584    1071-1076 ///
   long   v585    1077-1081 ///
   byte   v586    1082-1083 ///
   byte   v587    1084-1085 ///
   byte   v588    1086-1086 ///
   byte   v589    1087-1087 ///
   byte   v590    1088-1088 ///
   byte   v591    1089-1089 ///
   byte   v592    1090-1090 ///
   byte   v593    1091-1091 ///
   long   v594    1092-1097 ///
   long   v595    1098-1103 ///
   long   v596    1104-1109 ///
   long   v597    1110-1115 ///
   long   v598    1116-1121 ///
   long   v599    1122-1126 ///
   int    v600    1127-1130 ///
   int    v601    1131-1134 ///
   byte   v602    1135-1136 ///
   byte   v603    1137-1138 ///
   byte   v604    1139-1140 ///
   byte   v605    1141-1141 ///
   byte   v606    1142-1142 ///
   byte   v607    1143-1143 ///
   byte   v608    1144-1144 ///
   byte   v609    1145-1145 ///
   byte   v610    1146-1146 ///
   byte   v611    1147-1147 ///
   byte   v612    1148-1149 ///
   byte   v613    1150-1151 ///
   byte   v614    1152-1153 ///
   byte   v615    1154-1154 ///
   long   v616    1155-1160 ///
   int    v617    1161-1164 ///
   long   v618    1165-1170 ///
   long   v619    1171-1176 ///
   long   v620    1177-1182 ///
   long   v621    1183-1188 ///
   byte   v622    1189-1190 ///
   byte   v623    1191-1192 ///
   byte   v624    1193-1194 ///
   byte   v625    1195-1195 ///
   byte   v626    1196-1196 ///
   byte   v627    1197-1198 ///
   long   v628    1199-1204 ///
   byte   v629    1205-1206 ///
   using "07442-0001-Data.txt"

* Missing value assignments for 1962 survey file
* Converted from SPSS MISSING vALUES statements
* LO THRU -X  =>  replace var = . if var <= -X
* X THRU HI   =>  replace var = . if var >= X
* standalone value => replace var = . if var == X

* v1: LO THRU -9
replace v1 = . if v1 <= -9

* v2: LO THRU -9
replace v2 = . if v2 <= -9

* v3: 8 THRU HI
replace v3 = . if v3 >= 8

* v4: 9 THRU HI
replace v4 = . if v4 >= 9

* v5 v6: LO THRU -9
foreach v of varlist v5 v6 {
    replace `v' = . if `v' <= -9
}

* v7: 9 THRU HI
replace v7 = . if v7 >= 9

* v8: 9 THRU HI, 0
replace v8 = . if v8 >= 9 | v8 == 0

* v9: 9 THRU HI
replace v9 = . if v9 >= 9

* v10 v11: LO THRU -9, 0
foreach v of varlist v10 v11 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* v12: 8 THRU HI
replace v12 = . if v12 >= 8

* v13: 8 THRU HI
replace v13 = . if v13 >= 8

* v14 v15: 9 THRU HI, 0
foreach v of varlist v14 v15 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v16: 8 THRU HI
replace v16 = . if v16 >= 8

* v17: 98 THRU HI
replace v17 = . if v17 >= 98

* v18: LO THRU -9, 0
replace v18 = . if v18 <= -9 | v18 == 0

* v19 v20: 8 THRU HI
foreach v of varlist v19 v20 {
    replace `v' = . if `v' >= 8
}

* v21: 9 THRU HI
replace v21 = . if v21 >= 9

* v22: 8 THRU HI, 0
replace v22 = . if v22 >= 8 | v22 == 0

* v23: 9 THRU HI, 0
replace v23 = . if v23 >= 9 | v23 == 0

* v24: 9 THRU HI
replace v24 = . if v24 >= 9

* v25 v26: 99 THRU HI, 0
foreach v of varlist v25 v26 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* v27: 9 THRU HI
replace v27 = . if v27 >= 9

* v28 v29 v30: 9 THRU HI, 0
foreach v of varlist v28 v29 v30 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v31: 9 THRU HI
replace v31 = . if v31 >= 9

* v32: 9 THRU HI, 0
replace v32 = . if v32 >= 9 | v32 == 0

* v33: 8 THRU HI
replace v33 = . if v33 >= 8

* v34: 99 THRU HI, 0
replace v34 = . if v34 >= 99 | v34 == 0

* v35: 9 THRU HI
replace v35 = . if v35 >= 9

* v36: 9 THRU HI, 0
replace v36 = . if v36 >= 9 | v36 == 0

* v37: 9 THRU HI, 0
replace v37 = . if v37 >= 9 | v37 == 0

* v38: LO THRU -999, 0
replace v38 = . if v38 <= -999 | v38 == 0

* v39: 9 THRU HI, 0
replace v39 = . if v39 >= 9 | v39 == 0

* v40: 9 THRU HI
replace v40 = . if v40 >= 9

* v41: 99 THRU HI, 0
replace v41 = . if v41 >= 99 | v41 == 0

* v42: LO THRU -9, 0
replace v42 = . if v42 <= -9 | v42 == 0

* v43: 8 THRU HI
replace v43 = . if v43 >= 8

* v44: LO THRU -999, 0
replace v44 = . if v44 <= -999 | v44 == 0

* v45 v46 v47 v48 v49 v50 v51 v52 v53: 9 THRU HI, 0
foreach v of varlist v45 v46 v47 v48 v49 v50 v51 v52 v53 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v54: LO THRU -9, 0
replace v54 = . if v54 <= -9 | v54 == 0

* v55: LO THRU -9
replace v55 = . if v55 <= -9

* v56 v57 v58: 9 THRU HI
foreach v of varlist v56 v57 v58 {
    replace `v' = . if `v' >= 9
}

* v59: LO THRU -9
replace v59 = . if v59 <= -9

* v60 v61: 9 THRU HI
foreach v of varlist v60 v61 {
    replace `v' = . if `v' >= 9
}

* v62: LO THRU -9
replace v62 = . if v62 <= -9

* v63: 9 (exact value)
replace v63 = . if v63 == 9

* v64: LO THRU -9
replace v64 = . if v64 <= -9

* v65: 99 THRU HI
replace v65 = . if v65 >= 99

* v67: 99 THRU HI
replace v67 = . if v67 >= 99

* v68: LO THRU -9, 0
replace v68 = . if v68 <= -9 | v68 == 0

* v69: 9 THRU HI
replace v69 = . if v69 >= 9

* v70: 99 THRU HI
replace v70 = . if v70 >= 99

* v71 v72 v73 v74 v75 v76 v77 v78 v79: 9 THRU HI
foreach v of varlist v71 v72 v73 v74 v75 v76 v77 v78 v79 {
    replace `v' = . if `v' >= 9
}

* v80 v81: LO THRU -9
foreach v of varlist v80 v81 {
    replace `v' = . if `v' <= -9
}

* v82 v83 v84 v85 v86: 9 THRU HI, 0
foreach v of varlist v82 v83 v84 v85 v86 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v87 v88 v89: 9 THRU HI
foreach v of varlist v87 v88 v89 {
    replace `v' = . if `v' >= 9
}

* v90: 9 THRU HI, 0
replace v90 = . if v90 >= 9 | v90 == 0

* v91 v92 v93 v94 v95 v96 v97: 9 THRU HI
foreach v of varlist v91 v92 v93 v94 v95 v96 v97 {
    replace `v' = . if `v' >= 9
}

* v98 v99: 9 THRU HI, 0
foreach v of varlist v98 v99 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v100: 9 THRU HI
replace v100 = . if v100 >= 9

* v101: 99 (exact value)
replace v101 = . if v101 == 99

* v102: 9 THRU HI, 0
replace v102 = . if v102 >= 9 | v102 == 0

* v103 v104 v105: 9 THRU HI
foreach v of varlist v103 v104 v105 {
    replace `v' = . if `v' >= 9
}

* v106: LO THRU -9, 0
replace v106 = . if v106 <= -9 | v106 == 0

* v107 v108: LO THRU -9
foreach v of varlist v107 v108 {
    replace `v' = . if `v' <= -9
}

* v109: LO THRU -9, 8
replace v109 = . if v109 <= -9 | v109 == 8

* v110 v111 v112: 9 THRU HI
foreach v of varlist v110 v111 v112 {
    replace `v' = . if `v' >= 9
}

* v113: LO THRU -9
replace v113 = . if v113 <= -9

* v114 v115 v116: 9 THRU HI
foreach v of varlist v114 v115 v116 {
    replace `v' = . if `v' >= 9
}

* v117: 9 THRU HI, 0
replace v117 = . if v117 >= 9 | v117 == 0

* v118: LO THRU -99, 0
replace v118 = . if v118 <= -99 | v118 == 0

* v119: 9 THRU HI, 0
replace v119 = . if v119 >= 9 | v119 == 0

* v120 v121: LO THRU -9, 0
foreach v of varlist v120 v121 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* v122 v123: 9 THRU HI, 0
foreach v of varlist v122 v123 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v124: LO THRU -9999, 0
replace v124 = . if v124 <= -9999 | v124 == 0

* v125 v126: 9 THRU HI, 0
foreach v of varlist v125 v126 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v127: LO THRU -9, 0
replace v127 = . if v127 <= -9 | v127 == 0

* v128: 9 THRU HI, 0
replace v128 = . if v128 >= 9 | v128 == 0

* v129: LO THRU -99, 0
replace v129 = . if v129 <= -99 | v129 == 0

* v130: 9 THRU HI, 0
replace v130 = . if v130 >= 9 | v130 == 0

* v131: LO THRU -99, 0
replace v131 = . if v131 <= -99 | v131 == 0

* v132 v133: 9 THRU HI, 0
foreach v of varlist v132 v133 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v134: 9 THRU HI
replace v134 = . if v134 >= 9

* v135: LO THRU -999, 0
replace v135 = . if v135 <= -999 | v135 == 0

* v136 v137: 9 THRU HI
foreach v of varlist v136 v137 {
    replace `v' = . if `v' >= 9
}

* v138: LO THRU -9999, 0
replace v138 = . if v138 <= -9999 | v138 == 0

* v139: 9 THRU HI, 0
replace v139 = . if v139 >= 9 | v139 == 0

* v140 v141 v142: 9 THRU HI
foreach v of varlist v140 v141 v142 {
    replace `v' = . if `v' >= 9
}

* v143: LO THRU -9
replace v143 = . if v143 <= -9

* v144: 9 THRU HI
replace v144 = . if v144 >= 9

* v145: LO THRU -9
replace v145 = . if v145 <= -9

* v146 v147: 9 THRU HI
foreach v of varlist v146 v147 {
    replace `v' = . if `v' >= 9
}

* v148: LO THRU -9
replace v148 = . if v148 <= -9

* v149 v150: 9 THRU HI
foreach v of varlist v149 v150 {
    replace `v' = . if `v' >= 9
}

* v151 v152 v153: LO THRU -9
foreach v of varlist v151 v152 v153 {
    replace `v' = . if `v' <= -9
}

* v154: 9 THRU HI, 0
replace v154 = . if v154 >= 9 | v154 == 0

* v155 v156: 99 THRU HI, 0
foreach v of varlist v155 v156 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* v157 v158: 9 THRU HI, 0
foreach v of varlist v157 v158 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v159: 99 THRU HI, 0
replace v159 = . if v159 >= 99 | v159 == 0

* v160 v161: 9 THRU HI, 0
foreach v of varlist v160 v161 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v162 v163: 99 THRU HI, 0
foreach v of varlist v162 v163 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* v164: 9 THRU HI, 0
replace v164 = . if v164 >= 9 | v164 == 0

* v165: 99 THRU HI, 0
replace v165 = . if v165 >= 99 | v165 == 0

* v166: 9 THRU HI, 0
replace v166 = . if v166 >= 9 | v166 == 0

* v167 v168 v169 v170 v171 v172: LO THRU -9, 0
foreach v of varlist v167 v168 v169 v170 v171 v172 {
    replace `v' = . if `v' <= -9 | `v' == 0
}

* v174: 9 THRU HI, 0
replace v174 = . if v174 >= 9 | v174 == 0

* v175: LO THRU -999, 0
replace v175 = . if v175 <= -999 | v175 == 0

* v176: 9 THRU HI, 0
replace v176 = . if v176 >= 9 | v176 == 0

* v177: LO THRU -999, 0
replace v177 = . if v177 <= -999 | v177 == 0

* v178 v179: 9 THRU HI, 0
foreach v of varlist v178 v179 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v180: LO THRU -99, 0
replace v180 = . if v180 <= -99 | v180 == 0

* v181: 9 THRU HI, 0
replace v181 = . if v181 >= 9 | v181 == 0

* v182 v183: 99 THRU HI, 0
foreach v of varlist v182 v183 {
    replace `v' = . if `v' >= 99 | `v' == 0
}

* v184 v185: 9 THRU HI, 0
foreach v of varlist v184 v185 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v186 v187 v188 v189 v190: 9 THRU HI
foreach v of varlist v186 v187 v188 v189 v190 {
    replace `v' = . if `v' >= 9
}

* v191: LO THRU -9
replace v191 = . if v191 <= -9

* v192: 9 THRU HI
replace v192 = . if v192 >= 9

* v193 v194: LO THRU -9
foreach v of varlist v193 v194 {
    replace `v' = . if `v' <= -9
}

* v195: LO THRU -999, 0
replace v195 = . if v195 <= -999 | v195 == 0

* v196: 9 THRU HI, 0
replace v196 = . if v196 >= 9 | v196 == 0

* v197: LO THRU -999, 0
replace v197 = . if v197 <= -999 | v197 == 0

* v198: 9 THRU HI, 0
replace v198 = . if v198 >= 9 | v198 == 0

* v199: LO THRU -999, 0
replace v199 = . if v199 <= -999 | v199 == 0

* v200: 9 THRU HI, 0
replace v200 = . if v200 >= 9 | v200 == 0

* v201: LO THRU -9, 0
replace v201 = . if v201 <= -9 | v201 == 0

* v202: 9 THRU HI
replace v202 = . if v202 >= 9

* v203 v204: LO THRU -9
foreach v of varlist v203 v204 {
    replace `v' = . if `v' <= -9
}

* v205 v206: 9 THRU HI, 0
foreach v of varlist v205 v206 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v207 v208 v209 v210 v211 v212 v213 v214 v215 v216: 9 THRU HI
foreach v of varlist v207 v208 v209 v210 v211 v212 v213 v214 v215 v216 {
    replace `v' = . if `v' >= 9
}

* v217: LO THRU -9, 0
replace v217 = . if v217 <= -9 | v217 == 0

* v218: 9 THRU HI
replace v218 = . if v218 >= 9

* v219 v220 v221 v222: 9 THRU HI, 0
foreach v of varlist v219 v220 v221 v222 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v223: LO THRU -999, 0
replace v223 = . if v223 <= -999 | v223 == 0

* v224: 9 THRU HI, 0
replace v224 = . if v224 >= 9 | v224 == 0

* v225: 9 THRU HI
replace v225 = . if v225 >= 9

* v226 v227 v228 v229: 9 THRU HI, 0
foreach v of varlist v226 v227 v228 v229 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v230: 8 THRU HI, 0
replace v230 = . if v230 >= 8 | v230 == 0

* v231 v232 v233 v234 v235 v236 v237: 9 THRU HI, 0
foreach v of varlist v231 v232 v233 v234 v235 v236 v237 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v238 v239 v240 v241: 8 THRU HI, 0
foreach v of varlist v238 v239 v240 v241 {
    replace `v' = . if `v' >= 8 | `v' == 0
}

* v242 v243: 9 THRU HI
foreach v of varlist v242 v243 {
    replace `v' = . if `v' >= 9
}

* v244: LO THRU -999, 0
replace v244 = . if v244 <= -999 | v244 == 0

* v245 v246 v247 v248: LO THRU -9
foreach v of varlist v245 v246 v247 v248 {
    replace `v' = . if `v' <= -9
}

* v249: LO THRU -99, 0
replace v249 = . if v249 <= -99 | v249 == 0

* v250: LO THRU -9
replace v250 = . if v250 <= -9

* v251: LO THRU -999, 0
replace v251 = . if v251 <= -999 | v251 == 0

* v252 v253 v254 v255 v256 v257 v258 v259 v260 v261: 9 THRU HI, 0
foreach v of varlist v252 v253 v254 v255 v256 v257 v258 v259 v260 v261 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v262: LO THRU -999, 0
replace v262 = . if v262 <= -999 | v262 == 0

* v263: 9 THRU HI, 0
replace v263 = . if v263 >= 9 | v263 == 0

* v264: LO THRU -999, 0
replace v264 = . if v264 <= -999 | v264 == 0

* v265: 9 THRU HI, 0
replace v265 = . if v265 >= 9 | v265 == 0

* v266: LO THRU -999, 0
replace v266 = . if v266 <= -999 | v266 == 0

* v267: 9 THRU HI, 0
replace v267 = . if v267 >= 9 | v267 == 0

* v268: LO THRU -999, 0
replace v268 = . if v268 <= -999 | v268 == 0

* v269: 9 THRU HI, 0
replace v269 = . if v269 >= 9 | v269 == 0

* v270: LO THRU -99, 0
replace v270 = . if v270 <= -99 | v270 == 0

* v271 v272 v273 v274: 9 THRU HI
foreach v of varlist v271 v272 v273 v274 {
    replace `v' = . if `v' >= 9
}

* v275 v276: LO THRU -9
foreach v of varlist v275 v276 {
    replace `v' = . if `v' <= -9
}

* v277 v278 v279: 9 THRU HI
foreach v of varlist v277 v278 v279 {
    replace `v' = . if `v' >= 9
}

* v280: 8 THRU HI, 0
replace v280 = . if v280 >= 8 | v280 == 0

* v281 v282 v283 v284 v285 v286 v287 v288 v289 v290 v291 v292 v293: LO THRU -9
foreach v of varlist v281 v282 v283 v284 v285 v286 v287 v288 v289 v290 v291 v292 v293 {
    replace `v' = . if `v' <= -9
}

* v294 v295 v296 v297 v298 v299: 9 THRU HI
foreach v of varlist v294 v295 v296 v297 v298 v299 {
    replace `v' = . if `v' >= 9
}

* v300: LO THRU -9
replace v300 = . if v300 <= -9

* v301 v302 v303 v304 v305 v306: 9 THRU HI
foreach v of varlist v301 v302 v303 v304 v305 v306 {
    replace `v' = . if `v' >= 9
}

* v307 v308: 8 THRU HI
foreach v of varlist v307 v308 {
    replace `v' = . if `v' >= 8
}

* v309 v310: 9 THRU HI
foreach v of varlist v309 v310 {
    replace `v' = . if `v' >= 9
}

* v311 v312: 9 THRU HI, 0
foreach v of varlist v311 v312 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v313: 9 THRU HI
replace v313 = . if v313 >= 9

* v314 v315: LO THRU -9
foreach v of varlist v314 v315 {
    replace `v' = . if `v' <= -9
}

* v316: 9 THRU HI
replace v316 = . if v316 >= 9

* v317: LO THRU -9
replace v317 = . if v317 <= -9

* v318: 9 THRU HI
replace v318 = . if v318 >= 9

* v319: 9 THRU HI, 0
replace v319 = . if v319 >= 9 | v319 == 0

* v320: 99 THRU HI
replace v320 = . if v320 >= 99

* v321: LO THRU -9, 0
replace v321 = . if v321 <= -9 | v321 == 0

* v322 v323: 9 THRU HI, 0
foreach v of varlist v322 v323 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v324 v325: 8 THRU HI, 0
foreach v of varlist v324 v325 {
    replace `v' = . if `v' >= 8 | `v' == 0
}

* v326 v327: 9 THRU HI, 0
foreach v of varlist v326 v327 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v328: LO THRU -9999, 0
replace v328 = . if v328 <= -9999 | v328 == 0

* v329: 9 THRU HI
replace v329 = . if v329 >= 9

* v330: LO THRU -9999, 0
replace v330 = . if v330 <= -9999 | v330 == 0

* v331 v332 v333: 9 THRU HI, 0
foreach v of varlist v331 v332 v333 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v334: LO THRU -9999, 0
replace v334 = . if v334 <= -9999 | v334 == 0

* v335: 9 THRU HI, 0
replace v335 = . if v335 >= 9 | v335 == 0

* v336: 9 THRU HI
replace v336 = . if v336 >= 9

* v337: LO THRU -9, 0
replace v337 = . if v337 <= -9 | v337 == 0

* v338 v339: 9 THRU HI, 0
foreach v of varlist v338 v339 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v340: LO THRU -99999, 0
replace v340 = . if v340 <= -99999 | v340 == 0

* v341: 9 THRU HI
replace v341 = . if v341 >= 9

* v342: LO THRU -99999, 0
replace v342 = . if v342 <= -99999 | v342 == 0

* v343 v344 v345: 9 THRU HI, 0
foreach v of varlist v343 v344 v345 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v346: LO THRU -9999, 0
replace v346 = . if v346 <= -9999 | v346 == 0

* v347: 9 THRU HI, 0
replace v347 = . if v347 >= 9 | v347 == 0

* v348 v349 v350: 9 THRU HI
foreach v of varlist v348 v349 v350 {
    replace `v' = . if `v' >= 9
}

* v351 v352: LO THRU -9
foreach v of varlist v351 v352 {
    replace `v' = . if `v' <= -9
}

* v353: 9 THRU HI
replace v353 = . if v353 >= 9

* v354: 9 THRU HI, 0
replace v354 = . if v354 >= 9 | v354 == 0

* v355 v356: 9 THRU HI
foreach v of varlist v355 v356 {
    replace `v' = . if `v' >= 9
}

* v357 v358: 9 THRU HI, 0
foreach v of varlist v357 v358 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v359: LO THRU -9
replace v359 = . if v359 <= -9

* v360: 9 THRU HI
replace v360 = . if v360 >= 9

* v361: LO THRU -9, 0
replace v361 = . if v361 <= -9 | v361 == 0

* v362: 9 THRU HI, 0
replace v362 = . if v362 >= 9 | v362 == 0

* v363 v364 v365: 9 THRU HI
foreach v of varlist v363 v364 v365 {
    replace `v' = . if `v' >= 9
}

* v366: LO THRU -9
replace v366 = . if v366 <= -9

* v367: 9 THRU HI, 0
replace v367 = . if v367 >= 9 | v367 == 0

* v368: LO THRU -99999, 0
replace v368 = . if v368 <= -99999 | v368 == 0

* v369 v370: 9 THRU HI, 0
foreach v of varlist v369 v370 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v371: LO THRU -99999, 0
replace v371 = . if v371 <= -99999 | v371 == 0

* v372: 9 THRU HI, 0
replace v372 = . if v372 >= 9 | v372 == 0

* v373: LO THRU -99999, 0
replace v373 = . if v373 <= -99999 | v373 == 0

* v374: 9 THRU HI, 0
replace v374 = . if v374 >= 9 | v374 == 0

* v375 v376: 9 THRU HI
foreach v of varlist v375 v376 {
    replace `v' = . if `v' >= 9
}

* v377: LO THRU -99999, 0
replace v377 = . if v377 <= -99999 | v377 == 0

* v378 v379: 9 THRU HI
foreach v of varlist v378 v379 {
    replace `v' = . if `v' >= 9
}

* v380: LO THRU -99999
replace v380 = . if v380 <= -99999

* v381 v382 v383 v384: 9 THRU HI
foreach v of varlist v381 v382 v383 v384 {
    replace `v' = . if `v' >= 9
}

* v385: LO THRU -9
replace v385 = . if v385 <= -9

* v386: 9 THRU HI, 0
replace v386 = . if v386 >= 9 | v386 == 0

* v387: LO THRU -9
replace v387 = . if v387 <= -9

* v388: LO THRU -9, 0
replace v388 = . if v388 <= -9 | v388 == 0

* v389 v390 v391 v392 v393: LO THRU -9
foreach v of varlist v389 v390 v391 v392 v393 {
    replace `v' = . if `v' <= -9
}

* v394: 9 THRU HI
replace v394 = . if v394 >= 9

* v395: 9 THRU HI, 0
replace v395 = . if v395 >= 9 | v395 == 0

* v396: LO THRU -9
replace v396 = . if v396 <= -9

* v397: 9 THRU HI
replace v397 = . if v397 >= 9

* v398: LO THRU -9
replace v398 = . if v398 <= -9

* v399: 9 THRU HI
replace v399 = . if v399 >= 9

* v400: 9 THRU HI, 0
replace v400 = . if v400 >= 9 | v400 == 0

* v401: LO THRU -9
replace v401 = . if v401 <= -9

* v402 v403 v404: 9 THRU HI
foreach v of varlist v402 v403 v404 {
    replace `v' = . if `v' >= 9
}

* v405 v406 v407: 9 THRU HI, 0
foreach v of varlist v405 v406 v407 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v408: 9 THRU HI
replace v408 = . if v408 >= 9

* v409: LO THRU -99999, 0
replace v409 = . if v409 <= -99999 | v409 == 0

* v410: 9 THRU HI, 0
replace v410 = . if v410 >= 9 | v410 == 0

* v411: LO THRU -99999, 0
replace v411 = . if v411 <= -99999 | v411 == 0

* v412: 9 THRU HI, 0
replace v412 = . if v412 >= 9 | v412 == 0

* v413: 9 THRU HI
replace v413 = . if v413 >= 9

* v414: LO THRU -99999, 0
replace v414 = . if v414 <= -99999 | v414 == 0

* v415: 9 THRU HI, 0
replace v415 = . if v415 >= 9 | v415 == 0

* v416: 8 THRU HI, 0
replace v416 = . if v416 >= 8 | v416 == 0

* v417 v418: 9 THRU HI, 0
foreach v of varlist v417 v418 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v419: 8 THRU HI, 0
replace v419 = . if v419 >= 8 | v419 == 0

* v420: 9 THRU HI, 0
replace v420 = . if v420 >= 9 | v420 == 0

* v421 v422 v423: 9 THRU HI
foreach v of varlist v421 v422 v423 {
    replace `v' = . if `v' >= 9
}

* v424 v425 v426: LO THRU -9
foreach v of varlist v424 v425 v426 {
    replace `v' = . if `v' <= -9
}

* v427 v428: 9 THRU HI, 0
foreach v of varlist v427 v428 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v429: LO THRU -99999, 0
replace v429 = . if v429 <= -99999 | v429 == 0

* v430: 9 THRU HI
replace v430 = . if v430 >= 9

* v431: LO THRU -99999, 0
replace v431 = . if v431 <= -99999 | v431 == 0

* v432: 9 THRU HI
replace v432 = . if v432 >= 9

* v433: LO THRU -99999, 0
replace v433 = . if v433 <= -99999 | v433 == 0

* v434: 9 THRU HI
replace v434 = . if v434 >= 9

* v435: LO THRU -99999, 0
replace v435 = . if v435 <= -99999 | v435 == 0

* v436: 9 THRU HI
replace v436 = . if v436 >= 9

* v437: LO THRU -99999, 0
replace v437 = . if v437 <= -99999 | v437 == 0

* v438: 9 THRU HI
replace v438 = . if v438 >= 9

* v439: LO THRU -99999, 0
replace v439 = . if v439 <= -99999 | v439 == 0

* v440: 9 THRU HI
replace v440 = . if v440 >= 9

* v441: LO THRU -99999, 0
replace v441 = . if v441 <= -99999 | v441 == 0

* v442: 9 THRU HI
replace v442 = . if v442 >= 9

* v443: LO THRU -99999, 0
replace v443 = . if v443 <= -99999 | v443 == 0

* v444: 9 THRU HI
replace v444 = . if v444 >= 9

* v445: LO THRU -9
replace v445 = . if v445 <= -9

* v446 v447 v448: 9 THRU HI
foreach v of varlist v446 v447 v448 {
    replace `v' = . if `v' >= 9
}

* v449 v450 v451 v452 v453 v454 v455 v456 v457 v458 v459 v460 v461 v462 v463 v464: 9 THRU HI, 0
foreach v of varlist v449 v450 v451 v452 v453 v454 v455 v456 v457 v458 v459 v460 v461 v462 v463 v464 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v465: 99 THRU HI, 0
replace v465 = . if v465 >= 99 | v465 == 0

* v466 v467 v468 v469 v470 v471 v472 v473 v474 v475 v476 v477: 9 THRU HI, 0
foreach v of varlist v466 v467 v468 v469 v470 v471 v472 v473 v474 v475 v476 v477 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v478: LO THRU -9999, 0
replace v478 = . if v478 <= -9999 | v478 == 0

* v479: 9 THRU HI, 0
replace v479 = . if v479 >= 9 | v479 == 0

* v480: LO THRU -99, 0
replace v480 = . if v480 <= -99 | v480 == 0

* v481 v482 v483: 9 THRU HI, 0
foreach v of varlist v481 v482 v483 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v484 v485 v486: 9 THRU HI
foreach v of varlist v484 v485 v486 {
    replace `v' = . if `v' >= 9
}

* v487: LO THRU -9
replace v487 = . if v487 <= -9

* v488: 9 THRU HI
replace v488 = . if v488 >= 9

* v489: LO THRU -9
replace v489 = . if v489 <= -9

* v490: 9 THRU HI
replace v490 = . if v490 >= 9

* v491: 9 THRU HI, 8
replace v491 = . if v491 >= 9 | v491 == 8

* v492: 9 THRU HI
replace v492 = . if v492 >= 9

* v493: 999 THRU HI
replace v493 = . if v493 >= 999

* v494: 9 THRU HI
replace v494 = . if v494 >= 9

* v495: LO THRU -999
replace v495 = . if v495 <= -999

* v496: 9 THRU HI, 0
replace v496 = . if v496 >= 9 | v496 == 0

* v497 v498 v499: 9 THRU HI
foreach v of varlist v497 v498 v499 {
    replace `v' = . if `v' >= 9
}

* v500: LO THRU -9, 0
replace v500 = . if v500 <= -9 | v500 == 0

* v501 v502 v503: 9 THRU HI
foreach v of varlist v501 v502 v503 {
    replace `v' = . if `v' >= 9
}

* v504: LO THRU -9, 0
replace v504 = . if v504 <= -9 | v504 == 0

* v505 v506 v507 v508 v509 v510 v511 v512: 9 THRU HI
foreach v of varlist v505 v506 v507 v508 v509 v510 v511 v512 {
    replace `v' = . if `v' >= 9
}

* v513 v514 v515 v516: LO THRU -9
foreach v of varlist v513 v514 v515 v516 {
    replace `v' = . if `v' <= -9
}

* v517 v518 v519 v520: 9 THRU HI
foreach v of varlist v517 v518 v519 v520 {
    replace `v' = . if `v' >= 9
}

* v521: 9 THRU HI, 0
replace v521 = . if v521 >= 9 | v521 == 0

* v522 v523: 8 THRU HI, 0
foreach v of varlist v522 v523 {
    replace `v' = . if `v' >= 8 | `v' == 0
}

* v524 v525 v526: 9 THRU HI, 0
foreach v of varlist v524 v525 v526 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v527: 9 THRU HI
replace v527 = . if v527 >= 9

* v528 v529 v530 v531: LO THRU -9
foreach v of varlist v528 v529 v530 v531 {
    replace `v' = . if `v' <= -9
}

* v532: 9 THRU HI
replace v532 = . if v532 >= 9

* v533 v534 v535 v536: 9 THRU HI, 0
foreach v of varlist v533 v534 v535 v536 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v537 v538 v539 v540: 9 THRU HI
foreach v of varlist v537 v538 v539 v540 {
    replace `v' = . if `v' >= 9
}

* v541 v542 v543 v544 v545 v546 v547: 9 THRU HI, 0
foreach v of varlist v541 v542 v543 v544 v545 v546 v547 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v548: 9 THRU HI
replace v548 = . if v548 >= 9

* v549 v550: LO THRU -9
foreach v of varlist v549 v550 {
    replace `v' = . if `v' <= -9
}

* v551 v552: 9 THRU HI, 0
foreach v of varlist v551 v552 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v553: LO THRU -99999, 0
replace v553 = . if v553 <= -99999 | v553 == 0

* v554 v555 v556 v557 v558 v559 v560 v561 v562 v563: LO THRU -9
foreach v of varlist v554 v555 v556 v557 v558 v559 v560 v561 v562 v563 {
    replace `v' = . if `v' <= -9
}

* v564: LO THRU -98
replace v564 = . if v564 <= -98

* v565: LO THRU -9
replace v565 = . if v565 <= -9

* v566: LO THRU -98
replace v566 = . if v566 <= -98

* v567: 99 THRU HI
replace v567 = . if v567 >= 99

* v568 v569 v570: 9 THRU HI
foreach v of varlist v568 v569 v570 {
    replace `v' = . if `v' >= 9
}

* v571: LO THRU -9
replace v571 = . if v571 <= -9

* v572: 9 THRU HI
replace v572 = . if v572 >= 9

* v573: LO THRU -9
replace v573 = . if v573 <= -9

* v574: 9 THRU HI
replace v574 = . if v574 >= 9

* v575 v576: LO THRU -9
foreach v of varlist v575 v576 {
    replace `v' = . if `v' <= -9
}

* v577: 9 THRU HI
replace v577 = . if v577 >= 9

* v578 v579 v580 v581 v582 v583 v584 v585 v586: LO THRU -9
foreach v of varlist v578 v579 v580 v581 v582 v583 v584 v585 v586 {
    replace `v' = . if `v' <= -9
}

* v587: LO THRU -9, 0
replace v587 = . if v587 <= -9 | v587 == 0

* v588 v589 v590 v591 v592 v593: 9 THRU HI
foreach v of varlist v588 v589 v590 v591 v592 v593 {
    replace `v' = . if `v' >= 9
}

* v594 v595 v596 v597 v598 v599 v600 v601 v602 v603 v604: LO THRU -9
foreach v of varlist v594 v595 v596 v597 v598 v599 v600 v601 v602 v603 v604 {
    replace `v' = . if `v' <= -9
}

* v605 v606 v607 v608 v609: 9 THRU HI
foreach v of varlist v605 v606 v607 v608 v609 {
    replace `v' = . if `v' >= 9
}

* v610 v611: 9 THRU HI, 0
foreach v of varlist v610 v611 {
    replace `v' = . if `v' >= 9 | `v' == 0
}

* v612: LO THRU -9, 0
replace v612 = . if v612 <= -9 | v612 == 0

* v613: 99 THRU HI
replace v613 = . if v613 >= 99

* v614: LO THRU -9, 0
replace v614 = . if v614 <= -9 | v614 == 0

* v615: 9 THRU HI
replace v615 = . if v615 >= 9

* v616: LO THRU -9
replace v616 = . if v616 <= -9

* v617: LO THRU -999
replace v617 = . if v617 <= -999

* v618 v619 v620 v621 v622 v623 v624: LO THRU -9
foreach v of varlist v618 v619 v620 v621 v622 v623 v624 {
    replace `v' = . if `v' <= -9
}

* v625 v626: 9 THRU HI
foreach v of varlist v625 v626 {
    replace `v' = . if `v' >= 9
}

* v627 v628 v629: LO THRU -9
foreach v of varlist v627 v628 v629 {
    replace `v' = . if `v' <= -9
}

save "SCF_1962.dta", replace
