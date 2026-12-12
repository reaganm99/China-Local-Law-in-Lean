import LocalLaw.Numeric
import LocalLaw.Calendar

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第十九条　严格管理区内未登记的犬只，自取得狂犬病免疫证明之日起十五日内，养犬人应当携犬只到住所地公安机关申请办理养犬登记。
日数余量 · 「自取得狂犬病免疫证明之日起十五日内」
-/
def check_30107d6f4044_19 := remaining .day 15
theorem rule_30107d6f4044_19 (used : Nat) :
    (∃ r : Int, check_30107d6f4044_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_30107d6f4044_19 .day 14, check_30107d6f4044_19 .day 15, check_30107d6f4044_19 .day 16, check_30107d6f4044_19 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第二十二条　公安机关收到个人养犬登记申请，应当在两个工作日内作出是否准予登记的决定。需要进一步核实或者有其他特殊情况的，经登记机关负责人同意，可以延长至五个工作日内，并向养犬人说明理由。
公安机关收到单位养犬申请，应当对养犬的必要性及拟养犬只的品种及数量认真审查，在五个工作日内作出是否准予登记的决定。
公安机关准予登记的，应当向申请人发放养犬登记证;对不予登记的，应当书面说明理由，并告知申请人十日内将犬只送至犬只留检所。
工作日数余量 · 「两个工作日内」
-/
def check_30107d6f4044_22 := remaining .workday 2
theorem rule_30107d6f4044_22 (used : Nat) :
    (∃ r : Int, check_30107d6f4044_22 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_30107d6f4044_22 .workday 1, check_30107d6f4044_22 .workday 2, check_30107d6f4044_22 .workday 3, check_30107d6f4044_22 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第二十七条　有下列情形之一的，养犬人应当持养犬登记证到原养犬登记机关办理注销手续:
（一）饲养的犬只死亡或者失踪的，应当自犬只死亡或者失踪之日起十五日内办理；
（二）放弃饲养犬只的，应当自送交他人饲养或者送交犬只留检所之日起十五日内办理；
（三）犬只免疫有效期满，养犬人未将犬只送至犬只免疫点接受狂犬病免疫接种的。
日数余量 · 「自犬只死亡或者失踪之日起十五日内」
-/
def check_30107d6f4044_27 := remaining .day 15
theorem rule_30107d6f4044_27 (used : Nat) :
    (∃ r : Int, check_30107d6f4044_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_30107d6f4044_27 .day 14, check_30107d6f4044_27 .day 15, check_30107d6f4044_27 .day 16, check_30107d6f4044_27 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第二十八条　犬只免疫证明、养犬登记证遗失或者损毁的，养犬人应当在十五日内到原发证机关补办。
日数余量 · 「十五日内」
-/
def check_30107d6f4044_28 := remaining .day 15
theorem rule_30107d6f4044_28 (used : Nat) :
    (∃ r : Int, check_30107d6f4044_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_30107d6f4044_28 .day 14, check_30107d6f4044_28 .day 15, check_30107d6f4044_28 .day 16, check_30107d6f4044_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第四十一条　从事犬只养殖、销售、诊疗、培训等活动，经营者应当自经营之日起十五日内向所在地的县（市、区）公安机关备案。
举办犬只展览、表演等活动，组织者应当在活动开始七日前向活动举办地的县（市、区）公安机关备案。
日数余量 · 「自经营之日起十五日内」
-/
def check_30107d6f4044_41 := remaining .day 15
theorem rule_30107d6f4044_41 (used : Nat) :
    (∃ r : Int, check_30107d6f4044_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_30107d6f4044_41 .day 14, check_30107d6f4044_41 .day 15, check_30107d6f4044_41 .day 16, check_30107d6f4044_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第四十七条　有下列行为之一的，由公安机关予以处罚:
（一）违反本条例第十一条第一款、第二款规定的，责令限期自行处置;逾期不处置的，处以每只二千元以上五千元以下罚款，并处没收犬只。
（二）违反本条例第十九条规定的，责令限期办理养犬登记；逾期仍不登记的，对单位处以五百元以上二千元以下罚款，并处没收犬只；对个人处以二百元以上一千元以下罚款，并处没收犬只。
（三）违反本条例第二十四条、第二十六条规定的，责令限期改正;逾期不改正的，处以二百元以上一千元以下罚款。
（四）违反本条例第二十九条第一项、第二项规定，给予警告;警告后仍不改正的，处以二百元以上五百元以下罚款。
（五）违反本条例第二十九条第三项规定，放任、驱使犬只恐吓他人的，处以二百元以上五百元以下罚款；驱使犬只伤害他人的，依照相关法律法规的规定处理。
（六）违反本条例第二十九条第四项规定的，没收犬只，并处五百元以上二千元以下罚款、注销养犬登记证。
（七）违反本条例第三十一条第一款第一项至六项和第八项规定的，责令改正;拒不改正的，处以五十元以上二百元以下罚款。
（八）违反本条例第四十条第三款、第四十一条规定的，责令限期改正;逾期不改正的，处以一千元以上五千元以下罚款。
罚款区间 · 「二千元以上五千元以下罚款」
-/
def check_30107d6f4044_47 := inBand 200000 500000
theorem rule_30107d6f4044_47 (fen : Nat) :
    check_30107d6f4044_47 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_30107d6f4044_47 199999, check_30107d6f4044_47 200000, check_30107d6f4044_47 500000, check_30107d6f4044_47 500001) =
    (false, true, true, false) := by decide

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第四十八条　有下列行为之一的，由城市管理综合执法部门予以处罚:
（一）违反本条例第二十九条第五项至八项和第三十七条第二款规定的，给予警告;警告后仍不改正的，处以五百元以上二千元以下罚款。
（二）违反本条例第三十条规定的，责令改正;拒不改正的，处以二百元以下罚款。
（三）违反本条例第三十一条第一款第七项规定的，责令改正;拒不改正的，处以二百元以下罚款。
（四）违反本条例第四十三条第二款规定的，处以五百元以上一千元以下罚款，并处没收占道售犬设施和犬只。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_30107d6f4044_48 := inBand 50000 200000
theorem rule_30107d6f4044_48 (fen : Nat) :
    check_30107d6f4044_48 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_30107d6f4044_48 49999, check_30107d6f4044_48 50000, check_30107d6f4044_48 200000, check_30107d6f4044_48 200001) =
    (false, true, true, false) := by decide

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文
第五十条　本条例自2023年2月1日起施行。
施行日 · 「本条例自2023年2月1日起施行。」
-/
def check_30107d6f4044_50 := reached 20230201
theorem rule_30107d6f4044_50 (d : Nat) (h : check_30107d6f4044_50 d) (later : Nat) (le : d ≤ later) :
    check_30107d6f4044_50 later := reached_later h le
example : ¬ check_30107d6f4044_50 20230131 ∧ check_30107d6f4044_50 20230201 := by
  unfold check_30107d6f4044_50 reached
  decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第二十六条　禁止下列损害古树名木的行为：
（一）擅自移植、砍伐、转让、买卖；
（二）刻划、钉钉、攀爬、折枝、挖根、剥树皮、人为腐蚀、采脂、过度修枝、摘采果实种子，在古树名木上缠绕、张贴、悬挂物品，或者以树干为支撑物；
（三）在古树名木保护范围内非通透性硬化地面、敷设管线、架设电线、挖坑取土、非保护性填土、烧火、排烟、采石取砂；
（四）向古树名木保护范围内倾倒污水垃圾、堆放或者倾倒建筑材料和易燃易爆、有毒有害等物质；
（五）其他影响古树名木正常生长的行为。
禁止行为 · 「禁止下列损害古树名木的行为：」
-/
def check_a498fa4a2b5b_26 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a498fa4a2b5b_26 (x1 x2 x3 x4 x5 : Bool) :
    check_a498fa4a2b5b_26 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a498fa4a2b5b_26, and_assoc]
example : (check_a498fa4a2b5b_26 false false false false false, check_a498fa4a2b5b_26 false false false false true, check_a498fa4a2b5b_26 true false false false false) =
    (false, true, true) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第三十三条　违反本条例第二十一条规定，因养护不善影响古树名木正常生长的，由县（市、区）古树名木行政主管部门责令采取补救措施，拒不履行的，每株处二百元以上二千元以下罚款。
因养护不善致使古树名木受损或衰弱，日常养护责任人未报告，并未采取补救措施导致古树名木死亡的，每株处二千元以上三万元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_a498fa4a2b5b_33 := inBand 20000 200000
theorem rule_a498fa4a2b5b_33 (fen : Nat) :
    check_a498fa4a2b5b_33 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_a498fa4a2b5b_33 19999, check_a498fa4a2b5b_33 20000, check_a498fa4a2b5b_33 200000, check_a498fa4a2b5b_33 200001) =
    (false, true, true, false) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第三十四条　违反本条例第二十三条第三款规定，擅自移动或者损毁古树名木保护标牌以及其他保护设施的，由县（市、区）古树名木行政主管部门责令停止违法行为，限期恢复原状；情节严重的，按每个标牌或者保护设施并处五百元以上五千元以下罚款；造成损失的，依法赔偿。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_a498fa4a2b5b_34 := inBand 50000 500000
theorem rule_a498fa4a2b5b_34 (fen : Nat) :
    check_a498fa4a2b5b_34 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_a498fa4a2b5b_34 49999, check_a498fa4a2b5b_34 50000, check_a498fa4a2b5b_34 500000, check_a498fa4a2b5b_34 500001) =
    (false, true, true, false) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第三十五条　违反本条例第二十五条规定，未制定保护方案或者未采取避让措施进行建设施工的，由县（市、区）古树名木行政主管部门责令限期改正；限期不改正且开始施工的，每株处五千元以上三万元以下罚款；造成古树名木损伤的，赔偿损失，依照本条例第三十八条第二款的规定处罚；造成古树名木死亡的，依照本条例第三十七条的规定处罚。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_a498fa4a2b5b_35 := inBand 500000 3000000
