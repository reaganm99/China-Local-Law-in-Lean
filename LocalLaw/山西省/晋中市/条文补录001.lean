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

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文
第十九条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_bee3c3390662_19 := reached 20231001
theorem rule_bee3c3390662_19 (d : Nat) (h : check_bee3c3390662_19 d) (later : Nat) (le : d ≤ later) :
    check_bee3c3390662_19 later := reached_later h le
example : ¬ check_bee3c3390662_19 20230930 ∧ check_bee3c3390662_19 20231001 := by
  unfold check_bee3c3390662_19 reached
  decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文
第九条　中小学校、幼儿园布局专项规划应当经本级人民政府批准，批准后应当于二十日内向社会公布。
中小学校、幼儿园布局专项规划应当报本级人民代表大会常务委员会和上一级人民政府备案。
日数余量 · 「二十日内」
-/
def check_0515e26b9ec8_9 := remaining .day 20
theorem rule_0515e26b9ec8_9 (used : Nat) :
    (∃ r : Int, check_0515e26b9ec8_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_0515e26b9ec8_9 .day 19, check_0515e26b9ec8_9 .day 20, check_0515e26b9ec8_9 .day 21, check_0515e26b9ec8_9 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文
第十六条　对规划预留的中小学校、幼儿园建设用地，任何单位或者个人不得有下列行为：
（一）擅自变更用地性质或者改变用途；
（二）侵占界限范围内的土地；
（三）建设与教育无关的建筑物、构筑物或者其他设施；
（四）进行与教育无关的生产经营活动。
禁止行为 · 「对规划预留的中小学校、幼儿园建设用地，任何单位或者个人不得有下列行为：」
-/
def check_0515e26b9ec8_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_0515e26b9ec8_16 (x1 x2 x3 x4 : Bool) :
    check_0515e26b9ec8_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_0515e26b9ec8_16, and_assoc]
example : (check_0515e26b9ec8_16 false false false false, check_0515e26b9ec8_16 false false false true, check_0515e26b9ec8_16 true false false false) =
    (false, true, true) := by decide

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文
第三十六条　本条例自2020年9月1日起施行。
施行日 · 「本条例自2020年9月1日起施行。」
-/
def check_0515e26b9ec8_36 := reached 20200901
theorem rule_0515e26b9ec8_36 (d : Nat) (h : check_0515e26b9ec8_36 d) (later : Nat) (le : d ≤ later) :
    check_0515e26b9ec8_36 later := reached_later h le
example : ¬ check_0515e26b9ec8_36 20200831 ∧ check_0515e26b9ec8_36 20200901 := by
  unfold check_0515e26b9ec8_36 reached
  decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第十二条　养犬人应当在犬只出生满三个月之日起十五日内或者免疫有效期满前三十日内，对犬只进行狂犬病免疫，并取得免疫证明和免疫标识。
重点管理区，养犬人取得免疫证明后二十日内，携带犬只到公安机关规定的地点办理养犬登记。
一般管理区，养犬人应当为犬只佩戴免疫标识。
日数余量 · 「十五日内」
-/
def check_f11c667e11e8_12 := remaining .day 15
theorem rule_f11c667e11e8_12 (used : Nat) :
    (∃ r : Int, check_f11c667e11e8_12 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f11c667e11e8_12 .day 14, check_f11c667e11e8_12 .day 15, check_f11c667e11e8_12 .day 16, check_f11c667e11e8_12 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第十五条　个人申请养犬登记应当符合下列条件：
（一）具有完全民事行为能力；
（二）具有独立固定的住所；
（三）无遗弃犬只二次以上记录；
（四）法律、法规规定的其他条件。
全部条件 · 「个人申请养犬登记应当符合下列条件：」
-/
def check_f11c667e11e8_15 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f11c667e11e8_15 (x1 x2 x3 x4 : Bool) :
    check_f11c667e11e8_15 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f11c667e11e8_15, and_assoc]
example : (check_f11c667e11e8_15 true true true true, check_f11c667e11e8_15 true true true false, check_f11c667e11e8_15 false true true true) =
    (true, false, false) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第十七条　单位申请养犬登记应当符合下列条件：
（一）具有养犬管理制度；
（二）具有看管犬只的专门人员；
（三）具有犬笼、犬舍、围墙等圈养设施；
（四）法律、法规规定的其他条件。
全部条件 · 「单位申请养犬登记应当符合下列条件：」
-/
def check_f11c667e11e8_17 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_f11c667e11e8_17 (x1 x2 x3 x4 : Bool) :
    check_f11c667e11e8_17 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_f11c667e11e8_17, and_assoc]
example : (check_f11c667e11e8_17 true true true true, check_f11c667e11e8_17 true true true false, check_f11c667e11e8_17 false true true true) =
    (true, false, false) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第二十一条　重点管理区有下列情形之一的，养犬人、养犬单位应当在十五日内持养犬登记证或者犬牌办理变更、注销手续：
