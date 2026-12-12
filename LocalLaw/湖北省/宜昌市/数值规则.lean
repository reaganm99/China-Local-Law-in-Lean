import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文
第四十二条　常务委员会通过的地方性法规，应当自通过之日起十五日内，由常务委员会报请省人民代表大会常务委员会批准；经批准后，由常务委员会发布公告予以公布。
期限余量 · 「自通过之日起十五日内」
-/
def left_4028abcc61277793016127fd30433e38 := remaining .day 15
theorem rule_4028abcc61277793016127fd30433e38 (used : Nat) :
    (∃ r : Int, left_4028abcc61277793016127fd30433e38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (left_4028abcc61277793016127fd30433e38 .day 14, left_4028abcc61277793016127fd30433e38 .day 15, left_4028abcc61277793016127fd30433e38 .day 16, left_4028abcc61277793016127fd30433e38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文
第十三条　业主大会会议筹备组应当自成立之日起六十日内组织召开首次业主大会会议。六十日内无法召开首次业主大会会议或者未能选举产生业主委员会的，经街道办事处、乡镇人民政府批准，可以适当延长。
期限余量 · 「自成立之日起六十日内」
-/
def left_ff8081817e00906b017e08e9669c1d10 := remaining .day 60
theorem rule_ff8081817e00906b017e08e9669c1d10 (used : Nat) :
    (∃ r : Int, left_ff8081817e00906b017e08e9669c1d10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (left_ff8081817e00906b017e08e9669c1d10 .day 59, left_ff8081817e00906b017e08e9669c1d10 .day 60, left_ff8081817e00906b017e08e9669c1d10 .day 61, left_ff8081817e00906b017e08e9669c1d10 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市城区建筑物外立面管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e53ff71b5
原文
第十六条　有下列行为之一的，由城市管理主管部门或者依法确定的其他行政管理部门按照下列规定予以处理：
（一）违反本条例第九条第一款规定的，责令限期改正，并可以处五千元以上二万元以下罚款，逾期不改正的，依法强制拆除；
（二）违反本条例第十一条、第十四条第一项规定的，责令限期改正，逾期不改正的，处五十元以上五百元以下罚款；
（三）违反本条例第十三条第二款规定的，责令限期履行，并可以处一千元以上一万元以下罚款；
（四）违反本条例第十四条第二项、第三项、第四项规定的，责令限期改正，逾期不改正的，处五百元以上五千元以下罚款；
（五）违反本条例第十四条第五项规定的，责令限期清除，并可以处一百元以上二百元以下罚款；
（六）违反本条例第十四条第六项规定的，责令停止建设或者限期拆除，并可以处已建建筑物、构筑物工程造价百分之十以下的罚款；作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，市、区人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def fine_4028abcc612777930161282e53ff71b5 := inBand 100000 1000000
theorem rule_4028abcc612777930161282e53ff71b5 (fen : Nat) :
    fine_4028abcc612777930161282e53ff71b5 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_4028abcc612777930161282e53ff71b5 99999, fine_4028abcc612777930161282e53ff71b5 100000, fine_4028abcc612777930161282e53ff71b5 1000000, fine_4028abcc612777930161282e53ff71b5 1000001) =
    (false, true, true, false) := by decide

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文
第十六条　违反本条例第十三条第一款、第十四条第二款、第十五条第一项规定，损坏城区重点绿地范围内树木的，责令停止侵害，并可以处二百元以上五百元以下罚款；造成树木死亡的，应当补种毁坏株数一倍以上三倍以下同品质的树木，并可以处毁坏树木价值三倍以上五倍以下罚款；造成其他损失的，应当承担赔偿责任，并可以处损失额三倍以上五倍以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_4028abcc6127779301612814f1835596 := inBand 20000 50000
theorem rule_4028abcc6127779301612814f1835596 (fen : Nat) :
    fine_4028abcc6127779301612814f1835596 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_4028abcc6127779301612814f1835596 19999, fine_4028abcc6127779301612814f1835596 20000, fine_4028abcc6127779301612814f1835596 50000, fine_4028abcc6127779301612814f1835596 50001) =
    (false, true, true, false) := by decide

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文
第二十五条　违反本条例第十三条第二款规定，加工矿石、砂石等容易产生扬尘污染的物料，未密闭进行的，由生态环境主管部门责令改正，处一万元以上五万元以下罚款；情节严重的，处五万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def fine_ff8081819ff54a6401a032ca9af52a54 := inBand 1000000 5000000
theorem rule_ff8081819ff54a6401a032ca9af52a54 (fen : Nat) :
    fine_ff8081819ff54a6401a032ca9af52a54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (fine_ff8081819ff54a6401a032ca9af52a54 999999, fine_ff8081819ff54a6401a032ca9af52a54 1000000, fine_ff8081819ff54a6401a032ca9af52a54 5000000, fine_ff8081819ff54a6401a032ca9af52a54 5000001) =
    (false, true, true, false) := by decide

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文
第四十五条　违反本条例第二十一条第三项规定，遛犬不牵绳的，由公安机关责令改正，拒不改正的，在物业区域处五百元以上一千元以下罚款，在其他公共区域处五十元以上二百元以下罚款；犬便不清理的，由城市管理主管部门责令予以清理或者清除，可以并处警告或者五十元以上二百元以下罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def fine_ff8081819ff54a6401a032ca603c2a4b := inBand 50000 100000
theorem rule_ff8081819ff54a6401a032ca603c2a4b (fen : Nat) :
    fine_ff8081819ff54a6401a032ca603c2a4b fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (fine_ff8081819ff54a6401a032ca603c2a4b 49999, fine_ff8081819ff54a6401a032ca603c2a4b 50000, fine_ff8081819ff54a6401a032ca603c2a4b 100000, fine_ff8081819ff54a6401a032ca603c2a4b 100001) =
    (false, true, true, false) := by decide

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文
第五十一条　违反本条例第二十八条第二款规定，排放不符合国家和省规定标准的水产养殖尾水的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def fine_ff8081819ff54a6401a032c950582a3f := inBand 10000000 100000000
theorem rule_ff8081819ff54a6401a032c950582a3f (fen : Nat) :
    fine_ff8081819ff54a6401a032c950582a3f fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (fine_ff8081819ff54a6401a032c950582a3f 9999999, fine_ff8081819ff54a6401a032c950582a3f 10000000, fine_ff8081819ff54a6401a032c950582a3f 100000000, fine_ff8081819ff54a6401a032c950582a3f 100000001) =
    (false, true, true, false) := by decide

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文
第三十二条　违反本条例第二十二条第二款规定，损坏或者擅自移动海绵城市设施警示标识标牌的，由城市管理部门或者其他有关部门按照职责分工责令限期改正，恢复原状；逾期未改正的，处二百元以上五百元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def fine_ff8081818f19d70e018f93e217e10e76 := inBand 20000 50000
theorem rule_ff8081818f19d70e018f93e217e10e76 (fen : Nat) :
    fine_ff8081818f19d70e018f93e217e10e76 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081818f19d70e018f93e217e10e76 19999, fine_ff8081818f19d70e018f93e217e10e76 20000, fine_ff8081818f19d70e018f93e217e10e76 50000, fine_ff8081818f19d70e018f93e217e10e76 50001) =
    (false, true, true, false) := by decide

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文
第十条　电动自行车所有人应当自购买之日起三十日内，凭本人身份证明、购车发票或者其他合法来源证明、车辆合格证明，向居住地所在辖区公安机关交通管理部门申请办理登记上牌手续。本条例施行前已经购买电动自行车的，应当在本条例施行之日起三个月内提出登记申请。
公安机关交通管理部门办理电动自行车登记、上牌，不收取费用。
公安机关交通管理部门可以在派出所、销售商等处设立电动自行车临时登记点。
期限余量 · 「自行车所有人应当自购买之日起三十日内」
-/
def left_2c90e5bb67fb0818016812f239660173 := remaining .day 30
theorem rule_2c90e5bb67fb0818016812f239660173 (used : Nat) :
    (∃ r : Int, left_2c90e5bb67fb0818016812f239660173 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_2c90e5bb67fb0818016812f239660173 .day 29, left_2c90e5bb67fb0818016812f239660173 .day 30, left_2c90e5bb67fb0818016812f239660173 .day 31, left_2c90e5bb67fb0818016812f239660173 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文
第二十五条　违反本条例第十七条第二款规定，冒用非物质文化遗产代表性项目的保护单位或者代表性传承人的名义开展活动的，由县级以上人民政府文化主管部门责令限期改正；有违法所得的，没收违法所得，对单位并处一万元以上三万元以下罚款，对个人并处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_2c90e5bb690500d6016909c0687c00c8 := inBand 1000000 3000000
theorem rule_2c90e5bb690500d6016909c0687c00c8 (fen : Nat) :
    fine_2c90e5bb690500d6016909c0687c00c8 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_2c90e5bb690500d6016909c0687c00c8 999999, fine_2c90e5bb690500d6016909c0687c00c8 1000000, fine_2c90e5bb690500d6016909c0687c00c8 3000000, fine_2c90e5bb690500d6016909c0687c00c8 3000001) =
    (false, true, true, false) := by decide

/- 《宜昌市黄柏河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a032c903c81527
原文
第三十五条　违反本条例第二十六条第三款规定，规模以下集中养殖活动造成水环境污染的，责令限期改正，处二千元以上二万元以下罚款。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff8081819ff541ea01a032c903c81527 := inBand 200000 2000000
theorem rule_ff8081819ff541ea01a032c903c81527 (fen : Nat) :
    fine_ff8081819ff541ea01a032c903c81527 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff8081819ff541ea01a032c903c81527 199999, fine_ff8081819ff541ea01a032c903c81527 200000, fine_ff8081819ff541ea01a032c903c81527 2000000, fine_ff8081819ff541ea01a032c903c81527 2000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