theorem rule_a498fa4a2b5b_35 (fen : Nat) :
    check_a498fa4a2b5b_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_a498fa4a2b5b_35 499999, check_a498fa4a2b5b_35 500000, check_a498fa4a2b5b_35 3000000, check_a498fa4a2b5b_35 3000001) =
    (false, true, true, false) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第三十六条　违反本条例第二十六条第一项规定，擅自移植古树名木的，由县（市、区）古树名木行政主管部门责令停止违法行为，没收违法所得，赔偿损失，并按下列规定处以罚款：
（一）擅自移植一级古树或者名木的，每株处十五万元以上二十万元以下罚款；
（二）擅自移植二级古树的，每株处十万元以上十五万元以下罚款；
（三）擅自移植三级古树的，每株处五万元以上十万元以下罚款。
擅自移植古树名木，造成古树名木死亡的，依照本条例第三十七条的规定处罚。
罚款区间 · 「十五万元以上二十万元以下罚款」
-/
def check_a498fa4a2b5b_36 := inBand 15000000 20000000
theorem rule_a498fa4a2b5b_36 (fen : Nat) :
    check_a498fa4a2b5b_36 fen = true ↔ 15000000 ≤ fen ∧ fen - 15000000 ≤ 5000000 :=
  offset_iff 15000000 20000000 fen (by decide)
