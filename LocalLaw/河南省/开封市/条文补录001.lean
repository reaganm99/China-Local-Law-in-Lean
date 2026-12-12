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

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第二十九条　历史建筑经有相应资质的鉴定单位鉴定为危房确需翻建的，应当按照原地、原结构、原高度、原外观的要求编制建设方案，与原历史建筑风貌保持一致。
历史建筑确需翻建的，所有人、使用人、管理人应当向市住房和城乡建设主管部门提出书面申请。市住房和城乡建设主管部门接到当事人申请后，应当组织开封市历史文化名城保护专家委员会进行论证，并在受理之日起二十日内作出是否批准的决定。
日数余量 · 「二十日内」
-/
def check_fdace2a45291_29 := remaining .day 20
theorem rule_fdace2a45291_29 (used : Nat) :
    (∃ r : Int, check_fdace2a45291_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_fdace2a45291_29 .day 19, check_fdace2a45291_29 .day 20, check_fdace2a45291_29 .day 21, check_fdace2a45291_29 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第三十七条　在开封古城保护范围内，禁止下列行为：
（一）擅自新建、扩建、改建各类违反开封古城保护要求的建（构）筑物和其他设施；
（二）新建建筑超出高度、体量等控制指标，或者不符合建筑风格、外观形象和色彩等要求；
（三）破坏、污染或者擅自挖掘、填埋、占用古城河湖水系；破坏与河湖水系配套的水利设施和沿岸景观设施；
（四）损坏历史建筑或者擅自拆除、迁移历史建筑；
（五）损毁或者擅自设置、移动、涂改历史建筑保护标志牌；
（六）破坏纳入保护名录的非文物保护单位的名人故居、有价值的工业遗存、门楼、古桥、古井、古石刻、牌坊、纪念性设施；
（七）擅自取消现有街巷道路；擅自挖掘、拓宽、裁弯取直街巷、道路，擅自挖掘地下空间；
（八）破坏或者擅自占用地下遗址、遗迹；
（九）砍伐、刻画、擅自迁移古树名木；
（十）损坏或者擅自拆除各级文物保护单位、尚未核定公布为文物保护单位的不可移动文物；在文物上涂污、刻划、乱搭乱建或者擅自移动、拆除其保护标志；
（十一）新建建（构）筑物危及文物保护单位、尚未核定公布为文物保护单位的不可移动文物、历史建筑或者其他受保护的建（构）筑物、古遗址的安全和利用；
（十二）其他涉及开封古城保护的违法行为。
禁止行为 · 「在开封古城保护范围内，禁止下列行为：」
-/
def check_fdace2a45291_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_fdace2a45291_37 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_fdace2a45291_37 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_fdace2a45291_37, and_assoc]
example : (check_fdace2a45291_37 false false false false false false false false false false false false, check_fdace2a45291_37 false false false false false false false false false false false true, check_fdace2a45291_37 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第四十三条　违反本条例第三十七条第一项规定，擅自新建、扩建、改建各类违反保护要求的建（构）筑物和其他设施的，由市自然资源和规划部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处五万元以上十万元以下的罚款，对个人并处一万元以上五万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_fdace2a45291_43 := inBand 5000000 10000000
theorem rule_fdace2a45291_43 (fen : Nat) :
    check_fdace2a45291_43 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_fdace2a45291_43 4999999, check_fdace2a45291_43 5000000, check_fdace2a45291_43 10000000, check_fdace2a45291_43 10000001) =
    (false, true, true, false) := by decide

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第四十四条　违反本条例第三十七条第四项规定，损坏历史建筑或者擅自拆除、迁移历史建筑的，由市人民政府确定的部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；逾期不恢复原状或者不采取其他补救措施的，可以指定有能力的单位代为恢复原状或者采取其他补救措施，所需费用由违法者承担；造成严重后果的，对单位并处二十万元以上五十万元以下的罚款，对个人并处十万元以上二十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「二十万元以上五十万元以下的罚款」
-/
def check_fdace2a45291_44 := inBand 20000000 50000000
theorem rule_fdace2a45291_44 (fen : Nat) :
    check_fdace2a45291_44 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000 :=
  offset_iff 20000000 50000000 fen (by decide)