（一）养犬人住所或者养犬单位地址变更的；
（二）饲养的犬只赠与、转让他人的；
（三）放弃饲养犬只，并送交犬只收容留检场所的；
（四）饲养的犬只丢失、死亡的。
养犬登记证、犬牌遗失的，养犬人、养犬单位应当自遗失之日起十日内向原登记机关申请补办。
已在省内其他设区的市依法登记的犬只，在本市饲养的，养犬个人、养犬单位应当参照本条例规定向属地公安机关申请办理备案。
日数余量 · 「十五日内」
-/
def check_f11c667e11e8_21 := remaining .day 15
theorem rule_f11c667e11e8_21 (used : Nat) :
    (∃ r : Int, check_f11c667e11e8_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f11c667e11e8_21 .day 14, check_f11c667e11e8_21 .day 15, check_f11c667e11e8_21 .day 16, check_f11c667e11e8_21 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第二十二条　禁止下列养犬行为：
（一）在住宅共有部分养犬；
（二）干扰他人工作、生活；
（三）放任、驱使犬只恐吓、伤害他人；
（四）上学、放学期间，在中小学校、幼儿园周边携犬逗留；
（五）虐待、遗弃犬只；
（六）伪造、变造、买卖养犬有关证件；
（七）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列养犬行为：」
-/
def check_f11c667e11e8_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_f11c667e11e8_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_f11c667e11e8_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_f11c667e11e8_22, and_assoc]
example : (check_f11c667e11e8_22 false false false false false false false, check_f11c667e11e8_22 false false false false false false true, check_f11c667e11e8_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第三十六条　有下列行为之一的，由公安机关予以处罚：
（一）违反本条例第十一条规定，在重点管理区饲养禁养犬只的，责令限期改正；逾期未改正的，没收禁养犬只，并处二千元罚款；
（二）违反本条例第十二条第二款规定，未办理养犬登记的，责令限期改正；逾期未改正的，对个人处五百元罚款，对单位处二千元罚款；
（三）违反本条例第二十条规定，未办理养犬年检的，责令限期改正；逾期未改正的，对个人处一百元以上二百元以下罚款，对单位处一千元以上二千元以下罚款；
（四）违反本条例第二十二条规定，干扰他人工作、生活，放任犬只恐吓他人或者驱使犬只伤害他人的，依照《中华人民共和国治安管理处罚法》等规定予以处罚；
（五）违反本条例第二十三条规定，携带犬只外出未为犬只佩戴犬牌的，责令限期改正；拒不改正的，处二百元罚款；
（六）违反本条例第二十四条规定，携带犬只进入禁止进入场所的，责令改正；拒不改正的，处五十元以上二百元以下罚款。
任一情形 · 「有下列行为之一的，由公安机关予以处罚：」
-/
def check_f11c667e11e8_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f11c667e11e8_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f11c667e11e8_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f11c667e11e8_36, and_assoc]
example : (check_f11c667e11e8_36 false false false false false false, check_f11c667e11e8_36 false false false false false true, check_f11c667e11e8_36 true false false false false false) =
    (false, true, true) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第三十七条　违反本条例第十条、第十二条第一款规定，未对饲养犬只进行免疫的，由农业农村部门责令限期改正，给予警告；拒不改正的，对个人处五百元以上一千元以下罚款，对单位处一千元以上二千元以下罚款。
违反本条例第十二条第三款规定，一般管理区未为犬只佩戴免疫标识的，由农业农村部门责令限期改正；拒不改正的，处一百元罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_f11c667e11e8_37 := inBand 50000 100000
theorem rule_f11c667e11e8_37 (fen : Nat) :
    check_f11c667e11e8_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_f11c667e11e8_37 49999, check_f11c667e11e8_37 50000, check_f11c667e11e8_37 100000, check_f11c667e11e8_37 100001) =
    (false, true, true, false) := by decide

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文
第四十一条　本条例自2020年10月1日起施行。
施行日 · 「本条例自2020年10月1日起施行。」
-/
def check_f11c667e11e8_41 := reached 20201001
theorem rule_f11c667e11e8_41 (d : Nat) (h : check_f11c667e11e8_41 d) (later : Nat) (le : d ≤ later) :
    check_f11c667e11e8_41 later := reached_later h le
example : ¬ check_f11c667e11e8_41 20200930 ∧ check_f11c667e11e8_41 20201001 := by
  unfold check_f11c667e11e8_41 reached
  decide

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文
第二十九条　违反本条例规定，农民自建低层住宅的建房人有下列行为之一的，由乡（镇）人民政府责令限期改正：
（一）未按规定选择设计图、施工方和监理方的；
（二）未按规定进行开工登记，擅自开展农民自建低层住宅建筑活动的；
（三）未按规定组织农民自建低层住宅竣工验收的；
（四）未经竣工验收合格将农民自建低层住宅投入使用的。
任一情形 · 「违反本条例规定，农民自建低层住宅的建房人有下列行为之一的，由乡（镇）人民政府责令限期改正：」
-/
def check_866070201625_29 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_866070201625_29 (x1 x2 x3 x4 : Bool) :
    check_866070201625_29 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_866070201625_29, and_assoc]
example : (check_866070201625_29 false false false false, check_866070201625_29 false false false true, check_866070201625_29 true false false false) =
    (false, true, true) := by decide

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文
第三十一条　本条例自2022年7月1日起施行。
施行日 · 「本条例自2022年7月1日起施行。」
-/
def check_866070201625_31 := reached 20220701
theorem rule_866070201625_31 (d : Nat) (h : check_866070201625_31 d) (later : Nat) (le : d ≤ later) :
    check_866070201625_31 later := reached_later h le
example : ¬ check_866070201625_31 20220630 ∧ check_866070201625_31 20220701 := by
  unfold check_866070201625_31 reached
  decide

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文
第二十六条　本条例自2020年5月1日起施行。
施行日 · 「本条例自2020年5月1日起施行。」
-/
def check_d9b4fb1db304_26 := reached 20200501
theorem rule_d9b4fb1db304_26 (d : Nat) (h : check_d9b4fb1db304_26 d) (later : Nat) (le : d ≤ later) :
    check_d9b4fb1db304_26 later := reached_later h le
example : ¬ check_d9b4fb1db304_26 20200430 ∧ check_d9b4fb1db304_26 20200501 := by
  unfold check_d9b4fb1db304_26 reached
  decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文
第十三条　国家湿地公园内禁止下列行为：
（一）开（围）垦、排干自然湿地，永久性截断自然湿地水源；
（二）擅自填埋自然湿地，擅自采砂、采矿、取土；
（三）排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物；
（四）捕捞、放牧，滥采野生植物，过度施肥、投药、投放饵料等污染湿地的种植养殖行为；
（五）破坏野生动物栖息地和迁徙通道、鱼类洄游通道；
（六）引进、放生外来物种；
（七）其他破坏湿地公园及其生态功能的行为。
禁止行为 · 「国家湿地公园内禁止下列行为：」
-/
def check_fab9b548bbe1_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_fab9b548bbe1_13 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_fab9b548bbe1_13 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_fab9b548bbe1_13, and_assoc]
example : (check_fab9b548bbe1_13 false false false false false false false, check_fab9b548bbe1_13 false false false false false false true, check_fab9b548bbe1_13 true false false false false false false) =
    (false, true, true) := by decide

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文
第二十四条　违反本条例第十三条第一项规定，排干自然湿地或者永久性截断自然湿地水源的，由市、县（市、区）人民政府林业主管部门责令停止违法行为，限期修复湿地或者采取其他补救措施，没收违法所得，并处五万元以上五十万元以下罚款；造成严重后果的，并处五十万元以上一百万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_fab9b548bbe1_24 := inBand 5000000 50000000
theorem rule_fab9b548bbe1_24 (fen : Nat) :
    check_fab9b548bbe1_24 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_fab9b548bbe1_24 4999999, check_fab9b548bbe1_24 5000000, check_fab9b548bbe1_24 50000000, check_fab9b548bbe1_24 50000001) =
    (false, true, true, false) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文