example : (check_a498fa4a2b5b_36 14999999, check_a498fa4a2b5b_36 15000000, check_a498fa4a2b5b_36 20000000, check_a498fa4a2b5b_36 20000001) =
    (false, true, true, false) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第三十七条　违反本条例第二十六条第一项规定，擅自砍伐古树名木的，由县（市、区）古树名木行政主管部门责令停止违法行为，没收违法砍伐的古树名木和违法所得，赔偿损失，并按下列规定处以罚款：
（一）擅自砍伐一级古树和名木的，每株处二十万元以上三十万元以下罚款；
（二）擅自砍伐二级古树的，每株处十五万元以上二十万元以下罚款；
（三）擅自砍伐三级古树的，每株处十万元以上十五万元以下罚款。
构成犯罪的，依法追究刑事责任。
罚款区间 · 「二十万元以上三十万元以下罚款」
-/
def check_a498fa4a2b5b_37 := inBand 20000000 30000000
theorem rule_a498fa4a2b5b_37 (fen : Nat) :
    check_a498fa4a2b5b_37 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 10000000 :=
  offset_iff 20000000 30000000 fen (by decide)
example : (check_a498fa4a2b5b_37 19999999, check_a498fa4a2b5b_37 20000000, check_a498fa4a2b5b_37 30000000, check_a498fa4a2b5b_37 30000001) =
    (false, true, true, false) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第三十八条　违反本条例第二十六条第二项规定，损害古树名木的，由县（市、区）古树名木行政主管部门责令停止违法行为，限期恢复原状，并根据古树名木等级处三千元以上一万元以下罚款；