example : (check_fdace2a45291_44 19999999, check_fdace2a45291_44 20000000, check_fdace2a45291_44 50000000, check_fdace2a45291_44 50000001) =
    (false, true, true, false) := by decide

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文
第四十六条　违反本条例第三十七条第七项规定，擅自取消现有街巷道路，擅自挖掘、拓宽、裁弯取直街巷、道路，擅自挖掘地下空间的，由市自然资源和规划部门责令其限期恢复原状或者采取其他补救措施；逾期不恢复原状或者不采取其他补救措施，造成严重后果的，对单位处以五十万元以上一百万元以下的罚款，对个人处以五万元以上十万元以下的罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_fdace2a45291_46 := inBand 50000000 100000000
theorem rule_fdace2a45291_46 (fen : Nat) :
    check_fdace2a45291_46 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_fdace2a45291_46 49999999, check_fdace2a45291_46 50000000, check_fdace2a45291_46 100000000, check_fdace2a45291_46 100000001) =
    (false, true, true, false) := by decide

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文
第三十六条　违反本条例第十九条规定，有下列行为之一的，由市、县（区）城市综合执法部门责令停止建设、限期拆除，逾期不拆除的，由本级人民政府责成有关部门强制拆除：
（一）毗邻现有中小学校、幼儿园或者中小学校、幼儿园预留用地新建、改建、扩建建筑物、构筑物和其他设施，影响中小学校、幼儿园规划建设实施的；
（二）擅自在中小学校、幼儿园围墙上倚建建筑物、构筑物及其他设施的。
任一情形 · 「违反本条例第十九条规定，有下列行为之一的，由市、县（区）城市综合执法部门责令停止建设、限期拆除，逾期不拆除的，由本级人民政府责成有关部门强制拆除：」
-/
def check_07ae270b0e0c_36 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_07ae270b0e0c_36 (x1 x2 : Bool) :
    check_07ae270b0e0c_36 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_07ae270b0e0c_36]
example : (check_07ae270b0e0c_36 false false, check_07ae270b0e0c_36 false true, check_07ae270b0e0c_36 true false) =
    (false, true, true) := by decide

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文
第三十七条　违反本条例第二十五条规定，建设单位未在住宅建设项目施工现场和房屋销售现场，公示配建中小学校、幼儿园的办学性质、规模和标准、计划开工和计划竣工日期等信息的，由市、县（区）城市综合执法部门责令限期改正，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_07ae270b0e0c_37 := inBand 500000 2000000
theorem rule_07ae270b0e0c_37 (fen : Nat) :
    check_07ae270b0e0c_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_07ae270b0e0c_37 499999, check_07ae270b0e0c_37 500000, check_07ae270b0e0c_37 2000000, check_07ae270b0e0c_37 2000001) =
    (false, true, true, false) := by decide

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文
第三十八条　违反本条例第十二条规定，建设单位擅自将预留的中小学校、幼儿园建设用地挪作他用的，或者违反本条例第二十四条、第二十八条规定，未按照建设项目的土地出让合同补充协议配建和移交中小学校、幼儿园的，由市、县资源规划主管部门责令交还土地，并处非法占用土地每平方米十元以上三十元以下罚款。
罚款区间 · 「十元以上三十元以下罚款」
-/
def check_07ae270b0e0c_38 := inBand 1000 3000
theorem rule_07ae270b0e0c_38 (fen : Nat) :
    check_07ae270b0e0c_38 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 2000 :=
  offset_iff 1000 3000 fen (by decide)
example : (check_07ae270b0e0c_38 999, check_07ae270b0e0c_38 1000, check_07ae270b0e0c_38 3000, check_07ae270b0e0c_38 3001) =
    (false, true, true, false) := by decide

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文
第四十条　本条例自2020年1月1日起施行。
施行日 · 「本条例自2020年1月1日起施行。」
-/
def check_07ae270b0e0c_40 := reached 20200101
theorem rule_07ae270b0e0c_40 (d : Nat) (h : check_07ae270b0e0c_40 d) (later : Nat) (le : d ≤ later) :
    check_07ae270b0e0c_40 later := reached_later h le
example : ¬ check_07ae270b0e0c_40 20191231 ∧ check_07ae270b0e0c_40 20200101 := by
  unfold check_07ae270b0e0c_40 reached
  decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第七条　对违反本条例规定的行为，任何单位和个人均有权投诉、举报。
公安机关、城市管理部门建立停车管理投诉、举报制度，依法处理投诉、举报事项，并于三十日内向投诉人、举报人反馈处理结果。
日数余量 · 「三十日内」
-/
def check_222aa06450e5_7 := remaining .day 30
theorem rule_222aa06450e5_7 (used : Nat) :
    (∃ r : Int, check_222aa06450e5_7 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_222aa06450e5_7 .day 29, check_222aa06450e5_7 .day 30, check_222aa06450e5_7 .day 31, check_222aa06450e5_7 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第四十一条　违反本条例第三十一条规定，未在规定时间内向公安机关办理停车场备案的，或者违反本条例第三十三条第三项规定，经营性公共停车场未接驳机动车停车管理服务平台的，由公安机关责令限期改正；逾期未改正的，处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_222aa06450e5_41 := inBand 500000 1000000
theorem rule_222aa06450e5_41 (fen : Nat) :
    check_222aa06450e5_41 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_222aa06450e5_41 499999, check_222aa06450e5_41 500000, check_222aa06450e5_41 1000000, check_222aa06450e5_41 1000001) =
    (false, true, true, false) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第四十二条　违反本条例第三十四条第三项规定，违规占用无障碍停车泊位、电动汽车专用充电泊位的，由公安机关责令立即改正；拒不改正的，处一百元罚款。