第五十七条　经批准的法规，市人民代表大会常务委员会应当在省人民代表大会常务委员会批准后十五日内发布公告予以公布。
日数余量 · 「十五日内」
-/
def check_f3155e3327e6_57 := remaining .day 15
theorem rule_f3155e3327e6_57 (used : Nat) :
    (∃ r : Int, check_f3155e3327e6_57 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_f3155e3327e6_57 .day 14, check_f3155e3327e6_57 .day 15, check_f3155e3327e6_57 .day 16, check_f3155e3327e6_57 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文
第六十二条　法规解释草案表决稿以市人民代表大会常务委员会全体组成人员的过半数通过，并由常务委员会发布公告，予以公布。
常务委员会对法规作出的解释应当自公布之日起三十日内报省人民代表大会常务委员会备案。
日数余量 · 「自公布之日起三十日内」
-/
def check_f3155e3327e6_62 := remaining .day 30
theorem rule_f3155e3327e6_62 (used : Nat) :
    (∃ r : Int, check_f3155e3327e6_62 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3155e3327e6_62 .day 29, check_f3155e3327e6_62 .day 30, check_f3155e3327e6_62 .day 31, check_f3155e3327e6_62 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文
第六十六条　市人民政府制定的规章，应当自公布之日起三十日内报市人民代表大会常务委员会备案。
报送备案时，应当同时提交备案报告、规章文本及其说明。
日数余量 · 「自公布之日起三十日内」
-/
def check_f3155e3327e6_66 := remaining .day 30
theorem rule_f3155e3327e6_66 (used : Nat) :
    (∃ r : Int, check_f3155e3327e6_66 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_f3155e3327e6_66 .day 29, check_f3155e3327e6_66 .day 30, check_f3155e3327e6_66 .day 31, check_f3155e3327e6_66 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文
第八十条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_f3155e3327e6_80 := reached 20240701
theorem rule_f3155e3327e6_80 (d : Nat) (h : check_f3155e3327e6_80 d) (later : Nat) (le : d ≤ later) :
    check_f3155e3327e6_80 later := reached_later h le
example : ¬ check_f3155e3327e6_80 20240630 ∧ check_f3155e3327e6_80 20240701 := by
  unfold check_f3155e3327e6_80 reached
  decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第三十四条　禁止下列危害供热设施安全的行为：
（一）在规定的供热设施安全间距范围内，建设建筑物、构筑物，敷设管线或者种植深根植物；
（二）在规定的供热设施安全间距范围内，爆破、挖掘、钻探或者打桩；
（三）向供热管道地沟或者阀门井内排放污水、腐蚀性液体；
（四）利用供热管道及其支架架设线路或者悬挂物体；
（五）在供热管道穿越河流标志区域内进行危害供热管道安全的作业；
（六）其他危害、损毁供热设施的行为。
禁止行为 · 「禁止下列危害供热设施安全的行为：」
-/
def check_68e3f826fcbd_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_68e3f826fcbd_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_68e3f826fcbd_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_68e3f826fcbd_34, and_assoc]
example : (check_68e3f826fcbd_34 false false false false false false, check_68e3f826fcbd_34 false false false false false true, check_68e3f826fcbd_34 true false false false false false) =
    (false, true, true) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第三十七条　违反本条例第二十一条第一项、第二项规定情形之一的，由市、县（市、区）人民政府供热主管部门给予警告，责令限期改正，并处十万元以上五十万元以下罚款；情节严重的，吊销供热经营许可证；造成损失的，依法承担赔偿责任。
违反本条例第二十一条第三项至第五项规定情形之一的，由市、县（市、区）人民政府供热主管部门给予警告，责令限期改正；逾期未改正的，对供热企业处一万元以上十万元以下罚款。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_68e3f826fcbd_37 := inBand 10000000 50000000
theorem rule_68e3f826fcbd_37 (fen : Nat) :
    check_68e3f826fcbd_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_68e3f826fcbd_37 9999999, check_68e3f826fcbd_37 10000000, check_68e3f826fcbd_37 50000000, check_68e3f826fcbd_37 50000001) =
    (false, true, true, false) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第三十八条　违反本条例第三十一条第一项至第三项规定情形之一的，由市、县（市、区）人民政府供热主管部门责令停止违法行为，限期改正；逾期未改正的，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
违反本条例第三十一条第四项规定的，由市、县（市、区）人民政府供热主管部门责令停止违法行为，限期改正；逾期未改正的，对个人处五百元以上一千元以下罚款，对单位处五千元以上一万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_68e3f826fcbd_38 := inBand 100000 500000
theorem rule_68e3f826fcbd_38 (fen : Nat) :
    check_68e3f826fcbd_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_68e3f826fcbd_38 99999, check_68e3f826fcbd_38 100000, check_68e3f826fcbd_38 500000, check_68e3f826fcbd_38 500001) =
    (false, true, true, false) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第三十九条　违反本条例第三十四条第一项至第三项规定情形之一的，由市、县（市、区）人民政府供热主管部门给予警告，责令限期改正；逾期未改正的，对个人处一千元以上五千元以下罚款，对单位处五千元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_68e3f826fcbd_39 := inBand 100000 500000
theorem rule_68e3f826fcbd_39 (fen : Nat) :
    check_68e3f826fcbd_39 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_68e3f826fcbd_39 99999, check_68e3f826fcbd_39 100000, check_68e3f826fcbd_39 500000, check_68e3f826fcbd_39 500001) =
    (false, true, true, false) := by decide

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文
第四十一条　本条例自2023年11月1日起施行。
施行日 · 「本条例自2023年11月1日起施行。」
-/
def check_68e3f826fcbd_41 := reached 20231101
theorem rule_68e3f826fcbd_41 (d : Nat) (h : check_68e3f826fcbd_41 d) (later : Nat) (le : d ≤ later) :
    check_68e3f826fcbd_41 later := reached_later h le