违反本条例第二十六条第三至五项规定，损害古树名木的，由县（市、区）古树名木行政主管部门责令停止违法行为，限期恢复原状，造成一级古树或者名木损伤的，每株处五万元以上十万元以下罚款；造成二级古树损伤的，每株处三万元以上五万元以下罚款；造成三级古树损伤的，每株处五千元以上三万元以下罚款。
造成古树名木死亡的，依照本条例第三十七条的规定处罚。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_a498fa4a2b5b_38 := inBand 300000 1000000
theorem rule_a498fa4a2b5b_38 (fen : Nat) :
    check_a498fa4a2b5b_38 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_a498fa4a2b5b_38 299999, check_a498fa4a2b5b_38 300000, check_a498fa4a2b5b_38 1000000, check_a498fa4a2b5b_38 1000001) =
    (false, true, true, false) := by decide

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文
第四十二条　本条例自2022年11月1日起施行。
施行日 · 「本条例自2022年11月1日起施行。」
-/
def check_a498fa4a2b5b_42 := reached 20221101
theorem rule_a498fa4a2b5b_42 (d : Nat) (h : check_a498fa4a2b5b_42 d) (later : Nat) (le : d ≤ later) :
    check_a498fa4a2b5b_42 later := reached_later h le
example : ¬ check_a498fa4a2b5b_42 20221031 ∧ check_a498fa4a2b5b_42 20221101 := by
  unfold check_a498fa4a2b5b_42 reached
  decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第六十三条　市人民代表大会及其常务委员会制定的地方性法规应当在公布后十五日内，将公布的公告、法规文本、法规说明和有关备案资料报省人民代表大会常务委员会。
日数余量 · 「十五日内」
-/
def check_3b295c1678ae_63 := remaining .day 15
theorem rule_3b295c1678ae_63 (used : Nat) :
    (∃ r : Int, check_3b295c1678ae_63 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_3b295c1678ae_63 .day 14, check_3b295c1678ae_63 .day 15, check_3b295c1678ae_63 .day 16, check_3b295c1678ae_63 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第六十四条　市人民政府规章应当在公布后的三十日内，将公布的公告、规章文本和有关资料报省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_3b295c1678ae_64 := remaining .day 30
theorem rule_3b295c1678ae_64 (used : Nat) :
    (∃ r : Int, check_3b295c1678ae_64 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3b295c1678ae_64 .day 29, check_3b295c1678ae_64 .day 30, check_3b295c1678ae_64 .day 31, check_3b295c1678ae_64 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文
第六十五条　市人民政府规章有下列情形之一的，市人民代表大会常务委员会有权予以改变或者撤销：
（一）超越权限的；
（二）违反法律、行政法规和地方性法规等规定的；
（三）违背法定程序的；
（四）市人民政府规章的规定被认为不适当，应当予以改变或者撤销的。
任一情形 · 「市人民政府规章有下列情形之一的，市人民代表大会常务委员会有权予以改变或者撤销：」
-/
def check_3b295c1678ae_65 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3b295c1678ae_65 (x1 x2 x3 x4 : Bool) :
    check_3b295c1678ae_65 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3b295c1678ae_65, and_assoc]
example : (check_3b295c1678ae_65 false false false false, check_3b295c1678ae_65 false false false true, check_3b295c1678ae_65 true false false false) =
    (false, true, true) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第三十条　违反本条例第十二条第一款、第二十四条第一款规定，施工单位和建设单位未按规定和要求采取防尘抑尘措施的，由县级以上人民政府住房和城乡建设等主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_73e2ce57868f_30 := inBand 1000000 10000000
theorem rule_73e2ce57868f_30 (fen : Nat) :
    check_73e2ce57868f_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_73e2ce57868f_30 999999, check_73e2ce57868f_30 1000000, check_73e2ce57868f_30 10000000, check_73e2ce57868f_30 10000001) =
    (false, true, true, false) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第三十一条　违反本条例第十四条第一款规定，煤矿企业未按规定建设配套煤炭洗选设施的，由县级以上人民政府能源主管部门责令改正，处十万元以上一百万元以下罚款；拒不改正的，报经有批准权的人民政府批准，责令停业、关闭。