违反本条例第三十四条第六项规定，在免费公共停车场或者道路停车免费泊位持续停车超过规定时间的，责令立即改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_222aa06450e5_42 := inBand 5000 20000
theorem rule_222aa06450e5_42 (fen : Nat) :
    check_222aa06450e5_42 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_222aa06450e5_42 4999, check_222aa06450e5_42 5000, check_222aa06450e5_42 20000, check_222aa06450e5_42 20001) =
    (false, true, true, false) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第四十三条　违反本条例第三十五条第三项规定，擅自占用道路或者利用其他公共场地收取机动车停车费的，由公安机关责令停止违法行为，没收违法所得；拒不改正的，处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_222aa06450e5_43 := inBand 20000 200000
theorem rule_222aa06450e5_43 (fen : Nat) :
    check_222aa06450e5_43 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_222aa06450e5_43 19999, check_222aa06450e5_43 20000, check_222aa06450e5_43 200000, check_222aa06450e5_43 200001) =
    (false, true, true, false) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第四十四条　违反本条例第三十六条第一款规定，停放非机动车影响市容环境的，由城市管理部门责令立即改正；拒不改正的，处二十元罚款；情节严重的，处二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_222aa06450e5_44 := inBand 2000 5000
theorem rule_222aa06450e5_44 (fen : Nat) :
    check_222aa06450e5_44 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_222aa06450e5_44 1999, check_222aa06450e5_44 2000, check_222aa06450e5_44 5000, check_222aa06450e5_44 5001) =
    (false, true, true, false) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第四十五条　违反本条例第三十八条规定，互联网租赁非机动车经营者未及时清理违法停放车辆的，由公安机关或者城市管理部门责令立即改正；拒不改正的，对经营者处五千元以上一万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_222aa06450e5_45 := inBand 500000 1000000
theorem rule_222aa06450e5_45 (fen : Nat) :
    check_222aa06450e5_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_222aa06450e5_45 499999, check_222aa06450e5_45 500000, check_222aa06450e5_45 1000000, check_222aa06450e5_45 1000001) =
    (false, true, true, false) := by decide

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文
第四十八条　本条例自2025年1月1日起施行。
施行日 · 「本条例自2025年1月1日起施行。」
-/
def check_222aa06450e5_48 := reached 20250101
theorem rule_222aa06450e5_48 (d : Nat) (h : check_222aa06450e5_48 d) (later : Nat) (le : d ≤ later) :
    check_222aa06450e5_48 later := reached_later h le
example : ¬ check_222aa06450e5_48 20241231 ∧ check_222aa06450e5_48 20250101 := by
  unfold check_222aa06450e5_48 reached
  decide

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文
第三十九条　违反本条例第十六条第三款规定的，由城市供水行政主管部门责令恢复原状或者赔偿损失，可以处二百元以上二千元以下罚款。
罚款区间 · 「二百元以上二千元以下罚款」
-/
def check_d585e90fe0a9_39 := inBand 20000 200000
theorem rule_d585e90fe0a9_39 (fen : Nat) :
    check_d585e90fe0a9_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_d585e90fe0a9_39 19999, check_d585e90fe0a9_39 20000, check_d585e90fe0a9_39 200000, check_d585e90fe0a9_39 200001) =
    (false, true, true, false) := by decide

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文
第四十二条　本条例自2024年7月1日起施行。
施行日 · 「本条例自2024年7月1日起施行。」
-/
def check_d585e90fe0a9_42 := reached 20240701
theorem rule_d585e90fe0a9_42 (d : Nat) (h : check_d585e90fe0a9_42 d) (later : Nat) (le : d ≤ later) :
    check_d585e90fe0a9_42 later := reached_later h le
example : ¬ check_d585e90fe0a9_42 20240630 ∧ check_d585e90fe0a9_42 20240701 := by
  unfold check_d585e90fe0a9_42 reached
  decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文
第三十五条　禁止下列破坏城市公共环境卫生的行为：
（一）随地吐痰、便溺，乱扔果皮（核）、纸屑、烟头、玻璃瓶（渣）、饮料罐、口香糖、包装袋（盒）等废弃物；
（二）宠物携带者未及时清除犬类等宠物在公共场所产生的排泄物；
（三）从建（构）筑物或者车辆内向外泼水、抛掷废弃物；
（四）乱倒污水、污油、粪污及乱扔动物尸体等废弃物；
（五）在城市道路、广场等公共场所和环卫设施内焚烧枝叶、垃圾。
禁止行为 · 「禁止下列破坏城市公共环境卫生的行为：」
-/
def check_9c5f62fb3172_35 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9c5f62fb3172_35 (x1 x2 x3 x4 x5 : Bool) :
    check_9c5f62fb3172_35 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9c5f62fb3172_35, and_assoc]
example : (check_9c5f62fb3172_35 false false false false false, check_9c5f62fb3172_35 false false false false true, check_9c5f62fb3172_35 true false false false false) =
    (false, true, true) := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文