example : ¬ check_68e3f826fcbd_41 20231031 ∧ check_68e3f826fcbd_41 20231101 := by
  unfold check_68e3f826fcbd_41 reached
  decide

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文
第十三条　红色文化遗址保护范围内，禁止下列行为：
（一）擅自拆除、改（扩）建红色文化遗址；
（二）生产或者储存易燃、易爆、放射性、腐蚀性危险物品；
（三）排放污染物，倾倒、焚烧垃圾和其他废弃物；
（四）采石、采矿、爆破、开荒、挖掘、取土；
（五）在红色文化遗址本体及其附属设施上刻划、涂抹；
（六）损毁或者擅自移动、拆除红色文化遗址保护标志、纪念标志；
（七）从事有损红色文化遗址环境和氛围的娱乐、商业活动；
（八）其他影响、危害、破坏红色文化遗址安全和环境的行为。
禁止行为 · 「红色文化遗址保护范围内，禁止下列行为：」
-/
def check_833689853cc3_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_833689853cc3_13 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_833689853cc3_13 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_833689853cc3_13, and_assoc]
example : (check_833689853cc3_13 false false false false false false false false, check_833689853cc3_13 false false false false false false false true, check_833689853cc3_13 true false false false false false false false) =
    (false, true, true) := by decide

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文
第三十四条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_833689853cc3_34 := reached 20250101
theorem rule_833689853cc3_34 (d : Nat) (h : check_833689853cc3_34 d) (later : Nat) (le : d ≤ later) :
    check_833689853cc3_34 later := reached_later h le
example : ¬ check_833689853cc3_34 20241231 ∧ check_833689853cc3_34 20250101 := by
  unfold check_833689853cc3_34 reached
  decide

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文
第二十七条　本条例自2026年1月1日起施行。
施行日 · 「本条例自2026年1月1日起施行。」
-/
def check_57375bba726f_27 := reached 20260101
theorem rule_57375bba726f_27 (d : Nat) (h : check_57375bba726f_27 d) (later : Nat) (le : d ≤ later) :
    check_57375bba726f_27 later := reached_later h le
example : ¬ check_57375bba726f_27 20251231 ∧ check_57375bba726f_27 20260101 := by
  unfold check_57375bba726f_27 reached
  decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第二十九条　违反本条例第十三条、第十四条、第十五条、第十六条所列行为之一或者第二十一条第一款的，由市、县（市、区）住房城乡建设主管部门责令改正，处一万元以上十万元以下的罚款；拒不改正的，责令停工整治。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_8ae9c336785c_29 := inBand 1000000 10000000
theorem rule_8ae9c336785c_29 (fen : Nat) :
    check_8ae9c336785c_29 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8ae9c336785c_29 999999, check_8ae9c336785c_29 1000000, check_8ae9c336785c_29 10000000, check_8ae9c336785c_29 10000001) =
    (false, true, true, false) := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第三十条　违反本条例第十八条规定，运输散装、流体物料的车辆未采取密闭或者其他措施防止物料遗撒的，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上路行驶。
前款规定处罚，市政道路范围内的由城市管理综合行政执法部门执法，其他公路由市、县（市、区）交通运输综合行政执法部门执法。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_8ae9c336785c_30 := inBand 200000 2000000
theorem rule_8ae9c336785c_30 (fen : Nat) :
    check_8ae9c336785c_30 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_8ae9c336785c_30 199999, check_8ae9c336785c_30 200000, check_8ae9c336785c_30 2000000, check_8ae9c336785c_30 2000001) =
    (false, true, true, false) := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第三十三条　违反本条例第二十三条第三款规定，拒不接受现场检查或者接受监督检查时弄虚作假的，由生态环境主管部门或者其他负有大气环境保护监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_8ae9c336785c_33 := inBand 2000000 20000000
theorem rule_8ae9c336785c_33 (fen : Nat) :
    check_8ae9c336785c_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8ae9c336785c_33 1999999, check_8ae9c336785c_33 2000000, check_8ae9c336785c_33 20000000, check_8ae9c336785c_33 20000001) =
    (false, true, true, false) := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第三十四条　违反本条例规定，未按照规定安装、使用大气污染物排放自动监测设备或者未按照规定与生态环境主管部门的监控设备联网，并保证监测设备正常运行的，由市、县（市、区）生态环境主管部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_8ae9c336785c_34 := inBand 2000000 20000000
theorem rule_8ae9c336785c_34 (fen : Nat) :
    check_8ae9c336785c_34 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_8ae9c336785c_34 1999999, check_8ae9c336785c_34 2000000, check_8ae9c336785c_34 20000000, check_8ae9c336785c_34 20000001) =
    (false, true, true, false) := by decide

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文
第三十六条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_8ae9c336785c_36 := reached 20200101
theorem rule_8ae9c336785c_36 (d : Nat) (h : check_8ae9c336785c_36 d) (later : Nat) (le : d ≤ later) :
    check_8ae9c336785c_36 later := reached_later h le
example : ¬ check_8ae9c336785c_36 20191231 ∧ check_8ae9c336785c_36 20200101 := by
  unfold check_8ae9c336785c_36 reached
  decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第三十六条　违反本条例第十四条第一款规定的，由公安机关没收，并处二千元罚款。
违反本条例第十四条第二款、第三款规定的，由城市管理综合行政执法部门责令改正，拒不改正的处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_57b87593fd10_36 := inBand 5000 20000
theorem rule_57b87593fd10_36 (fen : Nat) :
    check_57b87593fd10_36 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_57b87593fd10_36 4999, check_57b87593fd10_36 5000, check_57b87593fd10_36 20000, check_57b87593fd10_36 20001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第三十八条　违反本条例第十六条第一款、第二款规定的，由卫生健康行政主管部门责令改正，并处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_57b87593fd10_38 := inBand 5000 20000
theorem rule_57b87593fd10_38 (fen : Nat) :
    check_57b87593fd10_38 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_57b87593fd10_38 4999, check_57b87593fd10_38 5000, check_57b87593fd10_38 20000, check_57b87593fd10_38 20001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第三十九条　违反本条例第十七条第一款规定的，城区范围内由城市管理综合行政执法部门责令改正，并处五百元以上二千元以下罚款；城区范围外由自然资源行政执法部门或县级人民政府确定的其他行政主管部门责令改正，并处五百元以上二千元以下罚款。