违反本条例第十四条第二款规定，开采含放射性和砷等有毒有害物质超过规定标准的煤炭的，由县级以上人民政府按照国务院规定的权限责令停产、关闭。
违反本条例第十四条第三款规定，煤矿等企业和运输装卸物料单位未按规定和要求采取防尘抑尘措施的，由生态环境等主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_73e2ce57868f_31 := inBand 10000000 100000000
theorem rule_73e2ce57868f_31 (fen : Nat) :
    check_73e2ce57868f_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_73e2ce57868f_31 9999999, check_73e2ce57868f_31 10000000, check_73e2ce57868f_31 100000000, check_73e2ce57868f_31 100000001) =
    (false, true, true, false) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第三十二条　违反本条例第十七条规定，运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由县级以上人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_73e2ce57868f_32 := inBand 200000 2000000
theorem rule_73e2ce57868f_32 (fen : Nat) :
    check_73e2ce57868f_32 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_73e2ce57868f_32 199999, check_73e2ce57868f_32 200000, check_73e2ce57868f_32 2000000, check_73e2ce57868f_32 2000001) =
    (false, true, true, false) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第三十四条　违反本条例第二十二、二十三条规定，城市绿化、城市道路清扫保洁未按规定和要求采取防尘抑尘措施施工和作业的，由城市绿化、市容环境卫生主管部门责令改正；拒不改正的，可处以一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_73e2ce57868f_34 := inBand 100000 1000000
theorem rule_73e2ce57868f_34 (fen : Nat) :
    check_73e2ce57868f_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_73e2ce57868f_34 99999, check_73e2ce57868f_34 100000, check_73e2ce57868f_34 1000000, check_73e2ce57868f_34 1000001) =
    (false, true, true, false) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第三十五条　违反本条例第二十六条第二款规定，以拒绝进入现场等方式拒不接受生态环境主管部门及其环境执法机构或者其他负有扬尘污染防治监督管理职责的部门的监督检查，或者在接受监督检查时弄虚作假的，由县级以上人民政府生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_73e2ce57868f_35 := inBand 2000000 20000000
theorem rule_73e2ce57868f_35 (fen : Nat) :
    check_73e2ce57868f_35 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_73e2ce57868f_35 1999999, check_73e2ce57868f_35 2000000, check_73e2ce57868f_35 20000000, check_73e2ce57868f_35 20000001) =
    (false, true, true, false) := by decide

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文
第三十六条　违反本条例第二十七条第三款规定,重点扬尘污染源单位未按照规定安装使用扬尘污染自动监测设备或者未按照规定与生态环境主管部门联网的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_73e2ce57868f_36 := inBand 2000000 20000000
theorem rule_73e2ce57868f_36 (fen : Nat) :
    check_73e2ce57868f_36 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_73e2ce57868f_36 1999999, check_73e2ce57868f_36 2000000, check_73e2ce57868f_36 20000000, check_73e2ce57868f_36 20000001) =
    (false, true, true, false) := by decide

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文
第二十九条　本条例自2024年11月1日起施行。
施行日 · 「本条例自2024年11月1日起施行。」
-/
def check_b9227ab85a19_29 := reached 20241101
theorem rule_b9227ab85a19_29 (d : Nat) (h : check_b9227ab85a19_29 d) (later : Nat) (le : d ≤ later) :
    check_b9227ab85a19_29 later := reached_later h le