第三十七条　违反本条例规定，有下列行为之一的，责令改正；逾期不改正的，按照下列规定处罚：
（一）违反第十一条第二款、第十八条规定的，处二十元以上二百元以下罚款；
（二）违反第十四条第一款、第二款，第二十条、第二十四条第二款规定的，处二百元以上一千元以下罚款；违反第十四条第三款规定，超出划定的范围和规定的时间从事经营活动的，处一百元以上五百元以下罚款；
（三）违反第十五条第二款、第十七条、第十九条第二款、第二十四条第一款规定的，处五百元以上二千元以下罚款；
（四）违反第二十六条规定，未按照建设规划及设计方案配套建设环境卫生设施的，处三千元以上三万元以下罚款；
（五）违反第二十七条规定，擅自关闭、闲置或者拆除生活垃圾处理设施、场所的，由环境卫生主管部门责令改正，没收违法所得，对单位处十万元以上一百万元以下罚款；擅自关闭、闲置或者拆除其他环境卫生设施的，处三千元以上一万元以下罚款；造成损失的，依法承担赔偿责任；
（六）违反第三十三条第三款规定的，处二千元以上二万元以下罚款，拒不改正的，车辆不得上道路行驶；
（七）违反第三十五条第一项、第二项规定的，对个人处一百元以上一千元以下罚款；
（八）违反第三十五条第三项规定从车辆内向外泼水、抛掷废弃物的，对个人处一百元以上一千元以下罚款。
罚款区间 · 「二十元以上二百元以下罚款」
-/
def check_9c5f62fb3172_37 := inBand 2000 20000
theorem rule_9c5f62fb3172_37 (fen : Nat) :
    check_9c5f62fb3172_37 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 18000 :=
  offset_iff 2000 20000 fen (by decide)