违反本条例第十七条第二款规定的，由城市管理综合行政执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
违反本条例第十七条第三款规定的，由城市管理综合行政执法部门责令改正，并处五十元以上二百元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_57b87593fd10_39 := inBand 50000 2000000
theorem rule_57b87593fd10_39 (fen : Nat) :
    check_57b87593fd10_39 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_57b87593fd10_39 49999, check_57b87593fd10_39 50000, check_57b87593fd10_39 2000000, check_57b87593fd10_39 2000001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第四十一条　违反本条例第十九条第一款规定的，由城乡规划主管部门依照相关规定进行处理。
违反本条例第十九条第二款、第三款规定的，由城市管理综合行政执法部门责令改正，拒不改正的，处五百元以上二千元以下罚款，并强制拆除，费用由违法责任人承担。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_57b87593fd10_41 := inBand 50000 200000
theorem rule_57b87593fd10_41 (fen : Nat) :
    check_57b87593fd10_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_57b87593fd10_41 49999, check_57b87593fd10_41 50000, check_57b87593fd10_41 200000, check_57b87593fd10_41 200001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第四十二条　违反本条例第二十条第一款规定的，由城市管理综合行政执法部门责令改正，并处五十元以上二百元以下罚款。
违反本条例第二十条第二款规定的，由城市管理综合行政执法部门责令改正，并处二百元以上五百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_57b87593fd10_42 := inBand 5000 20000
theorem rule_57b87593fd10_42 (fen : Nat) :
    check_57b87593fd10_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_57b87593fd10_42 4999, check_57b87593fd10_42 5000, check_57b87593fd10_42 20000, check_57b87593fd10_42 20001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第四十三条　违反本条例第二十一条规定的，由城市管理综合行政执法部门予以警告，并责令改正或者限期清理；拒不改正或者清理的，对单位处一千元以上五千元以下罚款，对个人处五十元以上二百元以下罚款，可以代为清理，清理费用由违法行为人承担。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_57b87593fd10_43 := inBand 100000 500000
theorem rule_57b87593fd10_43 (fen : Nat) :
    check_57b87593fd10_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_57b87593fd10_43 99999, check_57b87593fd10_43 100000, check_57b87593fd10_43 500000, check_57b87593fd10_43 500001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第四十六条　违反本条例第二十四条规定的，由城市管理综合行政执法部门责令改正，拒不改正的，处二百元以上五百元以下罚款。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_57b87593fd10_46 := inBand 20000 50000
theorem rule_57b87593fd10_46 (fen : Nat) :
    check_57b87593fd10_46 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_57b87593fd10_46 19999, check_57b87593fd10_46 20000, check_57b87593fd10_46 50000, check_57b87593fd10_46 50001) =
    (false, true, true, false) := by decide

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文
第四十八条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_57b87593fd10_48 := reached 20200101
theorem rule_57b87593fd10_48 (d : Nat) (h : check_57b87593fd10_48 d) (later : Nat) (le : d ≤ later) :
    check_57b87593fd10_48 later := reached_later h le
example : ¬ check_57b87593fd10_48 20191231 ∧ check_57b87593fd10_48 20200101 := by
  unfold check_57b87593fd10_48 reached
  decide

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文
第二十一条　本条例自2023年10月1日起施行。
施行日 · 「本条例自2023年10月1日起施行。」
-/
def check_f015a54d8ddb_21 := reached 20231001
theorem rule_f015a54d8ddb_21 (d : Nat) (h : check_f015a54d8ddb_21 d) (later : Nat) (le : d ≤ later) :
    check_f015a54d8ddb_21 later := reached_later h le
example : ¬ check_f015a54d8ddb_21 20230930 ∧ check_f015a54d8ddb_21 20231001 := by
  unfold check_f015a54d8ddb_21 reached
  decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第三十一条　违反本条例第二十一条第一款规定，禁煤区内燃煤电厂、集中供热站和原料用煤单位使用的锅炉单台出力或窑炉生产工艺不符合国家和地方规定标准或政策要求的，由生态环境主管部门组织拆除燃煤锅炉，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_dd849316cd96_31 := inBand 2000000 20000000
theorem rule_dd849316cd96_31 (fen : Nat) :
    check_dd849316cd96_31 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dd849316cd96_31 1999999, check_dd849316cd96_31 2000000, check_dd849316cd96_31 20000000, check_dd849316cd96_31 20000001) =
    (false, true, true, false) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第三十二条　违反本条例第二十一条第二款规定，在禁煤区内新建、扩建燃用高污染燃料的设施，或者未按照规定停止燃用高污染燃料的，由生态环境主管部门没收燃用高污染燃料的设施，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_dd849316cd96_32 := inBand 2000000 20000000
theorem rule_dd849316cd96_32 (fen : Nat) :
    check_dd849316cd96_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dd849316cd96_32 1999999, check_dd849316cd96_32 2000000, check_dd849316cd96_32 20000000, check_dd849316cd96_32 20000001) =
    (false, true, true, false) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第三十三条　违反本条例第二十一条第三款规定，生产、进口、销售或者使用不符合规定标准或者要求的锅炉，由市场
监督管理部门、生态环境主管部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_dd849316cd96_33 := inBand 2000000 20000000
theorem rule_dd849316cd96_33 (fen : Nat) :
    check_dd849316cd96_33 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_dd849316cd96_33 1999999, check_dd849316cd96_33 2000000, check_dd849316cd96_33 20000000, check_dd849316cd96_33 20000001) =
    (false, true, true, false) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第三十四条　违反本条例第二十三条规定，运输煤炭及其制品的车辆未使用封闭货厢或者采用其他方式封盖严密的，由市、县（市、区）人民政府确定的监督管理部门责令改正，处二千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
罚款区间 · 「二千元以上二万元以下的罚款」
-/
def check_dd849316cd96_34 := inBand 200000 2000000
theorem rule_dd849316cd96_34 (fen : Nat) :
    check_dd849316cd96_34 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_dd849316cd96_34 199999, check_dd849316cd96_34 200000, check_dd849316cd96_34 2000000, check_dd849316cd96_34 2000001) =
    (false, true, true, false) := by decide

/- 《晋中市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd
原文
第三十七条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_dd849316cd96_37 := reached 20190101
theorem rule_dd849316cd96_37 (d : Nat) (h : check_dd849316cd96_37 d) (later : Nat) (le : d ≤ later) :
    check_dd849316cd96_37 later := reached_later h le