example : ¬ check_b9227ab85a19_29 20241031 ∧ check_b9227ab85a19_29 20241101 := by
  unfold check_b9227ab85a19_29 reached
  decide

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文
第二十三条　停车设施经营者应当依法向市场监管部门办理登记注册等手续，并于投入使用之日起十五日内向公安机关交通管理部门备案。备案具体办法由公安机关交通管理部门会同相关部门制定，报本级人民政府批准后公布实施。
日数余量 · 「十五日内」
-/
def check_32af51031136_23 := remaining .day 15
theorem rule_32af51031136_23 (used : Nat) :
    (∃ r : Int, check_32af51031136_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_32af51031136_23 .day 14, check_32af51031136_23 .day 15, check_32af51031136_23 .day 16, check_32af51031136_23 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文
第三十九条　违反本条例第三十五条规定，擅自设置、毁损、撤除停车泊位或者据为专用的，设置地桩、地锁或者其他障碍物，影响泊位使用的，由公安机关交通管理部门责令停止违法行为，恢复原状；逾期未改正的，处二百元以上一千元以下罚款。
罚款区间 · 「二百元以上一千元以下罚款」
-/
def check_32af51031136_39 := inBand 20000 100000
theorem rule_32af51031136_39 (fen : Nat) :
    check_32af51031136_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000 :=
  offset_iff 20000 100000 fen (by decide)
example : (check_32af51031136_39 19999, check_32af51031136_39 20000, check_32af51031136_39 100000, check_32af51031136_39 100001) =
    (false, true, true, false) := by decide

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文
第二十九条　违反本条例第二十三条规定，海绵城市设施运营维护责任主体未按照相关法律法规和规范标准进行养护维修，造成海绵城市设施损坏或者无法发挥正常功能的，由市、县（市、区）人民政府相关主管部门责令限期改正，逾期未改正或者造成严重后果的，对单位处五千元以上五万元以下罚款，对个人处二千元以上五千元以下罚款；海绵城市设施运营维护责任主体为县（市、区）行业主管部门的，由上级主管部门责令限期改正，逾期未改正或者造成严重后果的，依照本条例第三十一条规定执行。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_472b7fc01d59_29 := inBand 500000 5000000
theorem rule_472b7fc01d59_29 (fen : Nat) :
    check_472b7fc01d59_29 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_472b7fc01d59_29 499999, check_472b7fc01d59_29 500000, check_472b7fc01d59_29 5000000, check_472b7fc01d59_29 5000001) =
    (false, true, true, false) := by decide

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文
第三十三条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_472b7fc01d59_33 := reached 20231201
theorem rule_472b7fc01d59_33 (d : Nat) (h : check_472b7fc01d59_33 d) (later : Nat) (le : d ≤ later) :
    check_472b7fc01d59_33 later := reached_later h le
example : ¬ check_472b7fc01d59_33 20231130 ∧ check_472b7fc01d59_33 20231201 := by
  unfold check_472b7fc01d59_33 reached
  decide

/- 《平凉市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57
原文
第十七条　本规定自2019年4月1日起施行。
施行日 · 「本规定自2019年4月1日起施行。」
-/
def check_aa4beb8c4c6f_17 := reached 20190401
theorem rule_aa4beb8c4c6f_17 (d : Nat) (h : check_aa4beb8c4c6f_17 d) (later : Nat) (le : d ≤ later) :
    check_aa4beb8c4c6f_17 later := reached_later h le
example : ¬ check_aa4beb8c4c6f_17 20190331 ∧ check_aa4beb8c4c6f_17 20190401 := by
  unfold check_aa4beb8c4c6f_17 reached
  decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第二十二条　物业服务人不得有下列行为：