example : (check_9c5f62fb3172_37 1999, check_9c5f62fb3172_37 2000, check_9c5f62fb3172_37 20000, check_9c5f62fb3172_37 20001) =
    (false, true, true, false) := by decide

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文
第三十八条　违反第十三条第一款、第三款规定的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处一千元以上一万元以下罚款；违反第四款规定的，责令其停止违法行为，限期清理、拆除或者采取其他补救措施，并可处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_9c5f62fb3172_38 := inBand 100000 1000000
theorem rule_9c5f62fb3172_38 (fen : Nat) :
    check_9c5f62fb3172_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_9c5f62fb3172_38 99999, check_9c5f62fb3172_38 100000, check_9c5f62fb3172_38 1000000, check_9c5f62fb3172_38 1000001) =
    (false, true, true, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第二十二条　城市绿化工程竣工后，建设单位应当依法组织验收，并在验收合格之日起十五日内，将绿化工程竣工验收资料报市、县城市绿化行政主管部门备案。
政府投资的城市绿化工程竣工后，城市绿化行政主管部门应当按照管理权限组织验收。验收合格后，方可投入使用。
城市居住区绿化工程验收合格后，建设单位应当制作绿地平面图标牌，在显著位置进行永久公示。
日数余量 · 「十五日内」
-/
def check_025ff1eca78b_22 := remaining .day 15
theorem rule_025ff1eca78b_22 (used : Nat) :
    (∃ r : Int, check_025ff1eca78b_22 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_025ff1eca78b_22 .day 14, check_025ff1eca78b_22 .day 15, check_025ff1eca78b_22 .day 16, check_025ff1eca78b_22 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第三十一条　任何单位和个人不得擅自砍伐、移植城市绿化树木。确需砍伐、移植的，应当向市、县城市绿化行政主管部门提出申请。经批准砍伐的，申请人应当对树木所有权人进行补偿，并按照伐一补三的原则补植树木。补植的树木胸径应当大于八厘米。拆除绿化设施的，应当按照定额标准给予补偿。
消防、通信、市政、供电、供水、供气、供热等单位因抢险、处置突发事故等紧急情况需砍伐、扶正城市树木的，可以先行处理，并及时通知管理单位和市、县（区）城市绿化行政主管部门；在险情消除后十日内，应当到市、县（区）城市绿化行政主管部门备案。
因交通、生产等事故损坏花草树木和绿化设施的，应当恢复原状或者依法赔偿损失。
日数余量 · 「十日内」
-/
def check_025ff1eca78b_31 := remaining .day 10
theorem rule_025ff1eca78b_31 (used : Nat) :
    (∃ r : Int, check_025ff1eca78b_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_025ff1eca78b_31 .day 9, check_025ff1eca78b_31 .day 10, check_025ff1eca78b_31 .day 11, check_025ff1eca78b_31 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第三十七条　新建居住区、新建单位违反本条例第十二条第一款第四、五项和第二款规定，绿地率未达到规划设计标准的，责令限期改正；逾期未改正的，按照少建面积对建设单位处以每平方米一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_025ff1eca78b_37 := inBand 1000000 5000000
theorem rule_025ff1eca78b_37 (fen : Nat) :
    check_025ff1eca78b_37 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_025ff1eca78b_37 999999, check_025ff1eca78b_37 1000000, check_025ff1eca78b_37 5000000, check_025ff1eca78b_37 5000001) =
    (false, true, true, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第四十条　违反本条例第二十二条第三款规定，建设单位未按要求对绿地平面图进行公示的，责令限期改正；逾期未改正的，处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_025ff1eca78b_40 := inBand 200000 1000000
theorem rule_025ff1eca78b_40 (fen : Nat) :
    check_025ff1eca78b_40 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_025ff1eca78b_40 199999, check_025ff1eca78b_40 200000, check_025ff1eca78b_40 1000000, check_025ff1eca78b_40 1000001) =
    (false, true, true, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第四十一条　违反本条例第二十九条规定，擅自占用城市绿地的，责令恢复绿地原状，并处以每平方米一千元以上五千元以下罚款；临时占用城市绿地期满后，未按照规定期限恢复绿地的，从逾期之日起，处以每日每平方米五十元以上一百元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_025ff1eca78b_41 := inBand 100000 500000
theorem rule_025ff1eca78b_41 (fen : Nat) :
    check_025ff1eca78b_41 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_025ff1eca78b_41 99999, check_025ff1eca78b_41 100000, check_025ff1eca78b_41 500000, check_025ff1eca78b_41 500001) =
    (false, true, true, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第四十二条　违反本条例第三十条规定，对不服从公共绿地管理单位管理的商业、服务摊点，给予警告，并可处以一百元以上五百元以下罚款；情节严重的，可以提请工商行政管理部门依法吊销营业执照。
罚款区间 · 「一百元以上五百元以下罚款」
-/
def check_025ff1eca78b_42 := inBand 10000 50000
theorem rule_025ff1eca78b_42 (fen : Nat) :
    check_025ff1eca78b_42 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 40000 :=
  offset_iff 10000 50000 fen (by decide)
example : (check_025ff1eca78b_42 9999, check_025ff1eca78b_42 10000, check_025ff1eca78b_42 50000, check_025ff1eca78b_42 50001) =
    (false, true, true, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第四十三条　违反本条例第三十一条第一款规定，擅自砍伐、移植城市绿化树木的，处以每株一千元以上一万元以下罚款。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_025ff1eca78b_43 := inBand 100000 1000000
theorem rule_025ff1eca78b_43 (fen : Nat) :
    check_025ff1eca78b_43 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_025ff1eca78b_43 99999, check_025ff1eca78b_43 100000, check_025ff1eca78b_43 1000000, check_025ff1eca78b_43 1000001) =
    (false, true, true, false) := by decide

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文
第四十五条　违反本条例第三十五条规定的，视情节轻重给予警告、责令停止违法行为、限期改正，并按照下列规定罚款：
（一）违反第一项规定，擅自采摘花果的，处以五十元以上二百元以下罚款；
（二）违反第二项规定，在城市绿地内倾倒垃圾、污水，堆放杂物，取土，停放车辆的，处以一百元以上一千元以下罚款；
（三）违反第三项规定，填封树坑、在树上钉钉、刻划、拴铁丝、敷设灯具的，处以一百元以上五百元以下罚款；
（四）违反第四项规定，在城市绿地内擅自搭建建筑物、构筑物的，处以二千元以上一万元以下罚款；
（五）违反第五项规定，剥刮树皮，挖掘、损毁花木、绿篱、草坪的，处以二百元以上二千元以下罚款；
（六）违反第六项规定，损坏树木支架、栏杆、花坛、座椅、建筑小品、给排水等绿化设施的，处以该绿化设施价值一倍以上三倍以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_025ff1eca78b_45 := inBand 5000 20000
theorem rule_025ff1eca78b_45 (fen : Nat) :
    check_025ff1eca78b_45 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_025ff1eca78b_45 4999, check_025ff1eca78b_45 5000, check_025ff1eca78b_45 20000, check_025ff1eca78b_45 20001) =
    (false, true, true, false) := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第二十一条　在城市饮用水地下水源准保护区内禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；
（二）改建建设项目增加排污量；
（三）向水体排放污染物超过国家或者地方规定的水污染物排放标准，或者超过重点水污染物排放总量控制指标；
（四）法律、法规规定的其他污染水体的行为。
禁止行为 · 「在城市饮用水地下水源准保护区内禁止下列行为：」
-/
def check_bf13622f74fc_21 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_bf13622f74fc_21 (x1 x2 x3 x4 : Bool) :
    check_bf13622f74fc_21 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_bf13622f74fc_21, and_assoc]
example : (check_bf13622f74fc_21 false false false false, check_bf13622f74fc_21 false false false true, check_bf13622f74fc_21 true false false false) =
    (false, true, true) := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第三十四条　违反本条例第十六条规定，在城市饮用水水源保护区内设置排污口的，由所在区人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款，责令限制生产、停产整治。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_bf13622f74fc_34 := inBand 10000000 50000000
theorem rule_bf13622f74fc_34 (fen : Nat) :
    check_bf13622f74fc_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bf13622f74fc_34 9999999, check_bf13622f74fc_34 10000000, check_bf13622f74fc_34 50000000, check_bf13622f74fc_34 50000001) =
    (false, true, true, false) := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第三十五条　违反本条例第二十一条规定，按下列规定处罚：
（一）新建、扩建对水体污染严重的建设项目或者改建建设项目增加排污量的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）向水体排放污染物超过国家或者地方规定的水污染物排放标准，或者超过重点水污染物排放总量控制指标的，由生态环境主管部门责令改正，处十万元以上一百万元以下的罚款，可以责令限制生产、停产整治；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_bf13622f74fc_35 := inBand 10000000 50000000
theorem rule_bf13622f74fc_35 (fen : Nat) :
    check_bf13622f74fc_35 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bf13622f74fc_35 9999999, check_bf13622f74fc_35 10000000, check_bf13622f74fc_35 50000000, check_bf13622f74fc_35 50000001) =
    (false, true, true, false) := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第三十六条　违反本条例第二十二条规定，按下列规定处罚：