example : ¬ check_dd849316cd96_37 20181231 ∧ check_dd849316cd96_37 20190101 := by
  unfold check_dd849316cd96_37 reached
  decide

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文
第二十九条　违反本条例规定，在已实行生活垃圾分类管理的区域，未在指定投放点的收集容器分类投放生活垃圾的，由市、县（市、区）人民政府环境卫生主管部门责令改正；情节严重的，对单位处五万元以上五十万元以下的罚款，对个人处五十元以上二百元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_9dc24a9dc065_29 := inBand 5000000 50000000
theorem rule_9dc24a9dc065_29 (fen : Nat) :
    check_9dc24a9dc065_29 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_9dc24a9dc065_29 4999999, check_9dc24a9dc065_29 5000000, check_9dc24a9dc065_29 50000000, check_9dc24a9dc065_29 50000001) =
    (false, true, true, false) := by decide

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文
第三十三条　本条例自2025年7月1日起施行。
施行日 · 「本条例自2025年7月1日起施行。」
-/
def check_9dc24a9dc065_33 := reached 20250701
theorem rule_9dc24a9dc065_33 (d : Nat) (h : check_9dc24a9dc065_33 d) (later : Nat) (le : d ≤ later) :
    check_9dc24a9dc065_33 later := reached_later h le
example : ¬ check_9dc24a9dc065_33 20250630 ∧ check_9dc24a9dc065_33 20250701 := by
  unfold check_9dc24a9dc065_33 reached
  decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第十二条　公安机关交通管理部门对符合规定条件且材料齐全的，予以注册登记，并在三个工作日内发放电动自行车证、号牌；对提交的材料不齐全的，应当一次性告知需要补充的材料；对不符合规定条件的，不予注册登记并书面说明理由。
工作日数余量 · 「三个工作日内」
-/
def check_3bd5ade0056f_12 := remaining .workday 3
theorem rule_3bd5ade0056f_12 (used : Nat) :
    (∃ r : Int, check_3bd5ade0056f_12 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_3bd5ade0056f_12 .workday 2, check_3bd5ade0056f_12 .workday 3, check_3bd5ade0056f_12 .workday 4, check_3bd5ade0056f_12 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第十九条　驾驶电动自行车上道路行驶，不得有下列行为：
（一）逆向行驶、超速行驶；
（二）在高架桥、城市快速路行驶；
（三）违反限制通行、禁止通行等交通管制规定；
（四）醉酒驾驶；
（五）以手持方式使用通讯工具，双手离把、手中持物等妨碍安全驾驶的行为；
（六）牵引、攀扶车辆或者被其他车辆牵引；
（七）扶身并行、互相追逐或者曲折竞驶；
（八）牵引动物；
（九）驾驶拼装、加装、改装的电动自行车；
（十）故意遮挡、污损号牌，套用、挪用、伪造、变造或者使用伪造、变造的电动自行车证、号牌；
（十一）法律、法规禁止的其他行为。
禁止行为 · 「驾驶电动自行车上道路行驶，不得有下列行为：」
-/
def check_3bd5ade0056f_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11
theorem rule_3bd5ade0056f_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 : Bool) :
    check_3bd5ade0056f_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false := by
  simp [check_3bd5ade0056f_19, and_assoc]
example : (check_3bd5ade0056f_19 false false false false false false false false false false false, check_3bd5ade0056f_19 false false false false false false false false false false true, check_3bd5ade0056f_19 true false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第二十二条　电动自行车所有人和使用人不得有下列行为：
（一）在建筑物的公共门厅、共用走道、疏散通道、安全出口、楼梯间等影响逃生和灭火救援的公共区域停放电动自行车或者为其充电；
（二）违反安全用电要求私拉电线和插座为电动自行车、蓄电池充电；
（三）携带电动自行车、蓄电池进入载人电梯；
（四）法律、法规禁止的其他行为。
禁止行为 · 「电动自行车所有人和使用人不得有下列行为：」
-/
def check_3bd5ade0056f_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3bd5ade0056f_22 (x1 x2 x3 x4 : Bool) :
    check_3bd5ade0056f_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3bd5ade0056f_22, and_assoc]
example : (check_3bd5ade0056f_22 false false false false, check_3bd5ade0056f_22 false false false true, check_3bd5ade0056f_22 true false false false) =
    (false, true, true) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第二十五条　违反本条例规定，电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处二十元罚款：
（一）没有佩戴安全头盔的；
（二）电动自行车未按照规定安装号牌的。
任一情形 · 「违反本条例规定，电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处二十元罚款：」
-/
def check_3bd5ade0056f_25 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3bd5ade0056f_25 (x1 x2 : Bool) :
    check_3bd5ade0056f_25 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3bd5ade0056f_25]
example : (check_3bd5ade0056f_25 false false, check_3bd5ade0056f_25 false true, check_3bd5ade0056f_25 true false) =
    (false, true, true) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第二十六条　违反本条例规定，电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处三十元罚款：
（一）不在非机动车道内行驶或者在没有非机动车道的道路上不靠车行道右侧行驶的；
（二）驾驶未依法办理注册登记的电动自行车上道路行驶的；
（三）故意遮挡、污损号牌的。
任一情形 · 「违反本条例规定，电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处三十元罚款：」
-/
def check_3bd5ade0056f_26 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_3bd5ade0056f_26 (x1 x2 x3 : Bool) :
    check_3bd5ade0056f_26 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_3bd5ade0056f_26, and_assoc]
example : (check_3bd5ade0056f_26 false false false, check_3bd5ade0056f_26 false false true, check_3bd5ade0056f_26 true false false) =
    (false, true, true) := by decide

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文
第二十七条　违反本条例规定，电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处五十元罚款：
（一）在高架桥或者城市快速路上行驶的；
（二）驾驶拼装、改装、加装电动自行车的。
任一情形 · 「违反本条例规定，电动自行车驾驶人有下列情形之一的，由公安机关交通管理部门处五十元罚款：」
-/
def check_3bd5ade0056f_27 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_3bd5ade0056f_27 (x1 x2 : Bool) :
    check_3bd5ade0056f_27 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_3bd5ade0056f_27]
example : (check_3bd5ade0056f_27 false false, check_3bd5ade0056f_27 false true, check_3bd5ade0056f_27 true false) =
    (false, true, true) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第十四条　电梯安装、改造、重大修理过程，应当经电梯检验机构按照安全技术规范进行监督检验。