（一）减少专业人员数量和物业管理面积，物业服务、管理的质量达不到合同约定的标准；
（二）将全部物业服务转委托给第三人，或者将全部物业服务支解后分别转委托给第三人；
（三）挪用住宅专项维修资金；
（四）擅自提高物业服务收费标准；
（五）侵占或擅自使用、处分业主共有财产和依法归业主所有的收益，擅自允许他人利用共有部位、共有设施设备从事广告、宣传、经营等活动；
（六）擅自改变物业管理用房用途；
（七）擅自改变物业管理区域内公共建筑和公共设施规划用途；
（八）采取停止供电、供水、供热、供燃气等方式催交物业费；
（九）出售或非法提供业主个人信息；
（十）对物业管理区域内的乱搭乱建、饲养禁养犬等违法行为不劝阻、不报告；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「物业服务人不得有下列行为：」
-/
def check_a9ee6ca36ba4_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_a9ee6ca36ba4_22 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_a9ee6ca36ba4_22 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_a9ee6ca36ba4_22, and_assoc]
example : (check_a9ee6ca36ba4_22 false false false false false false false false false false false, check_a9ee6ca36ba4_22 false false false false false false false false false false true, check_a9ee6ca36ba4_22 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第三十七条　违反本条例第二十八条规定，原物业服务人未按期限交接的，由市、县（市、区）物业管理行政主管部门责令限期交接；逾期不交接的，对物业服务人予以通报，处一万元以上十万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_a9ee6ca36ba4_37 := inBand 1000000 10000000
theorem rule_a9ee6ca36ba4_37 (fen : Nat) :
    check_a9ee6ca36ba4_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_a9ee6ca36ba4_37 999999, check_a9ee6ca36ba4_37 1000000, check_a9ee6ca36ba4_37 10000000, check_a9ee6ca36ba4_37 10000001) =
    (false, true, true, false) := by decide

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文
第三十八条　违反本条例第二十九条第一项规定的，由市、县（市、区）物业管理行政主管部门责令限期改正，恢复原状，可以并处一千元以上三万元以下的罚款。造成他人损失的，应赔偿损失。
违反本条例第二十九条第二、三、六项规定的，由市、县（市、区）物业管理行政主管部门责令限期改正，给予警告，并对个人处一千元以上一万元以下的罚款，单位处五万元以上二十万元以下的罚款。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_a9ee6ca36ba4_38 := inBand 100000 3000000
theorem rule_a9ee6ca36ba4_38 (fen : Nat) :
    check_a9ee6ca36ba4_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_a9ee6ca36ba4_38 99999, check_a9ee6ca36ba4_38 100000, check_a9ee6ca36ba4_38 3000000, check_a9ee6ca36ba4_38 3000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第二十六条　违反本条例第十三条第二款规定，饮用水供水单位供水水质不符合国家标准的，由市、县（市、区）人民政府供水主管部门责令改正，处二万元以上二十万元以下的罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_a55d12502045_26 := inBand 2000000 20000000
theorem rule_a55d12502045_26 (fen : Nat) :
    check_a55d12502045_26 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_a55d12502045_26 1999999, check_a55d12502045_26 2000000, check_a55d12502045_26 20000000, check_a55d12502045_26 20000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第二十八条　违反本条例第十六条规定，在饮用水水源保护区内设置排污口的，由市、县（市、区）人民政府责令限期拆除，处十万元以上五十万元以下的罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下的罚款，并可以责令停产整治。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a55d12502045_28 := inBand 10000000 50000000
theorem rule_a55d12502045_28 (fen : Nat) :
    check_a55d12502045_28 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a55d12502045_28 9999999, check_a55d12502045_28 10000000, check_a55d12502045_28 50000000, check_a55d12502045_28 50000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十条　违反本条例第十九条第一款第（二）项规定，在饮用水水源保护区内建设畜禽养殖场、养殖小区的，由市人民政府生态环境主管部门及其派出机构责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_a55d12502045_30 := inBand 10000000 50000000