（一）新建、改建、扩建排放污染物的建设项目，建设畜禽养殖场，设置装卸垃圾、危险化学品、煤炭、矿砂、水泥、粪污、油渍和有毒物品的码头的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）经营有污染物排放的餐饮、住宿和娱乐场所的，由生态环境主管部门责令停业，处一万元以上五万元以下罚款；
（三）使用农药和对人体有害的鱼药的，由农业农村、林业等有关部门依照有关法律、法规的规定予以处罚。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_bf13622f74fc_36 := inBand 10000000 50000000
theorem rule_bf13622f74fc_36 (fen : Nat) :
    check_bf13622f74fc_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bf13622f74fc_36 9999999, check_bf13622f74fc_36 10000000, check_bf13622f74fc_36 50000000, check_bf13622f74fc_36 50000001) =
    (false, true, true, false) := by decide

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文
第三十七条　违反本条例第二十三条规定，按下列规定处罚：
（一）新建、改建、扩建与供水设施和保护水源无关的建设项目的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）从事网箱养殖、畜禽养殖、开挖池塘、餐饮经营，或者单位组织旅游、游泳、垂钓、捕捞、野炊、水上训练活动的，由生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；个人旅游、游泳、垂钓、捕捞、野炊的，由生态环境主管部门责令停止违法行为，并可以处一百元以上五百元以下罚款；
（三）排放污水、废液，倾倒、堆放、填埋建筑垃圾、生活垃圾、粪污等废弃物的，由生态环境主管部门责令停止违法行为，采取治理措施，消除污染，处十万元以上一百万元以下罚款，可以责令采取限制生产、停产整治等措施，拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（四）修建厕所、粪坑的，由所在区城市管理部门责令停止违法行为，处一千元以上五千元以下罚款；
（五）截流取水的，由所在区城市管理部门责令停止违法行为，处一千元以上五千元以下罚款；
（六）使用爆炸性、毒害性物质捕杀水生动物的，由公安机关依据有关法律、法规的规定予以处罚。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_bf13622f74fc_37 := inBand 10000000 50000000
theorem rule_bf13622f74fc_37 (fen : Nat) :
    check_bf13622f74fc_37 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_bf13622f74fc_37 9999999, check_bf13622f74fc_37 10000000, check_bf13622f74fc_37 50000000, check_bf13622f74fc_37 50000001) =
    (false, true, true, false) := by decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文
第三十八条　违反本条例第十四条第一项、第二项、第四项至第八项和第十五条、第十六条、第十七条、第十八条、第十九条规定的，由住房城乡建设、城市管理、交通运输、水行政等部门按照各自职责责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治。被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c89daa6b24a1_38 := inBand 2000000 10000000
theorem rule_c89daa6b24a1_38 (fen : Nat) :
    check_c89daa6b24a1_38 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c89daa6b24a1_38 1999999, check_c89daa6b24a1_38 2000000, check_c89daa6b24a1_38 10000000, check_c89daa6b24a1_38 10000001) =
    (false, true, true, false) := by decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文
第三十九条　违反本条例第二十二条规定的，由市、县（区）人民政府确定的监督管理部门责令改正，处二千元以上二万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def check_c89daa6b24a1_39 := inBand 200000 2000000
theorem rule_c89daa6b24a1_39 (fen : Nat) :
    check_c89daa6b24a1_39 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_c89daa6b24a1_39 199999, check_c89daa6b24a1_39 200000, check_c89daa6b24a1_39 2000000, check_c89daa6b24a1_39 2000001) =
    (false, true, true, false) := by decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文
第四十条　违反本条例第二十四条、第二十五条规定的，由生态环境、城市管理等部门按照各自职责责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c89daa6b24a1_40 := inBand 1000000 10000000
theorem rule_c89daa6b24a1_40 (fen : Nat) :
    check_c89daa6b24a1_40 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c89daa6b24a1_40 999999, check_c89daa6b24a1_40 1000000, check_c89daa6b24a1_40 10000000, check_c89daa6b24a1_40 10000001) =
    (false, true, true, false) := by decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文
第四十二条　违反本条例第二十八条规定的，由生态环境主管部门按照各自职责责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停业整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_c89daa6b24a1_42 := inBand 2000000 20000000
theorem rule_c89daa6b24a1_42 (fen : Nat) :
    check_c89daa6b24a1_42 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c89daa6b24a1_42 1999999, check_c89daa6b24a1_42 2000000, check_c89daa6b24a1_42 20000000, check_c89daa6b24a1_42 20000001) =
    (false, true, true, false) := by decide

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文
第四十四条　违反本条例第三十四条第二款规定的，由生态环境、住房城乡建设、城市管理、交通运输、水行政等部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令限制生产、停产整治，并公告相关生态环境信息。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_c89daa6b24a1_44 := inBand 2000000 20000000
theorem rule_c89daa6b24a1_44 (fen : Nat) :
    check_c89daa6b24a1_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_c89daa6b24a1_44 1999999, check_c89daa6b24a1_44 2000000, check_c89daa6b24a1_44 20000000, check_c89daa6b24a1_44 20000001) =
    (false, true, true, false) := by decide

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文
第三十条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_5f2e532f03ce_30 := reached 20251001
theorem rule_5f2e532f03ce_30 (d : Nat) (h : check_5f2e532f03ce_30 d) (later : Nat) (le : d ≤ later) :
    check_5f2e532f03ce_30 later := reached_later h le