电梯安装、改造、重大修理竣工后，安装、改造、重大修理的施工单位应当在监督检验合格后三十日内，将制造资料、安装资料、制造单位校验调试报告、监督检验报告等技术资料和文件移交使用单位并办理书面交接手续，使用单位应当将其存入电梯安全技术档案。
电梯交付使用前，建设单位或者安装、改造、重大修理的施工单位应当采取有效措施防止其他单位或者个人使用电梯。
日数余量 · 「三十日内」
-/
def check_8d97717d95e4_14 := remaining .day 30
theorem rule_8d97717d95e4_14 (used : Nat) :
    (∃ r : Int, check_8d97717d95e4_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8d97717d95e4_14 .day 29, check_8d97717d95e4_14 .day 30, check_8d97717d95e4_14 .day 31, check_8d97717d95e4_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第十九条　电梯拟停用时间超过一年的，使用单位应当自停用之日起设置停用标志，采取有效保护措施，并在三十日内书面告知登记机关。
重新启用前，使用单位应当通知电梯维护保养单位进行全面检查和维护保养，并到登记机关办理启用手续；停用一年以上的，还应当按照定期检验的有关要求进行检验，经检验合格后方可办理启用手续。
日数余量 · 「三十日内」
-/
def check_8d97717d95e4_19 := remaining .day 30
theorem rule_8d97717d95e4_19 (used : Nat) :
    (∃ r : Int, check_8d97717d95e4_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_8d97717d95e4_19 .day 29, check_8d97717d95e4_19 .day 30, check_8d97717d95e4_19 .day 31, check_8d97717d95e4_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第二十二条　电梯的维护保养应当由电梯制造单位或者依法取得许可的安装、改造、修理单位进行。
电梯维护保养单位首次开展维护保养业务前，应当告知所在地县（市、区）人民政府市场监督管理部门；相关信息发生变更的，应当在变更之日起十五日内告知变更事项。
日数余量 · 「十五日内」
-/
def check_8d97717d95e4_22 := remaining .day 15
theorem rule_8d97717d95e4_22 (used : Nat) :
    (∃ r : Int, check_8d97717d95e4_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_8d97717d95e4_22 .day 14, check_8d97717d95e4_22 .day 15, check_8d97717d95e4_22 .day 16, check_8d97717d95e4_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第三十八条　违反本条例规定，建设单位、物业服务企业未移交电梯安全技术档案的，由市、县（市、区）人民政府住房和城乡建设主管部门责令限期改正；逾期未移交的，对建设单位、物业服务企业予以通报，并处一万元以上十万元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_8d97717d95e4_38 := inBand 1000000 10000000
theorem rule_8d97717d95e4_38 (fen : Nat) :
    check_8d97717d95e4_38 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_8d97717d95e4_38 999999, check_8d97717d95e4_38 1000000, check_8d97717d95e4_38 10000000, check_8d97717d95e4_38 10000001) =
    (false, true, true, false) := by decide

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文
第四十条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_8d97717d95e4_40 := reached 20240101
theorem rule_8d97717d95e4_40 (d : Nat) (h : check_8d97717d95e4_40 d) (later : Nat) (le : d ≤ later) :
    check_8d97717d95e4_40 later := reached_later h le
example : ¬ check_8d97717d95e4_40 20231231 ∧ check_8d97717d95e4_40 20240101 := by
  unfold check_8d97717d95e4_40 reached
  decide

/- 《晋中市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476
原文
第十七条　对未经许可举办焰火晚会以及其他大型焰火燃放活动，或者焰火晚会以及其他大型焰火燃放活动燃放作业单位和作业人员违反焰火燃放安全规程、燃放作业方案进行燃放作业的，由公安部门责令停止燃放，对责任单位处一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_e9fe932e6b89_17 := inBand 1000000 5000000
theorem rule_e9fe932e6b89_17 (fen : Nat) :
    check_e9fe932e6b89_17 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_e9fe932e6b89_17 999999, check_e9fe932e6b89_17 1000000, check_e9fe932e6b89_17 5000000, check_e9fe932e6b89_17 5000001) =
    (false, true, true, false) := by decide

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文
第十四条　集中式饮用水水源准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建增加排污量的建设项目；
（三）建设易溶性、有毒有害废弃物暂存和转运站；
（四）从事采砂、毁林开荒、非更新砍伐水源林活动；
（五）倾倒或者填埋有毒、有害废弃物；
（六）向水域倾倒生活垃圾、粪便以及其他废弃物；
（七）在水域中清洗装贮过油类或者有毒有害污染物的车辆和器具；
（八）使用剧毒和高残留农药；
（九）使用炸药、毒品捕杀鱼类；
（十）法律、法规禁止的其他行为。
禁止行为 · 「集中式饮用水水源准保护区内禁止下列行为：」
-/
def check_a0f77e9bab36_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_a0f77e9bab36_14 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_a0f77e9bab36_14 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_a0f77e9bab36_14, and_assoc]
example : (check_a0f77e9bab36_14 false false false false false false false false false false, check_a0f77e9bab36_14 false false false false false false false false false true, check_a0f77e9bab36_14 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《晋中市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e
原文
第三十条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_a0f77e9bab36_30 := reached 20250101
theorem rule_a0f77e9bab36_30 (d : Nat) (h : check_a0f77e9bab36_30 d) (later : Nat) (le : d ≤ later) :
    check_a0f77e9bab36_30 later := reached_later h le
example : ¬ check_a0f77e9bab36_30 20241231 ∧ check_a0f77e9bab36_30 20250101 := by
  unfold check_a0f77e9bab36_30 reached
  decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第十三条　餐厨废弃物收集、运输单位应当符合下列条件：
（一）具备法人资格；
（二）配备分类收集功能的全密闭专用收集容器，具有防臭味扩散、防抛洒、防滴漏功能的专用运输车辆；
（三）具有相应的技术、质量、安全和监测管理制度；
（四）具有固定的办公场所及作业机械、设备、车辆停放场所；
（五）法律、法规规定的其他条件。
全部条件 · 「餐厨废弃物收集、运输单位应当符合下列条件：」
-/
def check_ec05bfbecb8b_13 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_ec05bfbecb8b_13 (x1 x2 x3 x4 x5 : Bool) :
    check_ec05bfbecb8b_13 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_ec05bfbecb8b_13, and_assoc]
