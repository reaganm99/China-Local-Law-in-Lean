import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文
第二十条　违反本条例第十六条规定的，按照下列规定予以处罚：
（一）违反第一项规定的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）违反第二项规定的，由生态环境主管部门责令停止违法行为，造成水污染的，处二万元以上十万元以下的罚款；
（三）违反第三项规定的，由县级以上交通运输部门、农业农村部门按照职责分工责令停止违法行为，造成水污染的，处二万元以上十万元以下的罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def fine_ff80818188d322d5018996c5ec08310a := inBand 10000000 50000000
theorem rule_ff80818188d322d5018996c5ec08310a (fen : Nat) :
    fine_ff80818188d322d5018996c5ec08310a fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (fine_ff80818188d322d5018996c5ec08310a 9999999, fine_ff80818188d322d5018996c5ec08310a 10000000, fine_ff80818188d322d5018996c5ec08310a 50000000, fine_ff80818188d322d5018996c5ec08310a 50000001) =
    (false, true, true, false) := by decide

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文
第五十二条　有下列行为之一的，由海河水利委员会及其所属管理机构或者县级以上人民政府水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物或者恢复原状；逾期不拆除或者不恢复原状的，强制拆除或者代为恢复原状，所需费用由违法者承担，处一万元以上十万元以下罚款：
（一）在河道管理范围内建设妨碍行洪的建筑物、构筑物或者从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的；
（二）违法利用、占用卫河流域河道水域和岸线的；
（三）建设跨河、穿河、穿堤、临河的工程设施，降低行洪和调蓄能力或者缩小水域面积的。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54a6401a08e036e984977 := inBand 1000000 10000000
theorem rule_ff8081819ff54a6401a08e036e984977 (fen : Nat) :
    fine_ff8081819ff54a6401a08e036e984977 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e036e984977 999999, fine_ff8081819ff54a6401a08e036e984977 1000000, fine_ff8081819ff54a6401a08e036e984977 10000000, fine_ff8081819ff54a6401a08e036e984977 10000001) =
    (false, true, true, false) := by decide

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文
第五十一条　违反本条例第二十四条规定，未在专门场地作业的，责令立即改正；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def fine_ff8081819ff541ea01a08e04ed106d1e := inBand 20000 200000
theorem rule_ff8081819ff541ea01a08e04ed106d1e (fen : Nat) :
    fine_ff8081819ff541ea01a08e04ed106d1e fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e04ed106d1e 19999, fine_ff8081819ff541ea01a08e04ed106d1e 20000, fine_ff8081819ff541ea01a08e04ed106d1e 200000, fine_ff8081819ff541ea01a08e04ed106d1e 200001) =
    (false, true, true, false) := by decide

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文
第二十三条　城管执法人员在证据可能灭失或者以后难以取得的情况下，经部门负责人批准，可以将证据先行登记保存。
对证据先行登记保存时,
城管执法人员应当会同当事人或者无利害关系的见证人对证据的名称、数量、特征等进行登记，并开具证据清单。
证据清单由城管执法人员和当事人或者无利害关系的见证人签名，各执一份。当事人拒绝签名或者接收的，城管执法人员和见证人应当在证据清单上注明。
对先行登记保存的证据，应当在七日内作出处理决定。
期限余量 · 「七日内」
-/
def left_4028abcc61277793016128270cd669bb := remaining .day 7
theorem rule_4028abcc61277793016128270cd669bb (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016128270cd669bb .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc61277793016128270cd669bb .day 6, left_4028abcc61277793016128270cd669bb .day 7, left_4028abcc61277793016128270cd669bb .day 8, left_4028abcc61277793016128270cd669bb .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文
第三十八条　违反本条例第三十条规定的，由园林绿化行政主管部门责令停止侵害、限期改正，并按照下列规定予以处罚；造成损失的，依法承担赔偿责任：
（一）违反第一、二、三、四项规定的，处以一百元以上一千元以下罚款；
（二）违反第五、六、七项规定的，处以二百元以上二千元以下罚款；
（三）违反第八项规定的，处以每处一千元以上五千元以下罚款；
（四）违反第九项规定的，处以二千元以上一万元以下罚款；
（五）违反第十项规定的，处以重置价一倍以上三倍以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_2c90e5bb690500d6016913d21de30ee5 := inBand 100000 500000
theorem rule_2c90e5bb690500d6016913d21de30ee5 (fen : Nat) :
    fine_2c90e5bb690500d6016913d21de30ee5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_2c90e5bb690500d6016913d21de30ee5 99999, fine_2c90e5bb690500d6016913d21de30ee5 100000, fine_2c90e5bb690500d6016913d21de30ee5 500000, fine_2c90e5bb690500d6016913d21de30ee5 500001) =
    (false, true, true, false) := by decide

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文
第二十八条　城镇居民二次供水设施运行管理单位违反本条例，有下列行为之一的，由城市综合执法部门责令限期改正，可以并处五千元以上二万元以下的罚款：
（一）未按照规定检修供水设施或者供水设施发生故障未及时抢修的； 
（二）供水水压不符合规定标准的；
（三）擅自停止供水或者未履行停水通知义务造成后果的。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def fine_2c90e5b9688824190168ad596a5b0b10 := inBand 500000 2000000
theorem rule_2c90e5b9688824190168ad596a5b0b10 (fen : Nat) :
    fine_2c90e5b9688824190168ad596a5b0b10 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_2c90e5b9688824190168ad596a5b0b10 499999, fine_2c90e5b9688824190168ad596a5b0b10 500000, fine_2c90e5b9688824190168ad596a5b0b10 2000000, fine_2c90e5b9688824190168ad596a5b0b10 2000001) =
    (false, true, true, false) := by decide

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文
第四十七条　违反本条例第十七条第二款规定的，由生态环境主管部门责令限期改正；拒不改正的，处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081819ff54ab801a08e0096076118 := inBand 1000000 10000000
theorem rule_ff8081819ff54ab801a08e0096076118 (fen : Nat) :
    fine_ff8081819ff54ab801a08e0096076118 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a08e0096076118 999999, fine_ff8081819ff54ab801a08e0096076118 1000000, fine_ff8081819ff54ab801a08e0096076118 10000000, fine_ff8081819ff54ab801a08e0096076118 10000001) =
    (false, true, true, false) := by decide

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文
第二十九条　违反本条例第二十条、第二十一条规定的，由消防救援机构责令停产停业，并处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff80818190734f1d0190b3e647342087 := inBand 500000 5000000
theorem rule_ff80818190734f1d0190b3e647342087 (fen : Nat) :
    fine_ff80818190734f1d0190b3e647342087 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff80818190734f1d0190b3e647342087 499999, fine_ff80818190734f1d0190b3e647342087 500000, fine_ff80818190734f1d0190b3e647342087 5000000, fine_ff80818190734f1d0190b3e647342087 5000001) =
    (false, true, true, false) := by decide

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文
第五十七条　申请人以不正当手段取得行政许可、行政给付、行政奖励、行政补偿的，或者在告知承诺时承诺不实的，纳入申请人失信信用记录；依法属于严重失信行为的，依据有关规定将申请人列入失信联合惩戒对象名单。
申请人违背信用承诺取得行政许可的，由行政许可机关处一百万元以上二百万元以下罚款。
罚款区间 · 「一百万元以上二百万元以下罚款」
-/
def fine_ff8081817d4c44ae017d508f53830c27 := inBand 100000000 200000000
theorem rule_ff8081817d4c44ae017d508f53830c27 (fen : Nat) :
    fine_ff8081817d4c44ae017d508f53830c27 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000 :=
  offset_iff 100000000 200000000 fen (by decide)