example : ¬ check_5f2e532f03ce_30 20250930 ∧ check_5f2e532f03ce_30 20251001 := by
  unfold check_5f2e532f03ce_30 reached
  decide

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文
第二十七条　在工程建设和生产活动中，任何单位或者个人发现文物，应当保护现场，立即报告当地文物行政主管部门，不得哄抢、私分、藏匿或者损毁文物。文物行政主管部门接到报告后，应当在十二小时内赶赴现场，并在七日内提出处理意见。接到哄抢、私分或者损毁文物报告的文物行政主管部门或者公安机关应当立即赶到现场进行处理。
日数余量 · 「七日内」
-/
def check_fa2ed1f8c149_27 := remaining .day 7
theorem rule_fa2ed1f8c149_27 (used : Nat) :
    (∃ r : Int, check_fa2ed1f8c149_27 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_fa2ed1f8c149_27 .day 6, check_fa2ed1f8c149_27 .day 7, check_fa2ed1f8c149_27 .day 8, check_fa2ed1f8c149_27 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文
第三十条　违反本条例第十五条规定,在文物保护单位的建设控制地带内进行工程建设，其工程设计方案未经文物行政主管部门同意、报城乡规划部门批准，修建的建筑物或者构筑物的形式、高度、体量、色调等与文物保护单位的历史风貌和周边环境不相协调的，由违法行为发生地县级以上人民政府文物行政主管部门责令改正，造成严重后果的，处五万元以上五十万元以下罚款；情节严重的，由原发证机关吊销资质证书。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_fa2ed1f8c149_30 := inBand 5000000 50000000
theorem rule_fa2ed1f8c149_30 (fen : Nat) :
    check_fa2ed1f8c149_30 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_fa2ed1f8c149_30 4999999, check_fa2ed1f8c149_30 5000000, check_fa2ed1f8c149_30 50000000, check_fa2ed1f8c149_30 50000001) =
    (false, true, true, false) := by decide

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文
第三十一条　违反本条例第二十二条第一款、第二十三条规定，收藏文物的单位未按照国家有关规定配备防火、防盗、防自然损坏的设施，国有文物收藏单位将馆藏文物赠与、出租或者出售给其他单位、个人的，由违法行为发生地县级以上人民政府文物行政主管部门责令改正，可以并处五千元以上二万元以下罚款，有违法所得的，没收违法所得，对负有责任的主管人员和其他直接责任人员是国家工作人员的，依法给予处分。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_fa2ed1f8c149_31 := inBand 500000 2000000
theorem rule_fa2ed1f8c149_31 (fen : Nat) :
    check_fa2ed1f8c149_31 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_fa2ed1f8c149_31 499999, check_fa2ed1f8c149_31 500000, check_fa2ed1f8c149_31 2000000, check_fa2ed1f8c149_31 2000001) =
    (false, true, true, false) := by decide

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文
第三十二条　违反本条例第二十七条规定，在工程建设和生产活动中，哄抢、私分、藏匿或者损毁文物的，由违法行为发生地县级以上人民政府文物行政主管部门会同公安机关追缴文物；情节严重的，处以一万元以上五万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_fa2ed1f8c149_32 := inBand 1000000 5000000
theorem rule_fa2ed1f8c149_32 (fen : Nat) :
    check_fa2ed1f8c149_32 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_fa2ed1f8c149_32 999999, check_fa2ed1f8c149_32 1000000, check_fa2ed1f8c149_32 5000000, check_fa2ed1f8c149_32 5000001) =
    (false, true, true, false) := by decide

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文
第三十四条　本条例自2019年1月1日起施行。
施行日 · 「本条例自2019年1月1日起施行。」
-/
def check_fa2ed1f8c149_34 := reached 20190101
theorem rule_fa2ed1f8c149_34 (d : Nat) (h : check_fa2ed1f8c149_34 d) (later : Nat) (le : d ≤ later) :
    check_fa2ed1f8c149_34 later := reached_later h le
example : ¬ check_fa2ed1f8c149_34 20181231 ∧ check_fa2ed1f8c149_34 20190101 := by
  unfold check_fa2ed1f8c149_34 reached
  decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第二十六条　在堤防和护堤地内，禁止下列行为：
（一）在堤身种植农作物、铲草、放牧、晒粮等；
（二）建房、开渠、打井、挖窖、葬坟、建窑；
（三）开采地下资源、进行考古发掘、堆放非防汛物料、开展集市贸易活动；
（四）其他危害堤防和护堤地安全的行为。
禁止行为 · 「在堤防和护堤地内，禁止下列行为：」
-/
def check_f8defeea56dd_26 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_f8defeea56dd_26 (x1 x2 x3 x4 : Bool) :
    check_f8defeea56dd_26 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_f8defeea56dd_26, and_assoc]