example : (check_ec05bfbecb8b_13 true true true true true, check_ec05bfbecb8b_13 true true true true false, check_ec05bfbecb8b_13 false true true true true) =
    (true, false, false) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第十五条　餐厨废弃物处理单位应当符合下列条件：
（一）具备法人资格；
（二）配备符合国家、省有关餐厨废弃物处理的规定和技术规范要求的设施、设备；
（三）有相应数量的环境工程、机械、监测等专业技术人员；
（四）建立相应的工艺、设备、环保、财务、安全、计量等方面的管理制度；
（五）建立可行的餐厨废弃物处理过程中产生的废水、废气、废渣的处理技术方案和达标排放方案，并按照规定安装使用在线监控设施设备；
（六）法律、法规规定的其他条件。
全部条件 · 「餐厨废弃物处理单位应当符合下列条件：」
-/
def check_ec05bfbecb8b_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_ec05bfbecb8b_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ec05bfbecb8b_15 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_ec05bfbecb8b_15, and_assoc]
example : (check_ec05bfbecb8b_15 true true true true true true, check_ec05bfbecb8b_15 true true true true true false, check_ec05bfbecb8b_15 false true true true true true) =
    (true, false, false) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第二十五条　违反本条例规定，餐厨废弃物产生单位有下列情形之一的，由市容环境卫生行政执法部门责令停止违法行为，限期改正，并可处以罚款：
（一）不使用或者不按规定使用处理单位提供的专用收集容器的，处以一千元以上五千元以下罚款；
（二）将餐厨废弃物与非餐厨废弃物混合投放的，处以一千元以上一万元以下罚款；
（三）将餐厨废弃物直接排入城市排水管网或者乱泼乱倒油水混合物的，处以一千元以上一万元以下罚款；
（四）未将餐厨废弃物交给取得服务许可单位的，处以一千元以上一万元以下罚款；
（五）未执行餐厨废弃物台账和联单制度的，处以一千元以上五千元以下罚款；
（六）将未经无害化处理的餐厨废弃物交由畜禽养殖企业或者个人作为畜禽饲料的，处以一千元以上五千元以下罚款。
任一情形 · 「违反本条例规定，餐厨废弃物产生单位有下列情形之一的，由市容环境卫生行政执法部门责令停止违法行为，限期改正，并可处以罚款：」
-/
def check_ec05bfbecb8b_25 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ec05bfbecb8b_25 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ec05bfbecb8b_25 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ec05bfbecb8b_25, and_assoc]
example : (check_ec05bfbecb8b_25 false false false false false false, check_ec05bfbecb8b_25 false false false false false true, check_ec05bfbecb8b_25 true false false false false false) =
    (false, true, true) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第二十六条　违反本条例规定，餐厨废弃物收集、运输单位有下列情形之一的，由市容环境卫生行政执法部门责令停止违法行为，限期改正，并可处以罚款：
（一）未按照协议约定的时间和频次收运餐厨废弃物的，处以两千元以上两万元以下罚款；
（二）在运输过程中有滴漏撒落行为的，处以一千元以上一万元以下罚款；
（三）未将废弃油脂与其他餐厨废弃物分类收集、运输的，处以两千元以上两万元以下罚款；
（四）行驶、装卸计量系统未正常运行的，处以二百元以上一千元以下罚款；
（五）未按规定建立餐厨废弃物收集、运输台账，或者未制定突发事件应急预案的，未向市容环境卫生管理部门报送相关数据的，处以二千元以上一万元以下罚款；
（六）未经批准擅自停业、歇业的，处以一万元以上五万元以下罚款，造成损失的，依法承担赔偿责任。
任一情形 · 「违反本条例规定，餐厨废弃物收集、运输单位有下列情形之一的，由市容环境卫生行政执法部门责令停止违法行为，限期改正，并可处以罚款：」
-/
def check_ec05bfbecb8b_26 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ec05bfbecb8b_26 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ec05bfbecb8b_26 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ec05bfbecb8b_26, and_assoc]
example : (check_ec05bfbecb8b_26 false false false false false false, check_ec05bfbecb8b_26 false false false false false true, check_ec05bfbecb8b_26 true false false false false false) =
    (false, true, true) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第二十七条　违反本条例规定，餐厨废弃物处理单位有下列情形之一的，由市容环境卫生行政执法部门责令停止违法行为，限期改正，并可处以罚款：
（一）未按照协议约定的时间和频次接收运输单位运送的餐厨废弃物的，或者未按照相关技术标准处理餐厨废弃物的，处以五千元以上三万元以下罚款；
（二）未按规定建立餐厨废弃物处理台账的，或者未向市容环境卫生管理部门报送相关数据的，或者未制定突发事件应急预案的，处以两千元以上一万元以下罚款；
（三）未经批准擅自停业、歇业的，处以五万元以上十万元以下罚款，造成损失的，依法承担赔偿责任。
任一情形 · 「违反本条例规定，餐厨废弃物处理单位有下列情形之一的，由市容环境卫生行政执法部门责令停止违法行为，限期改正，并可处以罚款：」
-/
def check_ec05bfbecb8b_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ec05bfbecb8b_27 (x1 x2 x3 : Bool) :
    check_ec05bfbecb8b_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ec05bfbecb8b_27, and_assoc]
example : (check_ec05bfbecb8b_27 false false false, check_ec05bfbecb8b_27 false false true, check_ec05bfbecb8b_27 true false false) =
    (false, true, true) := by decide

/- 《晋中市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a
原文
第三十一条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_ec05bfbecb8b_31 := reached 20190101
theorem rule_ec05bfbecb8b_31 (d : Nat) (h : check_ec05bfbecb8b_31 d) (later : Nat) (le : d ≤ later) :
    check_ec05bfbecb8b_31 later := reached_later h le
example : ¬ check_ec05bfbecb8b_31 20181231 ∧ check_ec05bfbecb8b_31 20190101 := by
  unfold check_ec05bfbecb8b_31 reached
  decide

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
原文
第八条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_855b6cf2819d_8 := reached 20260101
theorem rule_855b6cf2819d_8 (d : Nat) (h : check_855b6cf2819d_8 d) (later : Nat) (le : d ≤ later) :
    check_855b6cf2819d_8 later := reached_later h le
example : ¬ check_855b6cf2819d_8 20251231 ∧ check_855b6cf2819d_8 20260101 := by
  unfold check_855b6cf2819d_8 reached
  decide

end LocalLaw.Supplement