example : (fine_ff8081817d4c44ae017d508f53830c27 99999999, fine_ff8081817d4c44ae017d508f53830c27 100000000, fine_ff8081817d4c44ae017d508f53830c27 200000000, fine_ff8081817d4c44ae017d508f53830c27 200000001) =
    (false, true, true, false) := by decide

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文
第二十六条　违反本条例第十一条第二项规定，在禁烟场所吸烟的，由卫生健康部门处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff8081819ff54a6401a08e06fb9e4a17 := inBand 5000 20000
theorem rule_ff8081819ff54a6401a08e06fb9e4a17 (fen : Nat) :
    fine_ff8081819ff54a6401a08e06fb9e4a17 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff8081819ff54a6401a08e06fb9e4a17 4999, fine_ff8081819ff54a6401a08e06fb9e4a17 5000, fine_ff8081819ff54a6401a08e06fb9e4a17 20000, fine_ff8081819ff54a6401a08e06fb9e4a17 20001) =
    (false, true, true, false) := by decide

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文
第二十四条　违反本条例第十五条规定，对红旗渠的历史风貌造成破坏，尚不构成犯罪的，由县级以上人民政府文物主管部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a08e062cc36d39 := inBand 5000000 50000000
theorem rule_ff8081819ff541ea01a08e062cc36d39 (fen : Nat) :
    fine_ff8081819ff541ea01a08e062cc36d39 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819ff541ea01a08e062cc36d39 4999999, fine_ff8081819ff541ea01a08e062cc36d39 5000000, fine_ff8081819ff541ea01a08e062cc36d39 50000000, fine_ff8081819ff541ea01a08e062cc36d39 50000001) =
    (false, true, true, false) := by decide

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文
第二十九条　违反本条例第二十条第二项规定的，由住房城乡建设部门责令限期改正；逾期不改正的，由城市管理执法部门对单位处一万元以上十万元以下罚款，对个人处二百元以上一千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def fine_ff8081818a22132f018a91eb3dce31a6 := inBand 1000000 10000000
theorem rule_ff8081818a22132f018a91eb3dce31a6 (fen : Nat) :
    fine_ff8081818a22132f018a91eb3dce31a6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (fine_ff8081818a22132f018a91eb3dce31a6 999999, fine_ff8081818a22132f018a91eb3dce31a6 1000000, fine_ff8081818a22132f018a91eb3dce31a6 10000000, fine_ff8081818a22132f018a91eb3dce31a6 10000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