example : (check_f8defeea56dd_26 false false false false, check_f8defeea56dd_26 false false false true, check_f8defeea56dd_26 true false false false) =
    (false, true, true) := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第四十条　违反本条例第十七条第二款规定，擅自移动、损毁河湖管理范围或者堤防安全保护区保护标志的，由市、县（区）水行政主管部门责令改正、恢复原状；拒不改正或者拒不恢复原状的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_f8defeea56dd_40 := inBand 50000 500000
theorem rule_f8defeea56dd_40 (fen : Nat) :
    check_f8defeea56dd_40 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_f8defeea56dd_40 49999, check_f8defeea56dd_40 50000, check_f8defeea56dd_40 500000, check_f8defeea56dd_40 500001) =
    (false, true, true, false) := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第四十一条　违反本条例第二十三条规定，在河湖管理范围内进行相关活动未经有管辖权的水行政主管部门批准的，由市、县（区）水行政主管部门责令纠正违法行为、采取补救措施，并处一万元以上五万元以下的罚款，没收非法所得。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f8defeea56dd_41 := inBand 1000000 5000000
theorem rule_f8defeea56dd_41 (fen : Nat) :
    check_f8defeea56dd_41 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f8defeea56dd_41 999999, check_f8defeea56dd_41 1000000, check_f8defeea56dd_41 5000000, check_f8defeea56dd_41 5000001) =
    (false, true, true, false) := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第四十三条　违反本条例第二十五条规定的下列行为，由市、县（区）水行政主管部门责令停止违法行为，采取补救措施，并按照下列规定予以处罚：
（一）修建围堤、阻水渠道、阻水道路的，限期恢复原状，并处一万元以上十万元以下的罚款；
（二）种植高秆农作物、芦苇、荻柴、杞柳和树木的，限期清除；逾期不清除的，每亩处二百元以上二千元以下的罚款，但罚款总额最高不超过五万元；
（三）设置拦河渔具的，限期拆除；逾期不拆除的，处五百元以上五千元以下的罚款；
（四）侵占或者破坏堤防、护岸、闸坝等水工程建筑物和防汛工程、水文监测、河岸地质监测、通信等设施的，责令赔偿损失，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上十万元以下的罚款」
-/
def check_f8defeea56dd_43 := inBand 1000000 10000000
theorem rule_f8defeea56dd_43 (fen : Nat) :
    check_f8defeea56dd_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_f8defeea56dd_43 999999, check_f8defeea56dd_43 1000000, check_f8defeea56dd_43 10000000, check_f8defeea56dd_43 10000001) =
    (false, true, true, false) := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第四十四条　违反本条例第二十六条规定的，由市、县（区）水行政主管部门责令停止违法行为，采取补救措施，并按照下列规定予以处罚：
（一）在堤身种植农作物、铲草、放牧、晒粮的，可以处二百元以上二千元以下的罚款；
（二）建房、开渠、打井、挖窖、葬坟、建窑的，处一万元以上十万元以下的罚款；
（三）开采地下资源、进行考古发掘、堆放非防汛物料、开展集市贸易活动的，处一万元以上十万元以下的罚款。
罚款区间 · 「二百元以上二千元以下的罚款」
-/
def check_f8defeea56dd_44 := inBand 20000 200000
theorem rule_f8defeea56dd_44 (fen : Nat) :
    check_f8defeea56dd_44 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000 :=
  offset_iff 20000 200000 fen (by decide)
example : (check_f8defeea56dd_44 19999, check_f8defeea56dd_44 20000, check_f8defeea56dd_44 200000, check_f8defeea56dd_44 200001) =
    (false, true, true, false) := by decide

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文
第四十五条　违反本条例第二十七条规定，在堤防安全保护区内取土、挖坑、打井、建窑、葬坟、钻探、爆破、挖筑鱼塘、开渠等危害堤防安全活动的，由市、县（区）水行政主管部门责令纠正违法行为、赔偿损失、采取补救措施，并处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_f8defeea56dd_45 := inBand 1000000 5000000
theorem rule_f8defeea56dd_45 (fen : Nat) :
    check_f8defeea56dd_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_f8defeea56dd_45 999999, check_f8defeea56dd_45 1000000, check_f8defeea56dd_45 5000000, check_f8defeea56dd_45 5000001) =
    (false, true, true, false) := by decide

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文
第二十四条　本条例自2023年8月1日起施行。
施行日 · 「本条例自2023年8月1日起施行。」
-/
def check_572b128e372c_24 := reached 20230801
theorem rule_572b128e372c_24 (d : Nat) (h : check_572b128e372c_24 d) (later : Nat) (le : d ≤ later) :
    check_572b128e372c_24 later := reached_later h le
example : ¬ check_572b128e372c_24 20230731 ∧ check_572b128e372c_24 20230801 := by
  unfold check_572b128e372c_24 reached
  decide

end LocalLaw.Supplement