theorem rule_a55d12502045_30 (fen : Nat) :
    check_a55d12502045_30 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a55d12502045_30 9999999, check_a55d12502045_30 10000000, check_a55d12502045_30 50000000, check_a55d12502045_30 50000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十一条　违反本条例第十九条第一款第（三）项规定，在饮用水水源保护区内使用、丢弃农药、农药包装物或者清洗施药器械的，由县（市、区）人民政府农业农村主管部门责令改正，农药使用者为农产品生产企业、食品和食用农产品仓储企业、专业化病虫害防治服务组织和从事农产品生产的农民专业合作社等单位的，处五万元以上十万元以下罚款，农药使用者为个人的，处一万元以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_a55d12502045_31 := inBand 5000000 10000000
theorem rule_a55d12502045_31 (fen : Nat) :
    check_a55d12502045_31 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a55d12502045_31 4999999, check_a55d12502045_31 5000000, check_a55d12502045_31 10000000, check_a55d12502045_31 10000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十三条　违反本条例第十九条第一款第（五）项规定，向饮用水水源保护区内随意倾倒、抛撒、堆放或者焚烧生活垃圾的，由市、县（市、区）人民政府市容环境卫生主管部门责令改正，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款，没收违法所得。
违反本条例第十九条第一款第（五）项规定，工程施工单位向饮用水水源保护区内倾倒、抛撒或者堆放建筑垃圾的，由市、县（市、区）人民政府市容环境卫生主管部门责令改正，处十万元以上一百万元以下的罚款，没收违法所得。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_a55d12502045_33 := inBand 5000000 50000000
theorem rule_a55d12502045_33 (fen : Nat) :
    check_a55d12502045_33 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_a55d12502045_33 4999999, check_a55d12502045_33 5000000, check_a55d12502045_33 50000000, check_a55d12502045_33 50000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十四条　违反本条例第二十条第一款第（二）项规定，在饮用水水源一级保护区内从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门及其派出机构责令停止违法行为，处二万元以上十万元以下的罚款。个人在饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由市人民政府生态环境主管部门及其派出机构责令停止违法行为，可以处五百元以下的罚款。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def check_a55d12502045_34 := inBand 2000000 10000000
theorem rule_a55d12502045_34 (fen : Nat) :
    check_a55d12502045_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_a55d12502045_34 1999999, check_a55d12502045_34 2000000, check_a55d12502045_34 10000000, check_a55d12502045_34 10000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十五条　违反本条例规定，有下列行为之一的，由市人民政府生态环境主管部门及其派出机构责令停止违法行为，处十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量的；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目的；
（三）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目的。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_a55d12502045_35 := inBand 10000000 50000000
theorem rule_a55d12502045_35 (fen : Nat) :
    check_a55d12502045_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_a55d12502045_35 9999999, check_a55d12502045_35 10000000, check_a55d12502045_35 50000000, check_a55d12502045_35 50000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十六条　违反本条例第二十四条第二款规定，运输危险化学品的车辆未经公安机关批准进入危险化学品运输车辆限制通行区域的，由市、县（市、区)人民政府公安机关责令改正，处五万元以上十万元以下的罚款；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_a55d12502045_36 := inBand 5000000 10000000
theorem rule_a55d12502045_36 (fen : Nat) :
    check_a55d12502045_36 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_a55d12502045_36 4999999, check_a55d12502045_36 5000000, check_a55d12502045_36 10000000, check_a55d12502045_36 10000001) =
    (false, true, true, false) := by decide

/- 《平凉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244
原文
第三十八条　本条例自2022年8月1日起施行。
施行日 · 「本条例自2022年8月1日起施行。」
-/
def check_a55d12502045_38 := reached 20220801
theorem rule_a55d12502045_38 (d : Nat) (h : check_a55d12502045_38 d) (later : Nat) (le : d ≤ later) :
    check_a55d12502045_38 later := reached_later h le
example : ¬ check_a55d12502045_38 20220731 ∧ check_a55d12502045_38 20220801 := by
  unfold check_a55d12502045_38 reached
  decide

end LocalLaw.Supplement
