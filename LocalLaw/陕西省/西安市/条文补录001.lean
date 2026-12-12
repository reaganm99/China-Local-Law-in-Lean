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

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第七十六条　违反本条例第四十九条第一项规定，在历史建筑上刻划、涂污的，由资源规划主管部门责令恢复原状或者采取其他补救措施，处五十元罚款。
违反本条例第四十九条第三项规定，拆卸、转让、损毁历史建筑的构件的，由资源规划主管部门责令停止违法行为、限期恢复原状或者采取其他补救措施；有违法所得的，没收违法所得；造成严重后果的，对单位并处五万元以上十万元以下罚款，对个人并处一万元以上五万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_d27836e9ba4b_76 := inBand 5000000 10000000
theorem rule_d27836e9ba4b_76 (fen : Nat) :
    check_d27836e9ba4b_76 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_d27836e9ba4b_76 4999999, check_d27836e9ba4b_76 5000000, check_d27836e9ba4b_76 10000000, check_d27836e9ba4b_76 10000001) =
    (false, true, true, false) := by decide

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第七十七条　违反本条例第五十九条第三款规定，擅自设置、移动、涂改或者损毁保护标志的，由资源规划主管部门责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_d27836e9ba4b_77 := inBand 1000000 5000000
theorem rule_d27836e9ba4b_77 (fen : Nat) :
    check_d27836e9ba4b_77 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_d27836e9ba4b_77 999999, check_d27836e9ba4b_77 1000000, check_d27836e9ba4b_77 5000000, check_d27836e9ba4b_77 5000001) =
    (false, true, true, false) := by decide

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文
第八十二条　本条例自2026年3月1日起施行。
施行日 · 「本条例自2026年3月1日起施行。」
-/
def check_d27836e9ba4b_82 := reached 20260301
theorem rule_d27836e9ba4b_82 (d : Nat) (h : check_d27836e9ba4b_82 d) (later : Nat) (le : d ≤ later) :
    check_d27836e9ba4b_82 later := reached_later h le
example : ¬ check_d27836e9ba4b_82 20260228 ∧ check_d27836e9ba4b_82 20260301 := by
  unfold check_d27836e9ba4b_82 reached
  decide

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文
第十条　保护范围内禁止下列行为：
（一）在城墙和城墙保护标志上刻划、涂画、张贴；
（二）擅自在护城河内捕鱼、钓鱼；
（三）排放污水、堆放垃圾；
（四）打桩、取砖、取土、凿孔；
（五）存储易燃、易爆等危险物品；
（六）架设、安装与保护城墙无关的设施、设备；
（七）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（八）其他可能损害城墙安全的行为。
禁止行为 · 「保护范围内禁止下列行为：」
-/
def check_277ff1d04d15_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_277ff1d04d15_10 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_277ff1d04d15_10 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_277ff1d04d15_10, and_assoc]
example : (check_277ff1d04d15_10 false false false false false false false false, check_277ff1d04d15_10 false false false false false false false true, check_277ff1d04d15_10 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文
第二十五条　违反本条例规定有下列行为之一的，由西安城墙管理机构给予处罚；构成犯罪的，依法追究刑事责任：
（一）违反本条例第十条第一项、第二项规定的，给予警告，并处五十元以上二百元以下罚款；
（二）违反本条例第十条第三项规定的，责令限期改正或者恢复原状，并处二百元以上一千元以下罚款；
（三）违反本条例第十条第四项规定的，责令限期改正或者恢复原状，并处五百元以上一千元以下罚款；
（四）违反本条例第十条第六项、第七项规定的，责令改正，造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_277ff1d04d15_25 := inBand 5000 20000
theorem rule_277ff1d04d15_25 (fen : Nat) :
    check_277ff1d04d15_25 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_277ff1d04d15_25 4999, check_277ff1d04d15_25 5000, check_277ff1d04d15_25 20000, check_277ff1d04d15_25 20001) =
    (false, true, true, false) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文
第二十六条　一般不可移动文物的保护管理责任人发生变更时，保护管理责任人应当在十个工作日内到与其签订文物保护责任书的文物行政部门或者开发区管理委员会办理保护管理责任转移手续。
工作日数余量 · 「十个工作日内」
-/
def check_01dfc3440344_26 := remaining .workday 10
theorem rule_01dfc3440344_26 (used : Nat) :
    (∃ r : Int, check_01dfc3440344_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_01dfc3440344_26 .workday 9, check_01dfc3440344_26 .workday 10, check_01dfc3440344_26 .workday 11, check_01dfc3440344_26 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文
第三十五条　转让的土地未做过考古调查、勘探的，在进行建设工程前，建设单位应当报市文物行政部门，并依法委托从事考古发掘的单位在建设工程范围内进行考古调查、勘探。
考古调查、勘探工作结束后，从事考古发掘的单位应当如实向建设单位出具考古调查、勘探报告。市文物行政部门应当在接到建设单位提交的考古调查、勘探报告后三十个工作日内，出具考古勘探意见书。资源规划主管部门根据考古勘探意见书办理审批手续。
考古调查、勘探、发掘，所需费用由建设单位列入建设工程预算。
工作日数余量 · 「三十个工作日内」
-/
def check_01dfc3440344_35 := remaining .workday 30
theorem rule_01dfc3440344_35 (used : Nat) :
    (∃ r : Int, check_01dfc3440344_35 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .workday 30 used
example : (check_01dfc3440344_35 .workday 29, check_01dfc3440344_35 .workday 30, check_01dfc3440344_35 .workday 31, check_01dfc3440344_35 .day 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文
第三十六条　建设单位、施工单位在施工过程中发现不可移动文物的，应当立即停工、采取保护措施并报告文物行政部门或者开发区管理委员会。监理单位在监理过程中，发现施工单位未依法保护不可移动文物仍继续施工的，应当及时制止并报告文物行政部门或者开发区管理委员会。
文物行政部门、开发区管理委员会接到报告后，应当及时到达现场，并在七日内提出处理意见。
日数余量 · 「七日内」
-/
def check_01dfc3440344_36 := remaining .day 7
theorem rule_01dfc3440344_36 (used : Nat) :
    (∃ r : Int, check_01dfc3440344_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_01dfc3440344_36 .day 6, check_01dfc3440344_36 .day 7, check_01dfc3440344_36 .day 8, check_01dfc3440344_36 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文
第五十一条　违反本条例第二十七条规定，擅自迁移、拆除一般不可移动文物的，由区县文物行政部门或者开发区管理委员会责令改正，造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_01dfc3440344_51 := inBand 5000000 50000000
theorem rule_01dfc3440344_51 (fen : Nat) :
    check_01dfc3440344_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_01dfc3440344_51 4999999, check_01dfc3440344_51 5000000, check_01dfc3440344_51 50000000, check_01dfc3440344_51 50000001) =
    (false, true, true, false) := by decide

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文
第五十二条　违反本条例第二十九条规定，未经批准擅自修缮一般不可移动文物，明显改变文物原状的，由区县文物行政部门或者开发区管理委员会责令改正，造成严重后果的，处五万元以上五十万元以下罚款。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_01dfc3440344_52 := inBand 5000000 50000000
theorem rule_01dfc3440344_52 (fen : Nat) :
    check_01dfc3440344_52 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_01dfc3440344_52 4999999, check_01dfc3440344_52 5000000, check_01dfc3440344_52 50000000, check_01dfc3440344_52 50000001) =
    (false, true, true, false) := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第十六条　有下列情形之一造成的学生伤害事故，学校应当依法承担相应的伤害事故责任：
（一）学校的校舍、场地、其他公共设施以及学校提供给学生使用的学具、教育教学和生活设施、设备，不符合安全标准或者有明显不安全因素的；
（二）学校的安全保卫、消防、设施设备管理等安全管理制度有明显疏漏，或者管理混乱，存在重大安全隐患，而未及时采取措施的；
（三）学校向学生提供的药品、食品、饮用水等不符合国家或者行业的有关标准、要求的；
（四）学校组织学生参加教育教学活动或者校外活动，未对学生进行相应的安全教育，并未在可预见的范围内采取必要的安全措施的；
（五）学校知道教职员工患有不适宜担任教育教学工作的疾病，但未采取必要措施的；
（六）学校违反有关规定，组织或者安排学生从事不宜参加的劳动、体育运动或者其他活动的；
（七）学生有特异体质或者特定疾病，不适宜参加某种教育教学活动，学校知道或者应当知道，但未给予必要照顾的；
（八）学生在校期间突发疾病或者受到伤害，学校发现，但未根据实际情况及时采取相应措施的；
（九）学校教职员工体罚或者变相体罚学生，或者在履行职责过程中违反工作要求、操作规程、职业道德或者其他有关规定的；
（十）学校教职员工发现学生行为具有危险性，但未进行必要的管理、告诫或者制止的；
（十一）学校发现或者知道学生擅自离校等与学生人身安全直接相关的信息，未及时告知学生父母或者其他监护人的；
（十二）学校有未依法履行职责的其他情形的。
任一情形 · 「有下列情形之一造成的学生伤害事故，学校应当依法承担相应的伤害事故责任：」
-/
def check_143a44566586_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_143a44566586_16 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_143a44566586_16 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_143a44566586_16, and_assoc]
example : (check_143a44566586_16 false false false false false false false false false false false false, check_143a44566586_16 false false false false false false false false false false false true, check_143a44566586_16 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第十七条　有下列情形之一造成的学生伤害事故，学校行为有过错的，应当承担相应的伤害事故责任：
（一）学生自行上学、放学、返校、离校途中发生的；
（二）学生自行外出或者擅自离校期间发生的；
（三）在放学后、节假日或者假期等学校工作时间以外，学生自行滞留学校或者自行到校发生的；
（四）学生自杀、自伤的；
（五）在对抗性或者具有风险性的体育竞赛活动中发生意外伤害的。
任一情形 · 「有下列情形之一造成的学生伤害事故，学校行为有过错的，应当承担相应的伤害事故责任：」
-/
def check_143a44566586_17 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_143a44566586_17 (x1 x2 x3 x4 x5 : Bool) :
    check_143a44566586_17 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_143a44566586_17, and_assoc]
example : (check_143a44566586_17 false false false false false, check_143a44566586_17 false false false false true, check_143a44566586_17 true false false false false) =
    (false, true, true) := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第十八条　有下列情形之一造成的学生伤害事故，学校已履行了相应职责，行为并无不当的，无法律责任：
（一）地震、雷击、风灾、洪水等不可抗力造成的；
（二）来自学校外部的突发性、偶发性侵害造成的；
（三）学生有特异体质、特定疾病或者异常心理状态，学校不知道或者难于知道的；
（四）学生在学校突发疾病，学校已根据实际情况采取了相应的紧急救护措施的；
（五）其他在学校管理职责范围外发生的。
任一情形 · 「有下列情形之一造成的学生伤害事故，学校已履行了相应职责，行为并无不当的，无法律责任：」
-/
def check_143a44566586_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_143a44566586_18 (x1 x2 x3 x4 x5 : Bool) :
    check_143a44566586_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_143a44566586_18, and_assoc]
example : (check_143a44566586_18 false false false false false, check_143a44566586_18 false false false false true, check_143a44566586_18 true false false false false) =
    (false, true, true) := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第十九条　有下列情形之一造成的学生伤害事故，学生或者其监护人应当依法承担相应的伤害事故责任：
（一）学生违反法律法规的规定，违反社会公共行为准则，违反学校的规章制度或者纪律，实施按其年龄和认知能力应当知道具有危险或者可能危及他人的行为的；
（二）学生行为具有危险性，学校、教师已经告诫、纠正，但学生不听劝阻、拒不改正的；
（三）学生或者其监护人知道学生有特异体质，或者患有特定疾病，但未告知学校的；
（四）学生的身体状况、行为、情绪等有异常情况，监护人知道或者已被学校告知，但未履行相应监护职责的；
（五）学生或者其监护人有其他过错的。
任一情形 · 「有下列情形之一造成的学生伤害事故，学生或者其监护人应当依法承担相应的伤害事故责任：」
-/
def check_143a44566586_19 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_143a44566586_19 (x1 x2 x3 x4 x5 : Bool) :
    check_143a44566586_19 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_143a44566586_19, and_assoc]
example : (check_143a44566586_19 false false false false false, check_143a44566586_19 false false false false true, check_143a44566586_19 true false false false false) =
    (false, true, true) := by decide

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文
第二十四条　教育行政部门收到调解申请，应当指定专门人员进行调解，并在受理申请之日起六十日内完成调解。
在调解期限内，当事人达成一致意见的，应当签订调解协议书；调解不成，或者当事人提起诉讼，人民法院已经受理的，应当终止调解。调解结束或者终止，教育行政部门应当书面通知当事人。
日数余量 · 「六十日内」
-/
def check_143a44566586_24 := remaining .day 60
theorem rule_143a44566586_24 (used : Nat) :
    (∃ r : Int, check_143a44566586_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_143a44566586_24 .day 59, check_143a44566586_24 .day 60, check_143a44566586_24 .day 61, check_143a44566586_24 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文
第三十六条　企业与职工一方均可以提出平等协商要求。平等协商的提出方应当向另一方提出协商意向书。收到协商意向书的一方，应当在十五日内与提出方进行平等协商。
日数余量 · 「十五日内」
-/
def check_fbb1087d55a0_36 := remaining .day 15
theorem rule_fbb1087d55a0_36 (used : Nat) :
    (∃ r : Int, check_fbb1087d55a0_36 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_fbb1087d55a0_36 .day 14, check_fbb1087d55a0_36 .day 15, check_fbb1087d55a0_36 .day 16, check_fbb1087d55a0_36 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文
第三十五条　举办会展活动的场所应当具备下列条件：
（一）符合国家安全标准和规定；
（二）疏散通道、安全出口、消防车通道、应急广播、应急照明和疏散指示标志等符合有关法律法规、技术标准的规定；
（三）配置视频监控、防盗报警和出入安全检查系统；
（四）法律、法规规定的其他条件。
全部条件 · 「举办会展活动的场所应当具备下列条件：」
-/
def check_e3e6db7db8c6_35 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_e3e6db7db8c6_35 (x1 x2 x3 x4 : Bool) :
    check_e3e6db7db8c6_35 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_e3e6db7db8c6_35, and_assoc]
example : (check_e3e6db7db8c6_35 true true true true, check_e3e6db7db8c6_35 true true true false, check_e3e6db7db8c6_35 false true true true) =
    (true, false, false) := by decide

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文
第三十六条　会展活动期间，参展单位不得有下列行为：
（一）从事与会展名称、内容不符的活动；
（二）展示和展销伪劣、不符合节能及环保标准、未取得强制性产品认证证书的产品及法律、法规禁止流通的物品；
（三）侵犯他人知识产权；
（四）进行虚假或者引人误解的宣传；
（五）进行低俗化、庸俗化演艺；
（六）法律、法规禁止的其他行为。
禁止行为 · 「会展活动期间，参展单位不得有下列行为：」
-/
def check_e3e6db7db8c6_36 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e3e6db7db8c6_36 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e3e6db7db8c6_36 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e3e6db7db8c6_36, and_assoc]
example : (check_e3e6db7db8c6_36 false false false false false false, check_e3e6db7db8c6_36 false false false false false true, check_e3e6db7db8c6_36 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文
第四十七条　本条例自2024年3月1日起施行。
施行日 · 「本条例自2024年3月1日起施行。」
-/
def check_e3e6db7db8c6_47 := reached 20240301
theorem rule_e3e6db7db8c6_47 (d : Nat) (h : check_e3e6db7db8c6_47 d) (later : Nat) (le : d ≤ later) :
    check_e3e6db7db8c6_47 later := reached_later h le
example : ¬ check_e3e6db7db8c6_47 20240229 ∧ check_e3e6db7db8c6_47 20240301 := by
  unfold check_e3e6db7db8c6_47 reached
  decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第十四条　新设立的单位自设立之日起30日内到管理中心办理住房公积金缴存登记，并自登记之日起20日内持管理中心的审核文件，到受委托银行为本单位职工办理住房公积金账户设立手续。
单位录用职工的，自录用之日起30日内到管理中心办理缴存登记，并持管理中心的审核文件，到受委托银行办理住房公积金账户设立手续。
日数余量 · 「自设立之日起30日内」
-/
def check_aa3fb0c3dd9d_14 := remaining .day 30
theorem rule_aa3fb0c3dd9d_14 (used : Nat) :
    (∃ r : Int, check_aa3fb0c3dd9d_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_aa3fb0c3dd9d_14 .day 29, check_aa3fb0c3dd9d_14 .day 30, check_aa3fb0c3dd9d_14 .day 31, check_aa3fb0c3dd9d_14 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第二十六条　职工提取住房公积金账户内存储余额的，所在单位应当予以核实，并出具提取证明。
职工持提取证明向管理中心提出申请，经审查符合规定的，管理中心应在3个工作日内办结提取手续。
工作日数余量 · 「3个工作日内」
-/
def check_aa3fb0c3dd9d_26 := remaining .workday 3
theorem rule_aa3fb0c3dd9d_26 (used : Nat) :
    (∃ r : Int, check_aa3fb0c3dd9d_26 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_aa3fb0c3dd9d_26 .workday 2, check_aa3fb0c3dd9d_26 .workday 3, check_aa3fb0c3dd9d_26 .workday 4, check_aa3fb0c3dd9d_26 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第二十七条　缴存住房公积金的职工，在购买、建造、翻建、大修自住住房时，可以申请住房公积金贷款。
管理中心接到贷款申请及相关文件资料后，经审查符合贷款条件的，应当在15个工作日内办结贷款手续。
工作日数余量 · 「15个工作日内」
-/
def check_aa3fb0c3dd9d_27 := remaining .workday 15
theorem rule_aa3fb0c3dd9d_27 (used : Nat) :
    (∃ r : Int, check_aa3fb0c3dd9d_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_aa3fb0c3dd9d_27 .workday 14, check_aa3fb0c3dd9d_27 .workday 15, check_aa3fb0c3dd9d_27 .workday 16, check_aa3fb0c3dd9d_27 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文
第四十五条　违反本条例规定，单位不办理住房公积金缴存登记或者不为单位职工办理住房公积金账户设立手续的，由管理中心责令限期办理；逾期不办理的，处10000元以上50000元以
下的罚款。
单位逾期不缴或者少缴住房公积金的，由管理中心责令限期缴存；逾期仍不缴存的，可以申请人民法院强制执行。
罚款区间 · 「10000元以上50000元以下的罚款」
-/
def check_aa3fb0c3dd9d_45 := inBand 1000000 5000000
theorem rule_aa3fb0c3dd9d_45 (fen : Nat) :
    check_aa3fb0c3dd9d_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_aa3fb0c3dd9d_45 999999, check_aa3fb0c3dd9d_45 1000000, check_aa3fb0c3dd9d_45 5000000, check_aa3fb0c3dd9d_45 5000001) =
    (false, true, true, false) := by decide

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文
第七条　从事体育经营活动应当具备下列条件：
（一）有符合规定的经营项目；
（二）有符合安全、消防、卫生、环境保护规定的体育经营活动的场所；
（三）有符合国家技术标准的体育器材；
（四）有符合要求的体育专业技术人员；
（五）法律、法规规定应当具备的其他条件。
全部条件 · 「从事体育经营活动应当具备下列条件：」
-/
def check_70f79fc066e5_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_70f79fc066e5_7 (x1 x2 x3 x4 x5 : Bool) :
    check_70f79fc066e5_7 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_70f79fc066e5_7, and_assoc]
example : (check_70f79fc066e5_7 true true true true true, check_70f79fc066e5_7 true true true true false, check_70f79fc066e5_7 false true true true true) =
    (true, false, false) := by decide

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文
第二十二条　违反本条例规定，未取得《体育经营许可证》，经营高危险性体育项目的，由所在区、县体育行政主管部门责令改正；有违法所得的，没收违法所得；违法所得不足3万元或者没有违法所得的，并处3万元以上10万元以下罚款；违法所得3万元以上的，并处违法所得2倍以上5倍以下罚款。
罚款区间 · 「3万元以上10万元以下罚款」
-/
def check_70f79fc066e5_22 := inBand 3000000 10000000
theorem rule_70f79fc066e5_22 (fen : Nat) :
    check_70f79fc066e5_22 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_70f79fc066e5_22 2999999, check_70f79fc066e5_22 3000000, check_70f79fc066e5_22 10000000, check_70f79fc066e5_22 10000001) =
    (false, true, true, false) := by decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文
第十四条　经营者向消费者提供商品有下列情形之一，且不能证明自己确非欺骗、误导消费者的，按欺诈消费者行为论处：
（一）销售过期、失效、变质、受污染的商品；
（二）销售侵犯他人注册商标权的商品；
（三）销售伪造产地、伪造或者冒用他人的企业名称或者姓名的商品；
（四）销售伪造或者冒用他人商品特有的名称、包装、装潢的商品；
（五）销售伪造或者冒用认证标志、名优标志等质量标志的商品。
任一情形 · 「经营者向消费者提供商品有下列情形之一，且不能证明自己确非欺骗、误导消费者的，按欺诈消费者行为论处：」
-/
def check_7193f0a2cdcc_14 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_7193f0a2cdcc_14 (x1 x2 x3 x4 x5 : Bool) :
    check_7193f0a2cdcc_14 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_7193f0a2cdcc_14, and_assoc]
example : (check_7193f0a2cdcc_14 false false false false false, check_7193f0a2cdcc_14 false false false false true, check_7193f0a2cdcc_14 true false false false false) =
    (false, true, true) := by decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文
第二十条　商品房经营者应当严格执行国家有关法律、法规，遵守与消费者的约定，不得有下列行为：
（一）违反国家规定预售商品房；
（二）将未经验收合格的商品房交付使用；
（三）交付使用的商品房不符合合同约定的面积或者其他条件；
（四）拒绝履行按照国家规定应当履行的管理、维修和保养义务。
禁止行为 · 「商品房经营者应当严格执行国家有关法律、法规，遵守与消费者的约定，不得有下列行为：」
-/
def check_7193f0a2cdcc_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7193f0a2cdcc_20 (x1 x2 x3 x4 : Bool) :
    check_7193f0a2cdcc_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7193f0a2cdcc_20, and_assoc]
example : (check_7193f0a2cdcc_20 false false false false, check_7193f0a2cdcc_20 false false false true, check_7193f0a2cdcc_20 true false false false) =
    (false, true, true) := by decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文
第二十一条　经营者按照国家规定，与消费者约定或者向消费者承诺承担包修、包换、包退（以下简称“三包”）责任的商品，实行谁销售、谁负责的原则。承担“三包”责任的经营者，应当向消费者提供“三包”凭证，并注明维修点，除消费者自身使用不当外，在“三包”期限内不得收取任何费用。
承担“三包”商品修理责任的修理者，应当在三十日内修复，并如实填写维修记录。在包修期内经两次修理仍不能正常使用的，或者因缺少元器件、零部件不能修复的，修理者应当为消费者出具更换或者退货证明。消费者可以持更换、退货证明或者维修记录要求销售者予以更换同品牌、同型号的商品或者按购货原价退款。
日数余量 · 「三十日内」
-/
def check_7193f0a2cdcc_21 := remaining .day 30
theorem rule_7193f0a2cdcc_21 (used : Nat) :
    (∃ r : Int, check_7193f0a2cdcc_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7193f0a2cdcc_21 .day 29, check_7193f0a2cdcc_21 .day 30, check_7193f0a2cdcc_21 .day 31, check_7193f0a2cdcc_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文
第三十二条　消费者协会接到消费者投诉后，应当在三日内作出是否受理的决定，不予受理的，应当向消费者说明理由；决定受理的，应当在三十日内调查、调解完毕，检验、鉴定时间不计在内。
经营者对消费者协会的调查、调解应当积极配合。经营者不接受调解或者不履行协议的，消费者协会可以根据消费者的要求，将案件送交有关行政部门处理，或者告知消费者依法申请仲裁或者提起诉讼。
日数余量 · 「三日内」
-/
def check_7193f0a2cdcc_32 := remaining .day 3
theorem rule_7193f0a2cdcc_32 (used : Nat) :
    (∃ r : Int, check_7193f0a2cdcc_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_7193f0a2cdcc_32 .day 2, check_7193f0a2cdcc_32 .day 3, check_7193f0a2cdcc_32 .day 4, check_7193f0a2cdcc_32 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第二十七条　申请公共汽车线路运营权，应当符合下列条件：
（一）具有企业法人营业执照；
（二）具有符合运营线路要求的运营车辆或者符合国家有关标准和规定车辆的承诺书；
（三）具有合理可行、符合安全运营条件的线路运营方案及经营资金；
（四）具有与经营业务相适应的管理人员和符合规定的从业人员；
（五）具有健全的经营管理制度、安全生产管理制度和服务质量保障制度；
（六）法律法规规定的其他条件。
全部条件 · 「申请公共汽车线路运营权，应当符合下列条件：」
-/
def check_deb1de553f84_27 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_deb1de553f84_27 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_deb1de553f84_27 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_deb1de553f84_27, and_assoc]
example : (check_deb1de553f84_27 true true true true true true, check_deb1de553f84_27 true true true true true false, check_deb1de553f84_27 false true true true true true) =
    (true, false, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第二十八条　公共汽车线路运营权期限每次不超过十年。
线路运营权期限届满，需要延续的，运营企业应当在期限届满前九十日内，向交通运输主管部门提出书面申请。交通运输主管部门应当根据企业运营状况、服务质量考核结果以及运营安全情况等，在接到申请之日起三十日内作出是否延续的决定。准予延续的，应当与运营企业重新签订运营协议；不予延续的，应当作出不予延续的决定并书面告知理由。
对新开辟的线路、公共汽车线路运营权期限届满需要重新确定运营企业的线路或者其他需要重新确定运营企业的线路，由交通运输主管部门按照本条例第二十六条的规定重新确定。
日数余量 · 「三十日内」
-/
def check_deb1de553f84_28 := remaining .day 30
theorem rule_deb1de553f84_28 (used : Nat) :
    (∃ r : Int, check_deb1de553f84_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_deb1de553f84_28 .day 29, check_deb1de553f84_28 .day 30, check_deb1de553f84_28 .day 31, check_deb1de553f84_28 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第三十条　公共汽车线路运营权期限内，运营企业不得擅自停止运营服务。确需暂停或者终止的，应当提前三个月向交通运输主管部门提出书面申请。交通运输主管部门应当在接到申请之日起六十日内作出决定并向社会公布。决定作出之日前，运营企业不得停止运营服务。
日数余量 · 「六十日内」
-/
def check_deb1de553f84_30 := remaining .day 60
theorem rule_deb1de553f84_30 (used : Nat) :
    (∃ r : Int, check_deb1de553f84_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .day 60 used
example : (check_deb1de553f84_30 .day 59, check_deb1de553f84_30 .day 60, check_deb1de553f84_30 .day 61, check_deb1de553f84_30 .workday 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第三十二条　运营企业在公共汽车线路运营权期限内有下列情形之一的，交通运输主管部门有权收回线路运营权，并根据需要及时采取应对措施，保障公众出行：
（一）运营服务质量不符合标准且未整改或者经整改仍不符合要求的；
（二）转让、出租或者变相转让、出租线路运营权的；
（三）发生重大安全生产责任事故的；
（四）未按照规定申请延续线路运营权期限的；
（五）其他依法需要收回线路运营权情形的。
任一情形 · 「运营企业在公共汽车线路运营权期限内有下列情形之一的，交通运输主管部门有权收回线路运营权，并根据需要及时采取应对措施，保障公众出行：」
-/
def check_deb1de553f84_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_deb1de553f84_32 (x1 x2 x3 x4 x5 : Bool) :
    check_deb1de553f84_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_deb1de553f84_32, and_assoc]
example : (check_deb1de553f84_32 false false false false false, check_deb1de553f84_32 false false false false true, check_deb1de553f84_32 true false false false false) =
    (false, true, true) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第四十七条　有下列情形之一的，运营企业应当按照交通运输主管部门的统一调度，及时组织车辆、人员进行疏运：
（一）抢险救灾或者突发事件；
（二）主要客流集散点运力严重不足；
（三）重大公共活动；
（四）其他需要应急疏运的情形。
任一情形 · 「有下列情形之一的，运营企业应当按照交通运输主管部门的统一调度，及时组织车辆、人员进行疏运：」
-/
def check_deb1de553f84_47 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_deb1de553f84_47 (x1 x2 x3 x4 : Bool) :
    check_deb1de553f84_47 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_deb1de553f84_47, and_assoc]
example : (check_deb1de553f84_47 false false false false, check_deb1de553f84_47 false false false true, check_deb1de553f84_47 true false false false) =
    (false, true, true) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第五十一条　任何单位和个人都有保护公共汽车客运服务设施的义务，并不得有下列行为：
（一）破坏、盗窃公共汽车客运车辆及设施、设备；
（二）擅自关闭、侵占、拆除公共汽车客运服务设施或者挪作他用；
（三）擅自覆盖、涂改、污损、毁坏或者迁移、拆除站牌；
（四）其他影响公共汽车客运服务设施功能和安全的行为。
禁止行为 · 「任何单位和个人都有保护公共汽车客运服务设施的义务，并不得有下列行为：」
-/
def check_deb1de553f84_51 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_deb1de553f84_51 (x1 x2 x3 x4 : Bool) :
    check_deb1de553f84_51 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_deb1de553f84_51, and_assoc]
example : (check_deb1de553f84_51 false false false false, check_deb1de553f84_51 false false false true, check_deb1de553f84_51 true false false false) =
    (false, true, true) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十一条　违反本条例第二十四条和第二十八条规定，未取得线路运营权擅自运营或者运营期限届满未申请延续擅自运营的，由交通运输主管部门责令停止运营，并处一万元以上五万元以下罚款；有违法所得的，没收违法所得。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_deb1de553f84_61 := inBand 1000000 5000000
theorem rule_deb1de553f84_61 (fen : Nat) :
    check_deb1de553f84_61 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_deb1de553f84_61 999999, check_deb1de553f84_61 1000000, check_deb1de553f84_61 5000000, check_deb1de553f84_61 5000001) =
    (false, true, true, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十二条　违反本条例第二十九条规定，运营企业未在规定期限内开展运营的，由交通运输主管部门责令限期改正；逾期未改正或者拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_deb1de553f84_62 := inBand 1000000 3000000
theorem rule_deb1de553f84_62 (fen : Nat) :
    check_deb1de553f84_62 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_deb1de553f84_62 999999, check_deb1de553f84_62 1000000, check_deb1de553f84_62 3000000, check_deb1de553f84_62 3000001) =
    (false, true, true, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十三条　违反本条例第三十条规定，运营企业擅自停止运营服务的，由交通运输主管部门责令限期改正；逾期未改正或者拒不改正的，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_deb1de553f84_63 := inBand 1000000 3000000
theorem rule_deb1de553f84_63 (fen : Nat) :
    check_deb1de553f84_63 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_deb1de553f84_63 999999, check_deb1de553f84_63 1000000, check_deb1de553f84_63 3000000, check_deb1de553f84_63 3000001) =
    (false, true, true, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十四条　违反本条例第三十一条、第三十二条和第四十七条规定，运营企业有下列行为之一的，由交通运输主管部门责令限期改正；逾期未改正或者拒不改正的，处一万元以上五万元以下罚款；有违法所得的，没收违法所得；情节严重的，收回线路特许经营权：
（一）擅自调整运营线路、站点和时间的；
（二）转让、出租或者变相转让、出租线路运营权的；
（三）未按照交通运输主管部门的统一调度进行疏运的。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_deb1de553f84_64 := inBand 1000000 5000000
theorem rule_deb1de553f84_64 (fen : Nat) :
    check_deb1de553f84_64 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_deb1de553f84_64 999999, check_deb1de553f84_64 1000000, check_deb1de553f84_64 5000000, check_deb1de553f84_64 5000001) =
    (false, true, true, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十五条　违反本条例第三十七条、第三十九条和第四十条规定，运营企业有下列行为之一的，由交通运输主管部门责令限期改正；逾期未改正或者拒不改正的，处五千元以上一万元以下罚款：
（一）未定期对运营车辆进行维修检测的；
（二）聘用不符合本条例规定条件的驾驶员和乘务员的；
（三）未按照规定对驾驶员和乘务员进行培训、考核和建档备案的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_deb1de553f84_65 := inBand 500000 1000000
theorem rule_deb1de553f84_65 (fen : Nat) :
    check_deb1de553f84_65 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_deb1de553f84_65 499999, check_deb1de553f84_65 500000, check_deb1de553f84_65 1000000, check_deb1de553f84_65 1000001) =
    (false, true, true, false) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十七条　违反本条例第四十一条和第四十三条规定，运营企业有下列行为之一的，由交通运输主管部门给予警告，并对负有责任的驾驶员或者乘务员处五十元以上二百元以下罚款：
（一）到站不停、拒载乘客、中途甩客或者在站点外随意停车上下客的；
（二）未按照核准票价收费或者未执行优惠乘车规定的；
（三）未按照规定播报线路名称、走向和停靠站名称以及提示安全注意事项的；
（四）未按照相关规定使用车内空调设备的；
（五）车辆因故障不能正常行驶，未组织乘客免费转乘同线路后续车辆的。
任一情形 · 「违反本条例第四十一条和第四十三条规定，运营企业有下列行为之一的，由交通运输主管部门给予警告，并对负有责任的驾驶员或者乘务员处五十元以上二百元以下罚款：」
-/
def check_deb1de553f84_67 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_deb1de553f84_67 (x1 x2 x3 x4 x5 : Bool) :
    check_deb1de553f84_67 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_deb1de553f84_67, and_assoc]
example : (check_deb1de553f84_67 false false false false false, check_deb1de553f84_67 false false false false true, check_deb1de553f84_67 true false false false false) =
    (false, true, true) := by decide

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文
第六十九条　违反本条例第四十六条规定，运营企业未制定应急预案并组织演练的，由交通运输主管部门责令限期改正；逾期未改正或者拒不改正的，处五千元以上二万元以下罚款。
发生影响公共汽车运营安全的突发事件时，运营企业未按照应急预案的规定采取应急处置措施，造成严重后果的，由交通运输主管部门处二万元以上十万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_deb1de553f84_69 := inBand 500000 2000000
theorem rule_deb1de553f84_69 (fen : Nat) :
    check_deb1de553f84_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_deb1de553f84_69 499999, check_deb1de553f84_69 500000, check_deb1de553f84_69 2000000, check_deb1de553f84_69 2000001) =
    (false, true, true, false) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第五十三条　违反本条例第二十条规定，公园内的各类设施未按照《公园设计规范》等技术规范设置，由公园行政主管部门责令改正，处一万元以上三万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_429505fb179b_53 := inBand 1000000 3000000
theorem rule_429505fb179b_53 (fen : Nat) :
    check_429505fb179b_53 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_429505fb179b_53 999999, check_429505fb179b_53 1000000, check_429505fb179b_53 3000000, check_429505fb179b_53 3000001) =
    (false, true, true, false) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第五十四条　违反本条例第二十一条规定，在政府投资建设管理的公园和依托历史建筑建设的公园内设立会所、夜总会等高档商业设施的，由公园行政主管部门责令改正，处三万元以上五万元以下罚款。
罚款区间 · 「三万元以上五万元以下罚款」
-/
def check_429505fb179b_54 := inBand 3000000 5000000
theorem rule_429505fb179b_54 (fen : Nat) :
    check_429505fb179b_54 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000 :=
  offset_iff 3000000 5000000 fen (by decide)
example : (check_429505fb179b_54 2999999, check_429505fb179b_54 3000000, check_429505fb179b_54 5000000, check_429505fb179b_54 5000001) =
    (false, true, true, false) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第五十八条　违反本条例第四十三条规定的，由公园行政主管部门给予警告，责令改正，拒不改正的，对违反第一项、第二项、第四项、第五项、第七项的，处二十元以上五十元以下罚款；对违反第三项、第六项、第八项的，处五十元以上二百元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_429505fb179b_58 := inBand 2000 5000
theorem rule_429505fb179b_58 (fen : Nat) :
    check_429505fb179b_58 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_429505fb179b_58 1999, check_429505fb179b_58 2000, check_429505fb179b_58 5000, check_429505fb179b_58 5001) =
    (false, true, true, false) := by decide

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文
第五十九条　违反本条例第五十一条规定，车辆擅自进入公园，或者准许进入公园的车辆未按照公园管理单位规定行驶、停放的，由公园行政主管部门对驾驶人给予警告，责令改正；拒不改正的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def check_429505fb179b_59 := inBand 5000 20000
theorem rule_429505fb179b_59 (fen : Nat) :
    check_429505fb179b_59 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (check_429505fb179b_59 4999, check_429505fb179b_59 5000, check_429505fb179b_59 20000, check_429505fb179b_59 20001) =
    (false, true, true, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第十二条　申请出租汽车经营权应当具备下列条件：
（一）具备企业法人资格且注册资本达到招投标规定的标准；
（二）有良好的企业信誉、银行资信、财务状况及相应的偿债能力；
（三）有与经营规模相适应的经营方案；
（四）有服务质量信誉考核达标方案和承诺书；
（五）法律法规规定的其他条件。
全部条件 · 「申请出租汽车经营权应当具备下列条件：」
-/
def check_64a2967834fa_12 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_64a2967834fa_12 (x1 x2 x3 x4 x5 : Bool) :
    check_64a2967834fa_12 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_64a2967834fa_12, and_assoc]
example : (check_64a2967834fa_12 true true true true true, check_64a2967834fa_12 true true true true false, check_64a2967834fa_12 false true true true true) =
    (true, false, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第十八条　出租汽车经营者在经营权使用期限内，有下列行为之一的，交通运输主管部门可以收回经营权：
（一）非法转让和倒卖出租汽车经营权的；
（二）超出经营权使用期限发包的；
（三）违规经营造成恶劣影响的；
（四）服务质量信誉考核不合格的；
（五）违反法律法规和国家有关规定，应当收回出租汽车经营权的。
任一情形 · 「出租汽车经营者在经营权使用期限内，有下列行为之一的，交通运输主管部门可以收回经营权：」
-/
def check_64a2967834fa_18 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_64a2967834fa_18 (x1 x2 x3 x4 x5 : Bool) :
    check_64a2967834fa_18 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_64a2967834fa_18, and_assoc]
example : (check_64a2967834fa_18 false false false false false, check_64a2967834fa_18 false false false false true, check_64a2967834fa_18 true false false false false) =
    (false, true, true) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第二十一条　经营出租汽车的企业，应当具备下列条件：
（一）有与其经营规模相适应的停车场地和固定的经营场所；
（二）有相应的管理制度、经营管理人员和驾驶员；
（三）有符合规定质量、数量要求的出租车辆、配套设施、设备。
全部条件 · 「经营出租汽车的企业，应当具备下列条件：」
-/
def check_64a2967834fa_21 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_64a2967834fa_21 (x1 x2 x3 : Bool) :
    check_64a2967834fa_21 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_64a2967834fa_21, and_assoc]
example : (check_64a2967834fa_21 true true true, check_64a2967834fa_21 true true false, check_64a2967834fa_21 false true true) =
    (true, false, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第二十二条　经营出租汽车的个体工商户，应当具备下列条件：
（一）有符合行业规定的出租车辆和相应资金；
（二）有合法有效的身份证明；
（三）取得出租汽车驾驶员从业资格证；
（四）法律法规规定的其他条件。
全部条件 · 「经营出租汽车的个体工商户，应当具备下列条件：」
-/
def check_64a2967834fa_22 (x1 x2 x3 x4 : Bool) : Bool := x1 && x2 && x3 && x4
theorem rule_64a2967834fa_22 (x1 x2 x3 x4 : Bool) :
    check_64a2967834fa_22 x1 x2 x3 x4 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true := by
  simp [check_64a2967834fa_22, and_assoc]
example : (check_64a2967834fa_22 true true true true, check_64a2967834fa_22 true true true false, check_64a2967834fa_22 false true true true) =
    (true, false, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第二十三条　出租汽车驾驶员，应当具备下列条件：
（一）年龄在六十周岁以下，身体健康；
（二）有公安机关核发的机动车辆驾驶证，并有两年以上驾龄，无重大以上交通责任事故记录；
（三）有合法有效的身份证明；
（四）取得出租汽车驾驶员从业资格证；
（五）法律法规规定的其他条件。
全部条件 · 「出租汽车驾驶员，应当具备下列条件：」
-/
def check_64a2967834fa_23 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_64a2967834fa_23 (x1 x2 x3 x4 x5 : Bool) :
    check_64a2967834fa_23 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_64a2967834fa_23, and_assoc]
example : (check_64a2967834fa_23 true true true true true, check_64a2967834fa_23 true true true true false, check_64a2967834fa_23 false true true true true) =
    (true, false, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第二十四条　出租汽车营运车辆应当符合下列条件：
（一）公安机关审查检验合格；
（二）符合行业规定的车型和车体装饰；
（三）按照行业规定安装质量合格的标志灯、空车待租标志和经市场监督管理部门检定合格的计价器；
（四）按照规定张贴或者喷印营运标志、租价标签、经营企业名称和监督电话等，不得粘贴、悬挂遮挡物；
（五）按照有关规定安装行业监管服务设备及安全防范装置。
全部条件 · 「出租汽车营运车辆应当符合下列条件：」
-/
def check_64a2967834fa_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 && x2 && x3 && x4 && x5
theorem rule_64a2967834fa_24 (x1 x2 x3 x4 x5 : Bool) :
    check_64a2967834fa_24 x1 x2 x3 x4 x5 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true := by
  simp [check_64a2967834fa_24, and_assoc]
example : (check_64a2967834fa_24 true true true true true, check_64a2967834fa_24 true true true true false, check_64a2967834fa_24 false true true true true) =
    (true, false, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第三十三条　有下列情形之一的，出租汽车驾驶员可以谢绝或者中断服务：
（一）乘客在禁止停车的路段或者遇红灯停驶时拦车的；
（二）乘客携带易燃易爆危险物品及其他危害公共安全物品的；
（三）乘客携带宠物及其他污损车辆物品的；
（四）醉酒者、精神病患者在无人陪同时乘车的；
（五）乘客有违反道路交通管理、治安管理或者其他违法行为的。
任一情形 · 「有下列情形之一的，出租汽车驾驶员可以谢绝或者中断服务：」
-/
def check_64a2967834fa_33 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_64a2967834fa_33 (x1 x2 x3 x4 x5 : Bool) :
    check_64a2967834fa_33 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_64a2967834fa_33, and_assoc]
example : (check_64a2967834fa_33 false false false false false, check_64a2967834fa_33 false false false false true, check_64a2967834fa_33 true false false false false) =
    (false, true, true) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第三十七条　有下列情形之一的，乘客有权拒绝支付乘车费用：
（一）无计价器或者有计价器借故不用的；
（二）不向乘客出具出租汽车专用票据的；
（三）由于驾驶员的过错，不能及时将乘客送达目的地的。
任一情形 · 「有下列情形之一的，乘客有权拒绝支付乘车费用：」
-/
def check_64a2967834fa_37 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_64a2967834fa_37 (x1 x2 x3 : Bool) :
    check_64a2967834fa_37 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_64a2967834fa_37, and_assoc]
example : (check_64a2967834fa_37 false false false, check_64a2967834fa_37 false false true, check_64a2967834fa_37 true false false) =
    (false, true, true) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第四十三条　乘客对出租汽车经营者、驾驶员侵犯其合法权益的行为，可以向出租汽车行业管理机构投诉。乘客投诉应当自权益被侵犯之日起十日内提出，投诉时应当提供真实姓名、联系电话、通讯地址、车辆牌号、出租汽车专用票据或者其他能够证明其被侵权的证据。
出租汽车行业管理机构受理乘客投诉后，应当及时调查处理，自受理之日起十五日内将处理结果答复投诉人。
出租汽车行业管理机构、出租汽车经营企业应当对投诉人个人信息保密。
日数余量 · 「自权益被侵犯之日起十日内」
-/
def check_64a2967834fa_43 := remaining .day 10
theorem rule_64a2967834fa_43 (used : Nat) :
    (∃ r : Int, check_64a2967834fa_43 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_64a2967834fa_43 .day 9, check_64a2967834fa_43 .day 10, check_64a2967834fa_43 .day 11, check_64a2967834fa_43 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第四十九条　违反本条例规定，未依法取得道路运输经营许可证和出租汽车道路运输证，从事出租汽车营运的，由交通运输主管部门责令改正，可以暂扣非法营运车辆，没收违法所得，并处一万元以上五万元以下罚款，向社会公布非法经营者及其车辆号牌。
交通运输主管部门决定暂扣车辆的，应当向当事人出具决定书并妥善保管被扣车辆。当事人应当在三十日内到指定地点接受处理。当事人接受处理的，交通运输主管部门应当立即归还车辆；当事人在六十日内不接受处理，又不申请行政复议或者提起行政诉讼，经催告仍不履行的，交通运输主管部门可以将被扣车辆依法拍卖，抵缴罚款；抵缴罚款后有剩余的，应当退还当事人。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_64a2967834fa_49 := inBand 1000000 5000000
theorem rule_64a2967834fa_49 (fen : Nat) :
    check_64a2967834fa_49 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_64a2967834fa_49 999999, check_64a2967834fa_49 1000000, check_64a2967834fa_49 5000000, check_64a2967834fa_49 5000001) =
    (false, true, true, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第五十一条　违反本条例规定，在出租汽车道路运输证划定的营运范围以外驻地营运的，由交通运输主管部门责令改正，可以暂扣出租汽车道路运输证，没收违法所得，并处一千元以上一万元以下罚款；情节严重的，由原许可机关吊销道路运输经营许可证和出租汽车道路运输证。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_64a2967834fa_51 := inBand 100000 1000000
theorem rule_64a2967834fa_51 (fen : Nat) :
    check_64a2967834fa_51 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_64a2967834fa_51 99999, check_64a2967834fa_51 100000, check_64a2967834fa_51 1000000, check_64a2967834fa_51 1000001) =
    (false, true, true, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第五十二条　违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，停业整顿，对第一项、第二项行为可以处一千元以上五千元以下罚款；情节严重的，并处暂扣出租汽车道路运输证一个月以上三个月以下或者吊销出租汽车驾驶员从业资格证：
（一）遇抢险救灾等特殊情况，不服从出租汽车行业管理机构统一调度和指挥的；
（二）拒绝、阻碍出租汽车行业管理机构检查，不配合调查处理乘客投诉的；
（三）利用出租汽车进行违法犯罪活动，或者为违法犯罪活动提供方便，被公安机关依法处理的。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_64a2967834fa_52 := inBand 100000 500000
theorem rule_64a2967834fa_52 (fen : Nat) :
    check_64a2967834fa_52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_64a2967834fa_52 99999, check_64a2967834fa_52 100000, check_64a2967834fa_52 500000, check_64a2967834fa_52 500001) =
    (false, true, true, false) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第五十三条　违反本条例规定，出租汽车经营者、驾驶员有下列行为之一的，由交通运输主管部门责令改正，处三百元以上一千元以下罚款：
（一）将车辆交无出租汽车驾驶员从业资格证者营运的；
（二）无故拒绝载客或者中断服务的；
（三）拒不出具出租汽车专用票据或者专用票据用完后继续营运的；
（四）不按规定标准收费或者在营运途中故意绕行的；
（五）未经乘客同意招徕其他乘客的；
（六）未按规定安装、使用计价器或者计价器发生故障、失准，继续营运的；
（七）交接班或者暂停营运时，未按规定使用交接班导向牌或者停运牌，乘客投诉的；
（八）未按有关规定安装、使用行业监管服务设备的。
任一情形 · 「违反本条例规定，出租汽车经营者、驾驶员有下列行为之一的，由交通运输主管部门责令改正，处三百元以上一千元以下罚款：」
-/
def check_64a2967834fa_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_64a2967834fa_53 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_64a2967834fa_53 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_64a2967834fa_53, and_assoc]
example : (check_64a2967834fa_53 false false false false false false false false, check_64a2967834fa_53 false false false false false false false true, check_64a2967834fa_53 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第五十四条　违反本条例规定，出租汽车经营者、驾驶员有下列行为之一的，由交通运输主管部门责令改正，给予警告，可以并处三百元以上五百元以下罚款：
（一）不符合规定在出租汽车车体上设置、张贴或者悬挂广告的；
（二）未按规定张贴或者喷印营运标志、租价标签、经营企业名称和监督电话的；
（三）载客途中计价器发生故障或者失准，未立即告知乘客的；
（四）转借、撕毁、混用专用票据或者打印票据不清晰可辨的；
（五）扰乱营运秩序，不服从管理和调度的。
任一情形 · 「违反本条例规定，出租汽车经营者、驾驶员有下列行为之一的，由交通运输主管部门责令改正，给予警告，可以并处三百元以上五百元以下罚款：」
-/
def check_64a2967834fa_54 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_64a2967834fa_54 (x1 x2 x3 x4 x5 : Bool) :
    check_64a2967834fa_54 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_64a2967834fa_54, and_assoc]
example : (check_64a2967834fa_54 false false false false false, check_64a2967834fa_54 false false false false true, check_64a2967834fa_54 true false false false false) =
    (false, true, true) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第五十五条　违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，处二十元以上二百元以下罚款：
（一）营运车辆车容车貌不符合规定要求的；
（二）驾驶员营运服务不符合行业规范服务标准的；
（三）不按规定向出租汽车行业管理机构报送有关报表的。
任一情形 · 「违反本条例规定，有下列行为之一的，由交通运输主管部门责令改正，处二十元以上二百元以下罚款：」
-/
def check_64a2967834fa_55 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_64a2967834fa_55 (x1 x2 x3 : Bool) :
    check_64a2967834fa_55 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_64a2967834fa_55, and_assoc]
example : (check_64a2967834fa_55 false false false, check_64a2967834fa_55 false false true, check_64a2967834fa_55 true false false) =
    (false, true, true) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第五十六条　违反本条例规定，有下列行为之一的，由公安机关责令改正，可以处五十元以上二百元以下罚款：
（一）在营运车辆上粘贴、悬挂违反治安管理要求的遮挡物的；
（二）未按照有关规定安装安全防范装置的。
任一情形 · 「违反本条例规定，有下列行为之一的，由公安机关责令改正，可以处五十元以上二百元以下罚款：」
-/
def check_64a2967834fa_56 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_64a2967834fa_56 (x1 x2 : Bool) :
    check_64a2967834fa_56 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_64a2967834fa_56]
example : (check_64a2967834fa_56 false false, check_64a2967834fa_56 false true, check_64a2967834fa_56 true false) =
    (false, true, true) := by decide

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文
第六十条　违反本条例规定，出租汽车行业管理机构工作人员有下列行为之一的，由交通运输主管部门责令改正，拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
（一）执行公务时，不依法出示工作证件的；
（二）受理乘客投诉后，不按时将处理结果答复投诉人或者不对投诉人个人信息保密的。
任一情形 · 「违反本条例规定，出租汽车行业管理机构工作人员有下列行为之一的，由交通运输主管部门责令改正，拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：」
-/
def check_64a2967834fa_60 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_64a2967834fa_60 (x1 x2 : Bool) :
    check_64a2967834fa_60 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_64a2967834fa_60]
example : (check_64a2967834fa_60 false false, check_64a2967834fa_60 false true, check_64a2967834fa_60 true false) =
    (false, true, true) := by decide

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文
第三十三条　违反条例第二十六条第二款规定，广播电台、电视台、网络音视频服务提供者制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息的，由文化旅游、网信等部门按照各自职责责令改正，给予警告；拒不改正或者情节严重的，处一万元以上十万元以下罚款，并可以责令暂停相关业务、停业整顿，对直接负责的主管人员和其他直接责任人员依法追究法律责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c8d13dc5f9ba_33 := inBand 1000000 10000000
theorem rule_c8d13dc5f9ba_33 (fen : Nat) :
    check_c8d13dc5f9ba_33 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c8d13dc5f9ba_33 999999, check_c8d13dc5f9ba_33 1000000, check_c8d13dc5f9ba_33 10000000, check_c8d13dc5f9ba_33 10000001) =
    (false, true, true, false) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文
第十五条　养护责任人发现古树名木受到损毁或者生长异常，应当及时报告古树名木保护行政管理部门。古树名木保护行政管理部门接到报告后五个工作日内应当组织专业绿化养护单位采取抢救、复壮等相应处理措施。
工作日数余量 · 「五个工作日内」
-/
def check_61d81efdf0f2_15 := remaining .workday 5
theorem rule_61d81efdf0f2_15 (used : Nat) :
    (∃ r : Int, check_61d81efdf0f2_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_61d81efdf0f2_15 .workday 4, check_61d81efdf0f2_15 .workday 5, check_61d81efdf0f2_15 .workday 6, check_61d81efdf0f2_15 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文
第二十五条　违反本条例规定，未经核实注销擅自处理死亡古树名木的，由古树名木保护行政管理部门责令停止违法行为，没收违法所得，每株处以5000元以上2万元以下罚款。
罚款区间 · 「5000元以上2万元以下罚款」
-/
def check_61d81efdf0f2_25 := inBand 500000 2000000
theorem rule_61d81efdf0f2_25 (fen : Nat) :
    check_61d81efdf0f2_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_61d81efdf0f2_25 499999, check_61d81efdf0f2_25 500000, check_61d81efdf0f2_25 2000000, check_61d81efdf0f2_25 2000001) =
    (false, true, true, false) := by decide

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文
第二十六条　违反本条例规定，有下列行为之一的，由古树名木保护行政管理部门责令限期改正；逾期不改正的，处以500元以上3000元以下罚款；造成树木死亡的，依照第二十四条第一款规定处理：
（一）违反本条例第二十条第二项、第三项、第四项、第五项、第六项规定，损毁古树名木的；
（二）建设单位违反本条例第二十二条规定，未按照要求采取保护措施的。
罚款区间 · 「500元以上3000元以下罚款」
-/
def check_61d81efdf0f2_26 := inBand 50000 300000
theorem rule_61d81efdf0f2_26 (fen : Nat) :
    check_61d81efdf0f2_26 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000 :=
  offset_iff 50000 300000 fen (by decide)
example : (check_61d81efdf0f2_26 49999, check_61d81efdf0f2_26 50000, check_61d81efdf0f2_26 300000, check_61d81efdf0f2_26 300001) =
    (false, true, true, false) := by decide

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文
第二十一条　单位或者个人有下列情形之一的，由市、区县人民政府或者文物行政部门给予表彰奖励：
（一）认真执行文物保护法律、法规和本条例，保护遗址成绩显著的；
（二）制止、检举破坏遗址行为有贡献的；
（三）在遗址、地下文物面临破坏危险时，进行抢救有功的；
（四）发现遗存文物及时保护、上报或者上交的；
（五）将个人收藏的文物上交给国家的；
（六）为保护遗址做出其他贡献的。
任一情形 · 「单位或者个人有下列情形之一的，由市、区县人民政府或者文物行政部门给予表彰奖励：」
-/
def check_ae25c5f531da_21 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_ae25c5f531da_21 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_ae25c5f531da_21 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_ae25c5f531da_21, and_assoc]
example : (check_ae25c5f531da_21 false false false false false false, check_ae25c5f531da_21 false false false false false true, check_ae25c5f531da_21 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文
第二十二条　违反本条例规定，有下列行为之一的，由市或者区县文物行政部门责令限期改正，并依照下列规定处罚：
（一）污损、刻划、损坏标志说明的，给予警告，可以并处一百元以上二百元以下罚款；
（二）擅自移动、拆除标志说明、界桩或者遗址保护设施的，给予警告，并处五百元以上一千元以下罚款；
（三）在遗址保护范围内挖沙、取土和其他可能损害文物安全的行为的，可以处二百元以上一千元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，由市或者区县文物行政部门责令限期改正，并依照下列规定处罚：」
-/
def check_ae25c5f531da_22 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ae25c5f531da_22 (x1 x2 x3 : Bool) :
    check_ae25c5f531da_22 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ae25c5f531da_22, and_assoc]
example : (check_ae25c5f531da_22 false false false, check_ae25c5f531da_22 false false true, check_ae25c5f531da_22 true false false) =
    (false, true, true) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文
第七十九条　市人民政府应当在规章公布后的三十日内报国务院备案，同时报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
日数余量 · 「三十日内」
-/
def check_3c64ec771c33_79 := remaining .day 30
theorem rule_3c64ec771c33_79 (used : Nat) :
    (∃ r : Int, check_3c64ec771c33_79 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_3c64ec771c33_79 .day 29, check_3c64ec771c33_79 .day 30, check_3c64ec771c33_79 .day 31, check_3c64ec771c33_79 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文
第八十条　市人民政府的规章有下列情形之一的，由市人民代表大会及其常务委员会予以撤销：
（一）不符合党中央、国务院的重大决策部署和国家重大改革方向的；
（二）超越权限的；
（三）违反宪法、法律、行政法规、省地方性法规、市地方性法规或者省人民政府规章规定的；
（四）市人民政府规章的规定被认为不适当，应当予以撤销的；
（五）违背法定程序的。
任一情形 · 「市人民政府的规章有下列情形之一的，由市人民代表大会及其常务委员会予以撤销：」
-/
def check_3c64ec771c33_80 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_3c64ec771c33_80 (x1 x2 x3 x4 x5 : Bool) :
    check_3c64ec771c33_80 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_3c64ec771c33_80, and_assoc]
example : (check_3c64ec771c33_80 false false false false false, check_3c64ec771c33_80 false false false false true, check_3c64ec771c33_80 true false false false false) =
    (false, true, true) := by decide

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文
第四十五条　违反本条例规定，利用城乡建设档案的单位和个人，损毁、丢失、抽取、涂改、伪造或者擅自抄录、复制、公布城乡建设档案的，由建设行政管理部门对单位处一万元以上十万元以下罚款，对个人处五百元以上五千元以下罚款；造成损失的，责令赔偿损失；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_9c186aef0df5_45 := inBand 1000000 10000000
theorem rule_9c186aef0df5_45 (fen : Nat) :
    check_9c186aef0df5_45 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_9c186aef0df5_45 999999, check_9c186aef0df5_45 1000000, check_9c186aef0df5_45 10000000, check_9c186aef0df5_45 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第八条　西安市城市总体规划由市人民政府负责组织编制，经市人民代表大会常务委员会审议，省人民政府审查同意后，报国务院审批。
县人民政府所在地镇总体规划由县人民政府负责组织编制，经县人民代表大会常务委员会审议，报市人民政府审批。审批后三十日内报省规划行政主管部门备案。
其他镇的总体规划由镇人民政府组织编制，经镇人民代表大会审议，报上一级人民政府审批。
组织编制机关报送审批总体规划，应当将本级人民代表大会常务委员会组成人员或者镇人民代表大会代表的审议意见以及根据审议意见修改规划的情况一并报送。
日数余量 · 「三十日内」
-/
def check_c9ea1e6622f2_8 := remaining .day 30
theorem rule_c9ea1e6622f2_8 (used : Nat) :
    (∃ r : Int, check_c9ea1e6622f2_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9ea1e6622f2_8 .day 29, check_c9ea1e6622f2_8 .day 30, check_c9ea1e6622f2_8 .day 31, check_c9ea1e6622f2_8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第二十条　有下列情形之一的，组织编制机关方可按照法定权限和程序对控制性详细规划进行修改：
（一）因总体规划修改，城市、镇用地布局和功能发生变化的；
（二）因实施国家、省重点工程项目需要修改的；
（三）市政基础设施或者公共服务设施难以满足城镇发展需要，且不具备更新条件的；
（四）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，组织编制机关方可按照法定权限和程序对控制性详细规划进行修改：」
-/
def check_c9ea1e6622f2_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c9ea1e6622f2_20 (x1 x2 x3 x4 : Bool) :
    check_c9ea1e6622f2_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c9ea1e6622f2_20, and_assoc]
example : (check_c9ea1e6622f2_20 false false false false, check_c9ea1e6622f2_20 false false false true, check_c9ea1e6622f2_20 true false false false) =
    (false, true, true) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第二十一条　规划经依法批准后，组织编制机关应当在三十日内向社会公布，方便公众查询。法律、法规规定不得公开的内容除外。
日数余量 · 「三十日内」
-/
def check_c9ea1e6622f2_21 := remaining .day 30
theorem rule_c9ea1e6622f2_21 (used : Nat) :
    (∃ r : Int, check_c9ea1e6622f2_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_c9ea1e6622f2_21 .day 29, check_c9ea1e6622f2_21 .day 30, check_c9ea1e6622f2_21 .day 31, check_c9ea1e6622f2_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第二十七条　规划行政管理部门应当在受理建设单位申报材料之日起二十个工作日内审查完毕。对符合控制性详细规划的，提出规划条件，核发建设用地规划许可证；对不符合控制性详细规划的，不得核发建设用地规划许可证，并书面答复说明理由。
工作日数余量 · 「二十个工作日内」
-/
def check_c9ea1e6622f2_27 := remaining .workday 20
theorem rule_c9ea1e6622f2_27 (used : Nat) :
    (∃ r : Int, check_c9ea1e6622f2_27 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c9ea1e6622f2_27 .workday 19, check_c9ea1e6622f2_27 .workday 20, check_c9ea1e6622f2_27 .workday 21, check_c9ea1e6622f2_27 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第三十四条　有下列情形之一的，规划行政管理部门不得批准临时建设用地规划手续：
（一）占压道路红线、河道蓝线或者铁路、公路建设控制范围内的土地的；
（二）影响城市道路或者公路交通的；
（三）已按规划建成或者在近期将按规划建设的区域或者地段的；
（四）占用饮用水水源保护区、城市绿地、广场、公共停车场（库）、文物保护单位的保护范围或者其他公共场地的；
（五）占用高压走廊、占压地下管线或者影响近期管线敷设的；
（六）影响城市景观、历史风貌的；
（七）影响公共安全或者损害公共利益的；
（八）采矿、挖砂等破坏地形地貌的；
（九）法律、法规规定的其他情形。
任一情形 · 「有下列情形之一的，规划行政管理部门不得批准临时建设用地规划手续：」
-/
def check_c9ea1e6622f2_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_c9ea1e6622f2_34 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_c9ea1e6622f2_34 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_c9ea1e6622f2_34, and_assoc]
example : (check_c9ea1e6622f2_34 false false false false false false false false false, check_c9ea1e6622f2_34 false false false false false false false false true, check_c9ea1e6622f2_34 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第四十一条　规划行政管理部门应当在受理建设单位、城镇居民申请材料之日起二十个工作日内审查完毕。对符合规划要求的，核发建设工程规划许可证；对不符合规划要求的，不得核发建设工程规划许可证，并书面答复说明理由。
工作日数余量 · 「二十个工作日内」
-/
def check_c9ea1e6622f2_41 := remaining .workday 20
theorem rule_c9ea1e6622f2_41 (used : Nat) :
    (∃ r : Int, check_c9ea1e6622f2_41 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_c9ea1e6622f2_41 .workday 19, check_c9ea1e6622f2_41 .workday 20, check_c9ea1e6622f2_41 .workday 21, check_c9ea1e6622f2_41 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第六十三条　有下列行为之一的，由上级人民政府责令改正，通报批评，依法追究责任：
（一）应当编制城乡规划而未按规定编制，或者擅自下放城乡规划编制、审批、修改权限的；
（二）未按规定的程序组织编制、审批、修改城乡规划的；
（三）委托不具有相应资质等级的单位编制、修改城乡规划的。
任一情形 · 「有下列行为之一的，由上级人民政府责令改正，通报批评，依法追究责任：」
-/
def check_c9ea1e6622f2_63 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c9ea1e6622f2_63 (x1 x2 x3 : Bool) :
    check_c9ea1e6622f2_63 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c9ea1e6622f2_63, and_assoc]
example : (check_c9ea1e6622f2_63 false false false, check_c9ea1e6622f2_63 false false true, check_c9ea1e6622f2_63 true false false) =
    (false, true, true) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第六十四条　规划行政管理部门有下列行为之一的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）超越职权或者对不符合规定条件的申请人核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；
（二）对符合规定条件的申请人未在规定期限内核发选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证的；
（三）未依法对建设工程规划许可证、乡村建设规划许可证及其附图、附件予以公布的；
（四）同意修改建设工程规划许可证、乡村建设规划许可证及其附图、附件前，未按规定听取利害关系人意见的；
（五）办理规划许可前，未对历史文化街区、历史建筑和优秀近现代建筑保护范围内的建设工程设计方案组织专家论证并公告的。
任一情形 · 「规划行政管理部门有下列行为之一的，由本级人民政府、上级人民政府城乡规划主管部门或者监察机关依据职权责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_c9ea1e6622f2_64 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c9ea1e6622f2_64 (x1 x2 x3 x4 x5 : Bool) :
    check_c9ea1e6622f2_64 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c9ea1e6622f2_64, and_assoc]
example : (check_c9ea1e6622f2_64 false false false false false, check_c9ea1e6622f2_64 false false false false true, check_c9ea1e6622f2_64 true false false false false) =
    (false, true, true) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第六十五条　有关部门或者单位对未取得城乡规划相关证书或者违法进行建设活动的建设项目，办理相关手续或者提供相关服务，且有下列情形之一的，由有权机关依据职权责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）在国有土地使用权出让合同中未确定规划条件，或者擅自修改国有土地使用权出让合同中规划条件的；
（二）对未取得建设用地规划许可证的建设单位划拨国有土地使用权的；
（三）不依据经审定的建设工程设计方案总平面图审查建设工程施工图的；
（四）对未取得建设工程规划许可证或者乡村建设规划许可证以及未按照建设工程规划许可证或者乡村建设规划许可证的要求核发施工许可证的；
（五）对未取得建设工程竣工规划验收合格证的建设工程予以竣工验收备案的；
（六）对未取得建设工程规划许可证的建设工程或者未按照建设工程规划合格证的相关内容核发房屋所有权证书或者换发土地使用权证书的；
（七）对未按照规划许可载明的房屋使用性质向申请人核发有关许可或者营业执照的；
（八）接到规划行政管理部门的协助通知后，未停止对在建违法建设的水、电、气等销售服务的。
任一情形 · 「有关部门或者单位对未取得城乡规划相关证书或者违法进行建设活动的建设项目，办理相关手续或者提供相关服务，且有下列情形之一的，由有权机关依据职权责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_c9ea1e6622f2_65 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_c9ea1e6622f2_65 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_c9ea1e6622f2_65 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_c9ea1e6622f2_65, and_assoc]
example : (check_c9ea1e6622f2_65 false false false false false false false false, check_c9ea1e6622f2_65 false false false false false false false true, check_c9ea1e6622f2_65 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第六十七条　建设单位或者个人隐瞒真实情况、提供虚假材料或者以其他非法手段骗取规划许可的，经查实，由规划行政管理部门撤销许可，并处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def check_c9ea1e6622f2_67 := inBand 5000000 10000000
theorem rule_c9ea1e6622f2_67 (fen : Nat) :
    check_c9ea1e6622f2_67 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_c9ea1e6622f2_67 4999999, check_c9ea1e6622f2_67 5000000, check_c9ea1e6622f2_67 10000000, check_c9ea1e6622f2_67 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第六十九条　临时建设有下列行为之一的，由城市管理部门责令限期拆除，并处临时建设工程造价一倍以下的罚款：
（一）未经批准进行临时建设的；
（二）未按照批准内容进行临时建设的；
（三）临时建筑物、构筑物超过许可期限不自行拆除的。
任一情形 · 「临时建设有下列行为之一的，由城市管理部门责令限期拆除，并处临时建设工程造价一倍以下的罚款：」
-/
def check_c9ea1e6622f2_69 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_c9ea1e6622f2_69 (x1 x2 x3 : Bool) :
    check_c9ea1e6622f2_69 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_c9ea1e6622f2_69, and_assoc]
example : (check_c9ea1e6622f2_69 false false false, check_c9ea1e6622f2_69 false false true, check_c9ea1e6622f2_69 true false false) =
    (false, true, true) := by decide

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文
第七十条　建设工程竣工验收后六个月内，建设单位或者个人未向规划行政管理部门报送有关竣工验收资料、工程资料的，由规划行政管理部门责令限期补报；逾期不补报的，处一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_c9ea1e6622f2_70 := inBand 1000000 5000000
theorem rule_c9ea1e6622f2_70 (fen : Nat) :
    check_c9ea1e6622f2_70 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_c9ea1e6622f2_70 999999, check_c9ea1e6622f2_70 1000000, check_c9ea1e6622f2_70 5000000, check_c9ea1e6622f2_70 5000001) =
    (false, true, true, false) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第二十六条　城市公共供水实行特许经营制度，特许经营权应通过公开招标方式取得。
申请取得特许经营权的供水企业，应当具备下列条件：
（一）有稳定的供水水源；
（二）有符合设计要求的供水设施；
（三）供水水质符合国家相关标准；
（四）具有与供应规模相适应的应急处理能力；
（五）有卫生健康行政部门核发的卫生许可证；
（六）有合格的从业人员；
（七）有保证安全、稳定供水的规章制度；
（八）符合法律法规规定的其他条件。
全部条件 · 「申请取得特许经营权的供水企业，应当具备下列条件：」
-/
def check_ae05c865e4a8_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6 && x7 && x8
theorem rule_ae05c865e4a8_26 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_ae05c865e4a8_26 x1 x2 x3 x4 x5 x6 x7 x8 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true ∧ x7 = true ∧ x8 = true := by
  simp [check_ae05c865e4a8_26, and_assoc]
example : (check_ae05c865e4a8_26 true true true true true true true true, check_ae05c865e4a8_26 true true true true true true true false, check_ae05c865e4a8_26 false true true true true true true true) =
    (true, false, false) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第四十九条　违反本条例规定，有下列行为之一的，由水行政主管部门责令改正，处五千元以上二万元以下的罚款：
（一）二次供水设施管理者未按规定进行清洗、消毒，或者二次供水水质不符合国家标准的；
（二）使用不符合标准的输水管材和设备的；
（三）阻挠、干扰供水设施抢修工作的。
任一情形 · 「违反本条例规定，有下列行为之一的，由水行政主管部门责令改正，处五千元以上二万元以下的罚款：」
-/
def check_ae05c865e4a8_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_ae05c865e4a8_49 (x1 x2 x3 : Bool) :
    check_ae05c865e4a8_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_ae05c865e4a8_49, and_assoc]
example : (check_ae05c865e4a8_49 false false false, check_ae05c865e4a8_49 false false true, check_ae05c865e4a8_49 true false false) =
    (false, true, true) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第五十条　城市供水企业有下列行为之一的，由水行政主管部门责令改正，可处五千元以上五万元以下的罚款，给用户造成损失的，赔偿损失；情节严重的，报经市或者区县人民政府批准，可以责令停业整顿；对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）未按规定及时抢修、检修供水设施或在抢修时未采取有效的安全、卫生措施的；
（二）在规定检测点管网水的水质综合合格率或水压合格率不符合国家标准的；
（三）擅自停止供水或未履行停水通知义务的。
罚款区间 · 「五千元以上五万元以下的罚款」
-/
def check_ae05c865e4a8_50 := inBand 500000 5000000
theorem rule_ae05c865e4a8_50 (fen : Nat) :
    check_ae05c865e4a8_50 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_ae05c865e4a8_50 499999, check_ae05c865e4a8_50 500000, check_ae05c865e4a8_50 5000000, check_ae05c865e4a8_50 5000001) =
    (false, true, true, false) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第五十一条　违反本条例规定，有下列行为之一的，由水行政主管部门责令限期改正，造成损失的，依法赔偿损失，可以处三千元以上三万元以下的罚款：
（一）损坏城市公共供水设施的；
（二）损坏或者擅自开启、使用城市公共消防栓的；
（三）用户转供城市公共供水的；
（四）擅自将自建设施供水管网系统与城市公共供水管网系统及设备直接连接的。
有前款第三项、第四项所列行为之一，情节严重的，经市或者区县人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「三千元以上三万元以下的罚款」
-/
def check_ae05c865e4a8_51 := inBand 300000 3000000
theorem rule_ae05c865e4a8_51 (fen : Nat) :
    check_ae05c865e4a8_51 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_ae05c865e4a8_51 299999, check_ae05c865e4a8_51 300000, check_ae05c865e4a8_51 3000000, check_ae05c865e4a8_51 3000001) =
    (false, true, true, false) := by decide

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文
第五十二条　违反本条例规定，有下列行为之一的，由水行政主管部门责令限期改正，造成损失的，依法赔偿损失，并按以下规定处罚：
（一）将再生水、供热或者生产用水等非饮用水管网系统及设备与城市公共供水管网系统作直接连接的，处十万元以上五十万元以下的罚款；
（二）擅自改装、迁移或拆除城市公共供水设施的，可以处二千元以上二万元以下的罚款；
（三）非法取用城市公共供水的，责令补交水费，对单位可处三千元以上二万元以下罚款，对个人可处二百元以上一千元以下罚款；
（四）擅自改变供水用途的，责令补交水费差额，并处二千元以上一万元以下的罚款；
（五）擅自在城市公共供水管道上直接装泵抽水的，可以处二百元以上一千元以下的罚款；造成区域供水水压下降的，可以处五千元以上五万元以下的罚款；
（六）擅自拆卸、启封、围压、堆占城市公共供水贸易结算水表的，处五十元以上五百元以下的罚款。
有前款第二项、第五项所列行为之一，情节严重的，经市或者区县人民政府批准，还可以在一定时间内停止供水。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_ae05c865e4a8_52 := inBand 10000000 50000000
theorem rule_ae05c865e4a8_52 (fen : Nat) :
    check_ae05c865e4a8_52 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_ae05c865e4a8_52 9999999, check_ae05c865e4a8_52 10000000, check_ae05c865e4a8_52 50000000, check_ae05c865e4a8_52 50000001) =
    (false, true, true, false) := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第三十一条　禁止下列危害综合管廊安全的行为：
（一）擅自占用、损坏综合管廊；
（二）在综合管廊安全保护范围及综合管廊内堆（排）放易燃、易爆或者有腐蚀性的危险化学品；
（三）在综合管廊内及出入口、通风口、吊装口堆（投）放垃圾、杂物，向综合管廊内倾倒或者排放污水、泥浆；
（四）覆盖、涂改、移动、损坏综合管廊的安全警示等标志和工程质量责任永久性标牌；
（五）擅自进入综合管廊；
（六）危害综合管廊安全的其他行为。
禁止行为 · 「禁止下列危害综合管廊安全的行为：」
-/
def check_917b78c19c03_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_917b78c19c03_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_917b78c19c03_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_917b78c19c03_31, and_assoc]
example : (check_917b78c19c03_31 false false false false false false, check_917b78c19c03_31 false false false false false true, check_917b78c19c03_31 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第三十五条　违反本条例第二十九条第二款规定，施工单位未对因建设工程施工可能造成损害的综合管廊采取专项防护措施的，由住房建设行政主管部门责令限期改正；逾期未改正的，责令停业整顿，并处五万元以上十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_917b78c19c03_35 := inBand 5000000 10000000
theorem rule_917b78c19c03_35 (fen : Nat) :
    check_917b78c19c03_35 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_917b78c19c03_35 4999999, check_917b78c19c03_35 5000000, check_917b78c19c03_35 10000000, check_917b78c19c03_35 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第三十六条　违反本条例第三十一条规定，实施危害综合管廊安全行为的，由住房建设行政主管部门责令改正，按照下列规定处罚；构成犯罪的，依法追究刑事责任：
（一）违反第一项规定的，处三万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款；
（二）违反第三项规定的，处五千元以上一万元以下罚款；情节严重的，处一万元以上五万元以下罚款；
（三）违反第四项规定的，处二千元以上一万元以下罚款；
（四）违反第五项规定的，处五百元以上一千元以下罚款。
罚款区间 · 「三万元以上十万元以下罚款」
-/
def check_917b78c19c03_36 := inBand 3000000 10000000
theorem rule_917b78c19c03_36 (fen : Nat) :
    check_917b78c19c03_36 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000 :=
  offset_iff 3000000 10000000 fen (by decide)
example : (check_917b78c19c03_36 2999999, check_917b78c19c03_36 3000000, check_917b78c19c03_36 10000000, check_917b78c19c03_36 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文
第四十条　本条例自2021年8月1日起施行。
施行日 · 「本条例自2021年8月1日起施行。」
-/
def check_917b78c19c03_40 := reached 20210801
theorem rule_917b78c19c03_40 (d : Nat) (h : check_917b78c19c03_40 d) (later : Nat) (le : d ≤ later) :
    check_917b78c19c03_40 later := reached_later h le
example : ¬ check_917b78c19c03_40 20210731 ∧ check_917b78c19c03_40 20210801 := by
  unfold check_917b78c19c03_40 reached
  decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第四十八条　违反本条例规定，予以警告，责令改正，清除污物，并按下列规定处以罚款：
（一）随地吐痰、便溺的，处50元罚款；
（二）乱扔瓜果皮核、包装物、纸屑、烟头、口香糖等废弃物的，处10元以上20元以下罚款；
（三）乱倒垃圾、渣土、污水、粪便，乱弃动物尸体的，对个人处100元以上200元以下罚款，对单位处200元以上2000元以下罚款；
（四）擅自在建筑物、公共设施、树干上涂写、刻画和贴挂的，处100元以上500元以下罚款；
（五）在城市道路、广场抛撒、焚烧纸钱冥票的，处10元以上50元以下罚款。
罚款区间 · 「10元以上20元以下罚款」
-/
def check_1ea097c8c981_48 := inBand 1000 2000
theorem rule_1ea097c8c981_48 (fen : Nat) :
    check_1ea097c8c981_48 fen = true ↔ 1000 ≤ fen ∧ fen - 1000 ≤ 1000 :=
  offset_iff 1000 2000 fen (by decide)
example : (check_1ea097c8c981_48 999, check_1ea097c8c981_48 1000, check_1ea097c8c981_48 2000, check_1ea097c8c981_48 2001) =
    (false, true, true, false) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第四十九条　违反本条例规定，有下列行为之一的，责令改正，并处5元以上50元以下罚款：
（一）机动车污损不洁的；
（二）司乘人员沿途抛撒杂物的；
（三）将垃圾抛撒在垃圾收集容器外的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令改正，并处5元以上50元以下罚款：」
-/
def check_1ea097c8c981_49 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_1ea097c8c981_49 (x1 x2 x3 : Bool) :
    check_1ea097c8c981_49 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_1ea097c8c981_49, and_assoc]
example : (check_1ea097c8c981_49 false false false, check_1ea097c8c981_49 false false true, check_1ea097c8c981_49 true false false) =
    (false, true, true) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十条　违反本条例规定，有下列行为之一的，责令改正，并处50元以上500元以下罚款；有本条第二项、第六项和第八项行为之一，在责令改正期限内拒不改正的，城市管理部门可以组织清理，所需费用由责任人承担：
（一）未经批准在城市道路和公共场所散发宣传品、广告的；
（二）广告、画廊、牌匾、标语、霓虹灯、灯箱等破损、污浊或显示不全的；
（三）垃圾收集容器不密闭、乱摆乱放的；
（四）不履行清扫保洁责任，街道、公共厕所清扫保洁不符合要求的；
（五）市政公用设施损坏不及时维修、更换影响市容环境卫生的；
（六）封闭阳台不符合规定的；
（七）不按规定时间、区域及要求清除积雪、积冰的；
（八）停车场、点的环境卫生不符合规定的；
（九）在城市主要街道、文物园林景点、城市广场等场所，流动收购废旧物品的。
罚款区间 · 「50元以上500元以下罚款」
-/
def check_1ea097c8c981_50 := inBand 5000 50000
theorem rule_1ea097c8c981_50 (fen : Nat) :
    check_1ea097c8c981_50 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_1ea097c8c981_50 4999, check_1ea097c8c981_50 5000, check_1ea097c8c981_50 50000, check_1ea097c8c981_50 50001) =
    (false, true, true, false) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十一条　违反本条例规定，有下列行为之一的，按下列规定处罚：
（一）在街道两侧、公共场地堆放物料影响市容的，责令停止违法行为，限期清理，可以并处100元以上1000元以下罚款；
（二）临街建筑物的阳台、窗外、门前吊挂、堆放杂物、炉灶有碍市容的，责令限期改正；逾期未改正的，可以并处20元以上50元以下罚款；
（三）临街建筑物的搭建不符合市容环境卫生管理规定的，责令限期改正；逾期未改正的，可以并处50元以上200元以下罚款；
（四）沿街建设工程施工现场不按规定围挡的，责令改正，处20000元以上50000元以下罚款；拒不改正的，责令停工整治；
（五）车辆清洗、维修、装饰占用城市街道和其他公共场所的，责令停止违法行为，处100元以上500元以下罚款；
（六）擅自占用城市道路、广场、过街天桥、地下通道及其他公共场所堆放物料的，责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以并处100元以上1000元以下罚款；
（七）擅自占用城市道路、广场、过街天桥、地下通道及其他公共场所摆摊设点的，责令停止违法行为；拒不改正的，可以暂扣其兜售的物品及其装盛器具，并处20元以上200元以下罚款；
（八）未设置厨余垃圾集中收集设施的，责令立即改正，处1000元以上10000元以下罚款。
任一情形 · 「违反本条例规定，有下列行为之一的，按下列规定处罚：」
-/
def check_1ea097c8c981_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_1ea097c8c981_51 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_1ea097c8c981_51 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_1ea097c8c981_51, and_assoc]
example : (check_1ea097c8c981_51 false false false false false false false false, check_1ea097c8c981_51 false false false false false false false true, check_1ea097c8c981_51 true false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十三条　违反本条例规定，有下列行为之一的，责令限期改正，赔偿损失，并处2000元以上20000元以下罚款：
（一）损坏或者擅自拆除、移动、停用环境卫生设施的；
（二）配套环境卫生设施未经验收合格投入使用的。
任一情形 · 「违反本条例规定，有下列行为之一的，责令限期改正，赔偿损失，并处2000元以上20000元以下罚款：」
-/
def check_1ea097c8c981_53 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_1ea097c8c981_53 (x1 x2 : Bool) :
    check_1ea097c8c981_53 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_1ea097c8c981_53]
example : (check_1ea097c8c981_53 false false, check_1ea097c8c981_53 false true, check_1ea097c8c981_53 true false) =
    (false, true, true) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十五条　违反本条例规定，运载砂石、泥土、垃圾及其他散装物品和液体，未采取密闭或者其他措施防止泄漏遗撒的，处2000元以上20000元以下罚款；拒不改正的，车辆不得上道路行驶。
违反本条例规定，将运载的砂石、泥土、垃圾及其他散装物品和液体沿途泄漏遗撒的，责令清除，给予警告，处2000元以上10000元以下罚款。
违反本条例规定，在城市道路上作业超过规定的时限未清除渣土、污泥和垃圾的，责令限期改正，可以处500元以上5000元以下罚款；情节严重的，处5000元以上20000元以下罚款。
罚款区间 · 「2000元以上20000元以下罚款」
-/
def check_1ea097c8c981_55 := inBand 200000 2000000
theorem rule_1ea097c8c981_55 (fen : Nat) :
    check_1ea097c8c981_55 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (check_1ea097c8c981_55 199999, check_1ea097c8c981_55 200000, check_1ea097c8c981_55 2000000, check_1ea097c8c981_55 2000001) =
    (false, true, true, false) := by decide

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文
第五十六条　违反本条例规定，不履行市容环境卫生承包责任的，责令限期改正，对责任单位可以处200元以上500元以下罚款，对直接负责的主管人员和其他直接责任人员处50元罚款。
罚款区间 · 「200元以上500元以下罚款」
-/
def check_1ea097c8c981_56 := inBand 20000 50000
theorem rule_1ea097c8c981_56 (fen : Nat) :
    check_1ea097c8c981_56 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_1ea097c8c981_56 19999, check_1ea097c8c981_56 20000, check_1ea097c8c981_56 50000, check_1ea097c8c981_56 50001) =
    (false, true, true, false) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第十七条　禁止下列危害房屋使用安全的行为：
（一）未经原设计单位或者具有相应资质等级的设计单位提出设计方案，擅自拆除、破坏墙体、梁、板、墩、柱等主体和承重结构；
（二）拆改具有房屋抗震、防火整体功能的非承重结构；
（三）超标准加大房屋荷载；
（四）降低底层室内标高；
（五）安装设施、设备影响房屋结构安全；
（六）擅自改变房屋用途；
（七）开挖、扩建地下室；
（八）在屋面违章搭建；
（九）其他危及房屋使用安全的行为。
禁止行为 · 「禁止下列危害房屋使用安全的行为：」
-/
def check_6308d9e71cf0_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_6308d9e71cf0_17 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_6308d9e71cf0_17 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_6308d9e71cf0_17, and_assoc]
example : (check_6308d9e71cf0_17 false false false false false false false false false, check_6308d9e71cf0_17 false false false false false false false false true, check_6308d9e71cf0_17 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第二十五条　有下列情形之一，房屋使用安全责任人应当委托房屋安全鉴定：
（一）房屋地基基础、墙体或者其他承重构件有明显下沉、裂缝、变形、腐蚀等危险症状的；
（二）学校、医院、场馆、车站、商场等大中型公共建筑的使用年限达到设计使用年限三分之二的；
（三）其他可能危及公共安全的情形。
任一情形 · 「有下列情形之一，房屋使用安全责任人应当委托房屋安全鉴定：」
-/
def check_6308d9e71cf0_25 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_6308d9e71cf0_25 (x1 x2 x3 : Bool) :
    check_6308d9e71cf0_25 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_6308d9e71cf0_25, and_assoc]
example : (check_6308d9e71cf0_25 false false false, check_6308d9e71cf0_25 false false true, check_6308d9e71cf0_25 true false false) =
    (false, true, true) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第三十条　房屋安全鉴定机构应当自受理房屋安全鉴定委托之日起二个工作日内进行鉴定。有明显险情的房屋应当立即鉴定。鉴定期间不得停止正在采取的安全措施。
相关单位和个人应当协助、配合房屋安全鉴定，不得拒绝、阻挠。
工作日数余量 · 「自受理房屋安全鉴定委托之日起二个工作日内」
-/
def check_6308d9e71cf0_30 := remaining .workday 2
theorem rule_6308d9e71cf0_30 (used : Nat) :
    (∃ r : Int, check_6308d9e71cf0_30 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 2 :=
  remaining_iff .workday 2 used
example : (check_6308d9e71cf0_30 .workday 1, check_6308d9e71cf0_30 .workday 2, check_6308d9e71cf0_30 .workday 3, check_6308d9e71cf0_30 .day 2) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第三十三条　房屋安全鉴定委托人、房屋使用人或者利害关系人对房屋安全鉴定结论有异议的，可以向市房屋使用安全行政主管部门申请复核。市房屋使用安全行政主管部门应当自收到复核申请之日起三十日内组织相关专家进行复核，并出具复核结论。
日数余量 · 「自收到复核申请之日起三十日内」
-/
def check_6308d9e71cf0_33 := remaining .day 30
theorem rule_6308d9e71cf0_33 (used : Nat) :
    (∃ r : Int, check_6308d9e71cf0_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_6308d9e71cf0_33 .day 29, check_6308d9e71cf0_33 .day 30, check_6308d9e71cf0_33 .day 31, check_6308d9e71cf0_33 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第五十一条　违反本条例第十七条规定，没有设计方案擅自拆除、破坏墙体、梁、板、墩、柱等主体和承重结构的，由区县房屋使用安全行政主管部门或者开发区管理委员会依照国务院《建设工程质量管理条例》处罚；房屋建筑使用者在装修过程中擅自变动房屋建筑主体和承重结构的，由区县房屋使用安全行政主管部门或者开发区管理委员会责令改正，处五万元以上十万元以下罚款。
违反本条例第十七条第七项、第八项规定，开挖、扩建地下室或者在屋面违章搭建的，由区县城市管理综合执法主管部门依照《西安市城乡规划条例》处罚。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_6308d9e71cf0_51 := inBand 5000000 10000000
theorem rule_6308d9e71cf0_51 (fen : Nat) :
    check_6308d9e71cf0_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_6308d9e71cf0_51 4999999, check_6308d9e71cf0_51 5000000, check_6308d9e71cf0_51 10000000, check_6308d9e71cf0_51 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第五十二条　违反本条例第二十四条第二款规定，出具虚假鉴定结论的，由市房屋使用安全行政主管部门处一万元以上五万元以下罚款；对其直接负责的主管人员和其他直接责任人员处一千元以上五千元以下罚款。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6308d9e71cf0_52 := inBand 1000000 5000000
theorem rule_6308d9e71cf0_52 (fen : Nat) :
    check_6308d9e71cf0_52 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6308d9e71cf0_52 999999, check_6308d9e71cf0_52 1000000, check_6308d9e71cf0_52 5000000, check_6308d9e71cf0_52 5000001) =
    (false, true, true, false) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第五十三条　违反本条例第二十五条、第二十六条第一款规定，未委托房屋安全鉴定且危及公共安全的，由区县房屋使用安全行政主管部门或者开发区管理委员会责令改正；拒不改正的，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6308d9e71cf0_53 := inBand 100000 500000
theorem rule_6308d9e71cf0_53 (fen : Nat) :
    check_6308d9e71cf0_53 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6308d9e71cf0_53 99999, check_6308d9e71cf0_53 100000, check_6308d9e71cf0_53 500000, check_6308d9e71cf0_53 500001) =
    (false, true, true, false) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第五十四条　违反本条例第三十六条规定，将治理期间或者恢复正常使用前的危险房屋出租、出借的，由区县房屋使用安全行政主管部门或者开发区管理委员会责令改正；拒不改正的，对个人处一千元以上五千元以下罚款，对单位处一万元以上五万元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_6308d9e71cf0_54 := inBand 100000 500000
theorem rule_6308d9e71cf0_54 (fen : Nat) :
    check_6308d9e71cf0_54 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_6308d9e71cf0_54 99999, check_6308d9e71cf0_54 100000, check_6308d9e71cf0_54 500000, check_6308d9e71cf0_54 500001) =
    (false, true, true, false) := by decide

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文
第五十五条　违反本条例第四十条规定，拒绝或者未采取有效治理措施治理危险房屋，危及毗邻安全或者公共安全的，由区县房屋使用安全行政主管部门或者开发区管理委员会对个人处五千元以上一万元以下罚款，对单位处一万元以上五万元以下罚款；造成严重后果的，对个人处一万元以上五万元以下罚款，对单位处五万元以上十万元以下罚款。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_6308d9e71cf0_55 := inBand 500000 1000000
theorem rule_6308d9e71cf0_55 (fen : Nat) :
    check_6308d9e71cf0_55 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_6308d9e71cf0_55 499999, check_6308d9e71cf0_55 500000, check_6308d9e71cf0_55 1000000, check_6308d9e71cf0_55 1000001) =
    (false, true, true, false) := by decide

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文
第六条　房屋租赁实行登记备案制度。
房屋出租人应当在房屋租赁合同签订之日起三十日内，向市房屋行政管理部门的房屋租赁管理机构或者阎良区、临潼区、长安区、市辖县房屋行政管理部门（以下统称房屋租赁管理部门）登记备案。
以与他人合作、合伙、合资、联营或者承包给他人经营，变相出租、转租房屋的，按照房屋租赁进行登记管理。
日数余量 · 「三十日内」
-/
def check_43c3ff0b4ddb_6 := remaining .day 30
theorem rule_43c3ff0b4ddb_6 (used : Nat) :
    (∃ r : Int, check_43c3ff0b4ddb_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_43c3ff0b4ddb_6 .day 29, check_43c3ff0b4ddb_6 .day 30, check_43c3ff0b4ddb_6 .day 31, check_43c3ff0b4ddb_6 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文
第八条　有下列情形之一的房屋不得出租：
（一）无房屋所有权证或者其它合法权属证明的；
（二）共有房屋未取得其他共有人同意的；
（三）房屋权属有争议的；
（四）属于违法、违章建筑的；
（五）不符合房屋安全标准的；
（六）已抵押而未经抵押权人同意的；
（七）法律、法规规定不得出租房屋的其他情形。
任一情形 · 「有下列情形之一的房屋不得出租：」
-/
def check_43c3ff0b4ddb_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_43c3ff0b4ddb_8 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_43c3ff0b4ddb_8 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_43c3ff0b4ddb_8, and_assoc]
example : (check_43c3ff0b4ddb_8 false false false false false false false, check_43c3ff0b4ddb_8 false false false false false false true, check_43c3ff0b4ddb_8 true false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第三十七条　禁止下列损害城市污水处理和再生水利用设施的行为：
（一）擅自占压、拆卸、移动再生水利用设施；
（二）擅自接入再生水管网；
（三）向再生水管网排放污水、有毒有害物质；
（四）在污水处理和再生水利用设施的保护范围内挖坑取土、爆破、打桩、埋设线杆、植树、倾倒垃圾、堆物；
（五）其他损害城市污水处理和再生水利用设施的行为。
禁止行为 · 「禁止下列损害城市污水处理和再生水利用设施的行为：」
-/
def check_c71cad8116bb_37 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c71cad8116bb_37 (x1 x2 x3 x4 x5 : Bool) :
    check_c71cad8116bb_37 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c71cad8116bb_37, and_assoc]
example : (check_c71cad8116bb_37 false false false false false, check_c71cad8116bb_37 false false false false true, check_c71cad8116bb_37 true false false false false) =
    (false, true, true) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第四十条　建设单位有下列行为的，由水行政主管部门责令限期改正，处十万元以上二十万元以下罚款：
（一）违反本条例第十六条规定，在新建、改建、扩建项目中，没有配套建设再生水利用设施的；
（二）违反本条例第二十条规定，在污水处理设施和再生水利用设施竣工后，没有经过水行政主管部门、城市污水处理行政主管部门验收的。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_c71cad8116bb_40 := inBand 10000000 20000000
theorem rule_c71cad8116bb_40 (fen : Nat) :
    check_c71cad8116bb_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_c71cad8116bb_40 9999999, check_c71cad8116bb_40 10000000, check_c71cad8116bb_40 20000000, check_c71cad8116bb_40 20000001) =
    (false, true, true, false) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第四十一条　城市污水集中处理单位违反本条例第二十四条规定，擅自减量运行或者停止运行，未按照规定事先报告或者采取相应措施的，由水行政主管部门或城市污水处理行政主管部门责令改正，给予警告；逾期不改正或者造成严重后果的，处十万元以上五十万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_c71cad8116bb_41 := inBand 10000000 50000000
theorem rule_c71cad8116bb_41 (fen : Nat) :
    check_c71cad8116bb_41 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c71cad8116bb_41 9999999, check_c71cad8116bb_41 10000000, check_c71cad8116bb_41 50000000, check_c71cad8116bb_41 50000001) =
    (false, true, true, false) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第四十三条　违反本条例第三十一条规定，应当使用再生水而不使用的，由水行政主管部门责令改正、扣减其计划用水指标；拒不改正的，查封其取水设施或责成供水企业停止向其供水，对单位处一万元以上十万元以下罚款；对个人可处二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_c71cad8116bb_43 := inBand 1000000 10000000
theorem rule_c71cad8116bb_43 (fen : Nat) :
    check_c71cad8116bb_43 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_c71cad8116bb_43 999999, check_c71cad8116bb_43 1000000, check_c71cad8116bb_43 10000000, check_c71cad8116bb_43 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第四十四条　违反本条例第三十二条规定，再生水管道与生活饮用水管道连接的，由水行政主管部门责令拆除，处十万元以上五十万元以下罚款。给他人造成损失的，依法承担民事责任；构成犯罪的，由司法机关依法追究刑事责任。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_c71cad8116bb_44 := inBand 10000000 50000000
theorem rule_c71cad8116bb_44 (fen : Nat) :
    check_c71cad8116bb_44 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_c71cad8116bb_44 9999999, check_c71cad8116bb_44 10000000, check_c71cad8116bb_44 50000000, check_c71cad8116bb_44 50000001) =
    (false, true, true, false) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第四十五条　违反本条例第三十四条、第三十五条规定，占用污水处理设施或未经批准在其安全保护范围内违章施工的，由水行政主管部门或城市污水处理行政主管部门责令停止违法行为，采取补救措施，处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_c71cad8116bb_45 := inBand 2000000 10000000
theorem rule_c71cad8116bb_45 (fen : Nat) :
    check_c71cad8116bb_45 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_c71cad8116bb_45 1999999, check_c71cad8116bb_45 2000000, check_c71cad8116bb_45 10000000, check_c71cad8116bb_45 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文
第四十六条　违反本条例第三十七条规定，损害城市污水处理设施和再生水利用设施，危及设施安全的，由水行政主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_c71cad8116bb_46 := inBand 10000000 30000000
theorem rule_c71cad8116bb_46 (fen : Nat) :
    check_c71cad8116bb_46 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_c71cad8116bb_46 9999999, check_c71cad8116bb_46 10000000, check_c71cad8116bb_46 30000000, check_c71cad8116bb_46 30000001) =
    (false, true, true, false) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文
第十七条　执法人员在证据可能灭失或者以后难以取得的情况下，经城管执法部门负责人批准，可以将证据先行登记保存。
对先行登记保存的证据，应当在七日内作出处理决定。
日数余量 · 「七日内」
-/
def check_48651fa8bb4e_17 := remaining .day 7
theorem rule_48651fa8bb4e_17 (used : Nat) :
    (∃ r : Int, check_48651fa8bb4e_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_48651fa8bb4e_17 .day 6, check_48651fa8bb4e_17 .day 7, check_48651fa8bb4e_17 .day 8, check_48651fa8bb4e_17 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文
第二十一条　城管执法部门实施查封、扣押措施后，应当在三十日内对违法行为作出处理决定；情况复杂的，经城管执法部门负责人批准，可以延长三十日。逾期未作出处理决定的，应当将查封、扣押的工具、物品退还给当事人。
城管执法部门对查封、扣押的工具、物品，不得收取保管费。
城管执法部门决定解除查封、扣押的，应当及时通知当事人领取工具、物品，无法通知当事人的，应当发布公告通知。当事人应当在通知和公告规定的期限内领取，超过规定的期限延迟领取的，依法处理。
日数余量 · 「三十日内」
-/
def check_48651fa8bb4e_21 := remaining .day 30
theorem rule_48651fa8bb4e_21 (used : Nat) :
    (∃ r : Int, check_48651fa8bb4e_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_48651fa8bb4e_21 .day 29, check_48651fa8bb4e_21 .day 30, check_48651fa8bb4e_21 .day 31, check_48651fa8bb4e_21 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文
第二十五条　城管执法部门查处违法案件时，依照《中华人民共和国行政处罚法》规定，适用简易程序进行处罚的，可以当场作出处罚决定；适用一般程序进行处罚的，应当自立案之日起三十日内作出处罚决定。因特殊情况需要延长办案期限的，经城管执法部门负责人批准，可以延长三十日。
日数余量 · 「自立案之日起三十日内」
-/
def check_48651fa8bb4e_25 := remaining .day 30
theorem rule_48651fa8bb4e_25 (used : Nat) :
    (∃ r : Int, check_48651fa8bb4e_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_48651fa8bb4e_25 .day 29, check_48651fa8bb4e_25 .day 30, check_48651fa8bb4e_25 .day 31, check_48651fa8bb4e_25 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第三十条　城市绿地养护管理责任人应当按照城市绿化养护技术规范对树木进行修剪。
城市道路、铁路、公路两旁的树木生长影响架空线或者交通安全的，分别由城管、铁路、交通部门及时组织修剪。
有关单位为抢险救灾或者处理事故，可根据险情对树木先行修剪或者采取其他处理措施，在险情排除后七日内应当书面告知城市管理部门和养护管理责任人。
日数余量 · 「七日内」
-/
def check_b6800c02fabb_30 := remaining .day 7
theorem rule_b6800c02fabb_30 (used : Nat) :
    (∃ r : Int, check_b6800c02fabb_30 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_b6800c02fabb_30 .day 6, check_b6800c02fabb_30 .day 7, check_b6800c02fabb_30 .day 8, check_b6800c02fabb_30 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第三十一条　城市绿地范围内禁止下列行为：
（一）擅自搭建建筑物、构筑物和其他设施；
（二）借用树木作为支撑物或者固定物、在树木上悬挂物体；
（三）取土、焚烧，倾倒垃圾、有害液体或者堆放杂物；
（四）擅自设置广告、摆摊设点、停放车辆；
（五）擅自拆除绿篱、花坛或者铲除草坪；
（六）污染、损坏建筑小品及游艺、休息、浇灌、照明等绿化附属设施；
（七）其他损毁绿地地形、地貌、水体和植被的行为。
禁止行为 · 「城市绿地范围内禁止下列行为：」
-/
def check_b6800c02fabb_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_b6800c02fabb_31 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_b6800c02fabb_31 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_b6800c02fabb_31, and_assoc]
example : (check_b6800c02fabb_31 false false false false false false false, check_b6800c02fabb_31 false false false false false false true, check_b6800c02fabb_31 true false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第四十一条　违反本条例规定，有下列行为之一的，由城市管理部门按照下列规定处理；造成损失的，依法承担赔偿责任：
（一）擅自占用城市绿地或者期满后仍占用的，责令限期归还，恢复原状；逾期仍未归还或者不恢复原状的，按照占用面积每平方米每天处二十元罚款；
（二）非养护管理责任人，以修剪名义毁坏行道树的，责令停止侵害，可以并处每株五百元以上一千元以下罚款；造成树木死亡的，责令按规定补植树木，并处树木价值五倍罚款；
（三）擅自移植树木的，责令限期改正；无法改正的，责令补植移植株数三倍的树木；情节严重的，处所移植树木价值三倍罚款；
（四）擅自砍伐树木的，责令补植，处所砍伐树木价值五倍罚款。
罚款区间 · 「五百元以上一千元以下罚款」
-/
def check_b6800c02fabb_41 := inBand 50000 100000
theorem rule_b6800c02fabb_41 (fen : Nat) :
    check_b6800c02fabb_41 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000 :=
  offset_iff 50000 100000 fen (by decide)
example : (check_b6800c02fabb_41 49999, check_b6800c02fabb_41 50000, check_b6800c02fabb_41 100000, check_b6800c02fabb_41 100001) =
    (false, true, true, false) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第四十四条　违反本条例第二十三条规定，未达到覆土厚度要求，影响乔木正常生长的，由城市管理部门责令限期改正；逾期不改正的，由城市管理部门督促改正，并处二万元以上十万元以下罚款。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def check_b6800c02fabb_44 := inBand 2000000 10000000
theorem rule_b6800c02fabb_44 (fen : Nat) :
    check_b6800c02fabb_44 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (check_b6800c02fabb_44 1999999, check_b6800c02fabb_44 2000000, check_b6800c02fabb_44 10000000, check_b6800c02fabb_44 10000001) =
    (false, true, true, false) := by decide

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文
第四十五条　违反本条例第三十一条规定的，由城市管理部门责令停止侵害、恢复原状，并可以按照下列规定处以罚款；造成损失的，依法赔偿损失：
（一）擅自搭建建筑物、构筑物和其他设施的，处五千元以上五万元以下罚款；
（二）借用树木作为支撑物或者固定物、在树木上悬挂物体的，处一百元以上五百元以下罚款；
（三）倾倒垃圾、有害液体或者堆放杂物的，处三百元以上三千元以下罚款；
（四）取土、焚烧的，处一千元以上五千元以下罚款；
（五）擅自设置广告的，处一千元以上五千元以下罚款；
（六）擅自拆除绿篱、花坛或者铲除草坪的，责令限期恢复，并处每平方米五百元以上一千元以下罚款；
（七）摆摊设点、停放车辆或者污染、损坏建筑小品及游艺、休息、浇灌、照明等绿化附属设施的，处三百元以上三千元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_b6800c02fabb_45 := inBand 500000 5000000
theorem rule_b6800c02fabb_45 (fen : Nat) :
    check_b6800c02fabb_45 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_b6800c02fabb_45 499999, check_b6800c02fabb_45 500000, check_b6800c02fabb_45 5000000, check_b6800c02fabb_45 5000001) =
    (false, true, true, false) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第二十八条　在控制保护区内进行下列施工作业活动，需要申请行政许可的，有关行政管理部门应当在作出行政许可前，书面征求城市轨道交通管理机构意见；不需要行政许可的，施工单位和个人应当在施工作业前，书面告知城市轨道交通管理机构：
（一）新建、扩建、改建或者拆除建筑物、构筑物；
（二）从事基坑（槽）开挖、挖掘、桩基础施工、顶进、爆破、地基加固、灌浆、锚杆、钻探作业；
（三）修建塘堰、开挖河道水渠、采石挖砂、打井取水、地下采水；
（四）敷设管线或者设置跨线等架空作业；
（五）在过河隧道段疏浚河道、渠道的作业；
（六）其他可能危害城市轨道交通设施的作业。
城市轨道交通管理机构接到书面征求意见书后，应当在五个工作日内作出书面答复。
工作日数余量 · 「五个工作日内」
-/
def check_8b2372de0ece_28 := remaining .workday 5
theorem rule_8b2372de0ece_28 (used : Nat) :
    (∃ r : Int, check_8b2372de0ece_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_8b2372de0ece_28 .workday 4, check_8b2372de0ece_28 .workday 5, check_8b2372de0ece_28 .workday 6, check_8b2372de0ece_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第三十四条　禁止下列危害城市轨道交通设施安全的行为：
（一）非紧急状态下动用应急装置或者安全装置；
（二）损坏车辆、隧道、轨道及其设备、路基、桥梁、轨道封闭网、平交道口、车站等设施设备；
（三）损坏和干扰机电设备、通信信号系统、供电系统、防护监视系统；
（四）毁损、遮盖或者移动安全、消防警示标志和疏散导向、站牌等标志；
（五）在高架道路（含桥梁）上钻孔打眼，私搭电线及其他承力绳索；
（六）其他危害城市轨道交通设施安全的行为。
禁止行为 · 「禁止下列危害城市轨道交通设施安全的行为：」
-/
def check_8b2372de0ece_34 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8b2372de0ece_34 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8b2372de0ece_34 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8b2372de0ece_34, and_assoc]
example : (check_8b2372de0ece_34 false false false false false false, check_8b2372de0ece_34 false false false false false true, check_8b2372de0ece_34 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第四十四条　禁止下列影响城市轨道交通运营秩序和安全的行为：
（一）非法拦截列车；
（二）强行上下列车；
（三）擅自进入轨道、隧道等禁止进入的区域；
（四）擅自在城市轨道交通设施内派发物品、进行广告宣传或者从事销售活动；
（五）擅自在城市轨道交通设施范围内进行拍摄电影、电视剧等非营运活动；
（六）使用滑轮鞋、滑板等进站、乘车；
（七）携带自行车等交通工具进站、乘车；
（八）携带充气气球、尖锐物品、易污损、有严重异味、无包装易碎物品进站、乘车；
（九）携带动物进站、乘车；
（十）在车站或者车厢内打闹嬉戏、大声喧哗；
（十一）在车站或者其他城市轨道交通设施内滞留、乞讨、卖艺、捡拾垃圾；
（十二）其他影响城市轨道交通运营秩序的行为。
禁止行为 · 「禁止下列影响城市轨道交通运营秩序和安全的行为：」
-/
def check_8b2372de0ece_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10 || x11 || x12
theorem rule_8b2372de0ece_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 : Bool) :
    check_8b2372de0ece_44 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false ∧ x11 = false ∧ x12 = false := by
  simp [check_8b2372de0ece_44, and_assoc]
example : (check_8b2372de0ece_44 false false false false false false false false false false false false, check_8b2372de0ece_44 false false false false false false false false false false false true, check_8b2372de0ece_44 true false false false false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第六十条　违反本条例第三十条规定，施工单位在保护区内进行作业未制定安全防护方案的，由城市轨道交通管理机构给予警告，责令限期改正，并可处以一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_8b2372de0ece_60 := inBand 1000000 3000000
theorem rule_8b2372de0ece_60 (fen : Nat) :
    check_8b2372de0ece_60 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_8b2372de0ece_60 999999, check_8b2372de0ece_60 1000000, check_8b2372de0ece_60 3000000, check_8b2372de0ece_60 3000001) =
    (false, true, true, false) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第六十三条　违反本条例第三十六条、第四十三条、第四十九条、第五十二条、第五十四条、第五十五条、第五十六条规定，城市轨道交通建设、经营单位有下列行为之一的，法律、法规有规定的，依法进行处理；没有规定的，由城市轨道交通管理机构责令改正，予以警告，并可处以五千元以上五万元以下罚款；构成犯罪的，依法追究刑事责任：
（一）未定期对从业人员进行培训考核的；
（二）未按照国家有关标准及统一规范设置城市轨道交通指引导向和安全警示标志的；
（三）未保持运营设施完好、正常运行的；
（四）停止线路运营或者部分路段运营时，未及时向城市轨道交通管理机构报告的；
（五）未加强治安和消防安全检查，及时发现和消除安全隐患的；
（六）未配置消防、防爆、防毒、报警、救援、疏散照明、逃生、防护监视等器材和设备，并保持其完好有效的；
（七）未制定城市轨道交通建设、运营突发事件应急处置方案的；
（八）在客流量激增或者发生突发事件时，未采取应急措施的。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_8b2372de0ece_63 := inBand 500000 5000000
theorem rule_8b2372de0ece_63 (fen : Nat) :
    check_8b2372de0ece_63 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_8b2372de0ece_63 499999, check_8b2372de0ece_63 500000, check_8b2372de0ece_63 5000000, check_8b2372de0ece_63 5000001) =
    (false, true, true, false) := by decide

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文
第六十五条　违反本条例第四十五条规定，对影响城市轨道交通公共场所、环境卫生和妨碍他人乘车行为的，由城市轨道交通经营单位责令改正，并给予警告或者处以二十元以上一百元以下罚款。
罚款区间 · 「二十元以上一百元以下罚款」
-/
def check_8b2372de0ece_65 := inBand 2000 10000
theorem rule_8b2372de0ece_65 (fen : Nat) :
    check_8b2372de0ece_65 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 8000 :=
  offset_iff 2000 10000 fen (by decide)
example : (check_8b2372de0ece_65 1999, check_8b2372de0ece_65 2000, check_8b2372de0ece_65 10000, check_8b2372de0ece_65 10001) =
    (false, true, true, false) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第十条　在城市饮用水地下水源二级保护区内禁止下列行为：
（一）未做防渗处理的污水管道穿越保护区，利用渗坑、渗井、渠道等排放有毒有害污水；
（二）弃置、倾倒、掩埋城市垃圾、工业废渣及其他有毒有害废弃物；
（三）设置无防渗漏设施的城市垃圾、工业废渣、粪便和其他有毒有害废弃物的消纳场所；
（四）新建、改建、扩建排放污染物的建设项目；
（五）使用未经净化的污水灌溉农田；
（六）使用或者丢弃农药及超标准施用化肥；
（七）设置排污口及其他可能污染水源的行为；
（八）建造坟墓，丢弃或者掩埋动物尸体以及含病原体的其他废物；
（九）法律法规禁止的其他行为。
禁止行为 · 「在城市饮用水地下水源二级保护区内禁止下列行为：」
-/
def check_db0e6432d667_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9
theorem rule_db0e6432d667_10 (x1 x2 x3 x4 x5 x6 x7 x8 x9 : Bool) :
    check_db0e6432d667_10 x1 x2 x3 x4 x5 x6 x7 x8 x9 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false := by
  simp [check_db0e6432d667_10, and_assoc]
example : (check_db0e6432d667_10 false false false false false false false false false, check_db0e6432d667_10 false false false false false false false false true, check_db0e6432d667_10 true false false false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第十一条　在城市饮用水地下水源一级保护区内，除遵守二级保护区的禁止性规定外，还应禁止下列行为：
（一）从事农牧业活动；
（二）进行游乐活动；
（三）堆放可能造成水源污染的物品；
（四）进行与取水和保护水源无关的建设及其他可能污染水源的活动；
（五）法律法规禁止的其他行为。
禁止行为 · 「在城市饮用水地下水源一级保护区内，除遵守二级保护区的禁止性规定外，还应禁止下列行为：」
-/
def check_db0e6432d667_11 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_db0e6432d667_11 (x1 x2 x3 x4 x5 : Bool) :
    check_db0e6432d667_11 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_db0e6432d667_11, and_assoc]
example : (check_db0e6432d667_11 false false false false false, check_db0e6432d667_11 false false false false true, check_db0e6432d667_11 true false false false false) =
    (false, true, true) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第十四条　在城市饮用水地表水源准保护区内，禁止下列行为：
（一）破坏水源、植被、护岸林以及其他破坏水生态环境的行为；
（二）储存、堆放、掩埋城市垃圾、工业废渣、粪便及其他有毒有害废弃物；
（三）倾倒、排放含有汞、镉、铬、砷、铅、镍、苯并芘、氰化物、黄磷等可溶性剧毒废渣和污水；
（四）排放油类、酸液、碱液及其他剧毒废液和含放射性物质的废水；
（五）清洗装储油类及其他有毒物品的车辆和容器；
（六）新建、扩建化工、电镀、造纸、冶炼、印染、制革、炼油及其他有严重污染的建设项目；
（七）法律法规禁止的其他行为。
禁止行为 · 「在城市饮用水地表水源准保护区内，禁止下列行为：」
-/
def check_db0e6432d667_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_db0e6432d667_14 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_db0e6432d667_14 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_db0e6432d667_14, and_assoc]
example : (check_db0e6432d667_14 false false false false false false false, check_db0e6432d667_14 false false false false false false true, check_db0e6432d667_14 true false false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第十五条　在城市饮用水地表水源二级保护区内，除遵守准保护区的禁止性规定外，还应禁止下列行为：
（一）新建、改建、扩建向水源排放污染物的建设项目；
（二）设置排污口；
（三）开采加工金矿、铁矿及其他矿产和石料；
（四）设置畜禽养殖场、养殖小区；
（五）建立墓地；
（六）法律法规禁止的其他行为。
禁止行为 · 「在城市饮用水地表水源二级保护区内，除遵守准保护区的禁止性规定外，还应禁止下列行为：」
-/
def check_db0e6432d667_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_db0e6432d667_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_db0e6432d667_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_db0e6432d667_15, and_assoc]
example : (check_db0e6432d667_15 false false false false false false, check_db0e6432d667_15 false false false false false true, check_db0e6432d667_15 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第十六条　在城市饮用水地表水源一级保护区内，除遵守准保护区、二级保护区的禁止性规定外，还应禁止下列行为：
（一）露营、野炊、旅游、游泳等游乐活动；
（二）洗刷车辆、衣物及其他物品；
（三）毒鱼、炸鱼、电鱼、钓鱼，从事养殖业；
（四）向水体抛撒杂物；
（五）进行与取水和保护水源无关的建设及其他可能污染水源的活动；
（六）法律法规禁止的其他行为。
禁止行为 · 「在城市饮用水地表水源一级保护区内，除遵守准保护区、二级保护区的禁止性规定外，还应禁止下列行为：」
-/
def check_db0e6432d667_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_db0e6432d667_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_db0e6432d667_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_db0e6432d667_16, and_assoc]
example : (check_db0e6432d667_16 false false false false false false, check_db0e6432d667_16 false false false false false true, check_db0e6432d667_16 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第三十一条　违反本条例第十条（一）项规定的，由生态环境行政主管部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_db0e6432d667_31 := inBand 10000000 100000000
theorem rule_db0e6432d667_31 (fen : Nat) :
    check_db0e6432d667_31 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_db0e6432d667_31 9999999, check_db0e6432d667_31 10000000, check_db0e6432d667_31 100000000, check_db0e6432d667_31 100000001) =
    (false, true, true, false) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第三十二条　违反本条例第十条（二）项和第十四条（二）、（五）项规定的，由生态环境行政主管部门责令停止违法行为，限期采取治理措施，消除污染，处二万元以上二十万元以下罚款；逾期不采取治理措施的，生态环境行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_db0e6432d667_32 := inBand 2000000 20000000
theorem rule_db0e6432d667_32 (fen : Nat) :
    check_db0e6432d667_32 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_db0e6432d667_32 1999999, check_db0e6432d667_32 2000000, check_db0e6432d667_32 20000000, check_db0e6432d667_32 20000001) =
    (false, true, true, false) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第三十三条　违反本条例第十条（三）项和第十四条（三）、（四）项规定的，由生态环境行政主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上一百万元以下罚款；逾期不采取治理措施的，生态环境行政主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_db0e6432d667_33 := inBand 10000000 100000000
theorem rule_db0e6432d667_33 (fen : Nat) :
    check_db0e6432d667_33 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_db0e6432d667_33 9999999, check_db0e6432d667_33 10000000, check_db0e6432d667_33 100000000, check_db0e6432d667_33 100000001) =
    (false, true, true, false) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第三十五条　违反本条例第二十五条规定，破坏城市饮用水源环境保护标志和设施的，由生态环境行政主管部门责令停止违法行为，限期恢复原状；情节严重的，对个人处五百元以上二千元以下罚款，对单位处二千元以上二万元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_db0e6432d667_35 := inBand 50000 200000
theorem rule_db0e6432d667_35 (fen : Nat) :
    check_db0e6432d667_35 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_db0e6432d667_35 49999, check_db0e6432d667_35 50000, check_db0e6432d667_35 200000, check_db0e6432d667_35 200001) =
    (false, true, true, false) := by decide

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文
第三十六条　违反本条例规定，在饮用水水源保护区内设置排污口的，由市或者区县人民政府责令限期拆除，处十万元以上五十万元以下罚款；逾期不拆除的，强制拆除，所需费用由违法者承担，处五十万元以上一百万元以下罚款，并可以责令停产整治。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_db0e6432d667_36 := inBand 10000000 50000000
theorem rule_db0e6432d667_36 (fen : Nat) :
    check_db0e6432d667_36 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_db0e6432d667_36 9999999, check_db0e6432d667_36 10000000, check_db0e6432d667_36 50000000, check_db0e6432d667_36 50000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第六十五条　违反本条例第二十二条第一款、第二十三条第三款、第二十四条第一款规定，有下列行为之一的，由生态环境主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
（一）超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的；
（二）通过逃避监管的方式排放大气污染物的；
（三）未依法取得排污许可证排放大气污染物的。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_cb6296618fdc_65 := inBand 10000000 100000000
theorem rule_cb6296618fdc_65 (fen : Nat) :
    check_cb6296618fdc_65 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_cb6296618fdc_65 9999999, check_cb6296618fdc_65 10000000, check_cb6296618fdc_65 100000000, check_cb6296618fdc_65 100000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第六十六条　违反本条例第二十二条第二款、第三款规定，以拒绝进入现场等方式拒不接受生态环境主管部门及其环境执法机构或者其他负有大气环境保护监督管理职责的部门的监督检查，或者在接受监督检查时弄虚作假的，由生态环境主管部门或者其他负有大气环境保护监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_cb6296618fdc_66 := inBand 2000000 20000000
theorem rule_cb6296618fdc_66 (fen : Nat) :
    check_cb6296618fdc_66 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cb6296618fdc_66 1999999, check_cb6296618fdc_66 2000000, check_cb6296618fdc_66 20000000, check_cb6296618fdc_66 20000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第六十七条　违反本条例第二十七条、第二十八条第一款规定，有下列行为之一的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治：
（一）未按照规定设置监测点位、采样平台的；
（二）未按照规定安装、使用自动监测设备的；
（三）自动监测设备未按照规定与监控平台联网或者不能正常运行、传输数据的。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_cb6296618fdc_67 := inBand 2000000 20000000
theorem rule_cb6296618fdc_67 (fen : Nat) :
    check_cb6296618fdc_67 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cb6296618fdc_67 1999999, check_cb6296618fdc_67 2000000, check_cb6296618fdc_67 20000000, check_cb6296618fdc_67 20000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第六十八条　违反本条例第四十条第二款规定，在高污染燃料禁燃区内，销售高污染燃料的，由市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下罚款；在高污染燃料禁燃区内，新建、扩建燃用高污染燃料的设施，或者未按照规定停止燃用高污染燃料的，由生态环境主管部门没收燃用高污染燃料的设施，并处二万元以上二十万元以下罚款。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_cb6296618fdc_68 := inBand 2000000 20000000
theorem rule_cb6296618fdc_68 (fen : Nat) :
    check_cb6296618fdc_68 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cb6296618fdc_68 1999999, check_cb6296618fdc_68 2000000, check_cb6296618fdc_68 20000000, check_cb6296618fdc_68 20000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第六十九条　违反本条例第四十七条规定，产生含挥发性有机物废气的生产和服务活动，未在密闭空间或者设备中进行，未按照规定安装、使用污染防治设施，或者未采取减少废气排放措施的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_cb6296618fdc_69 := inBand 2000000 20000000
theorem rule_cb6296618fdc_69 (fen : Nat) :
    check_cb6296618fdc_69 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cb6296618fdc_69 1999999, check_cb6296618fdc_69 2000000, check_cb6296618fdc_69 20000000, check_cb6296618fdc_69 20000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十条　违反本条例第四十九条规定，未按照国家有关规定安装并正常使用油气回收装置的，由生态环境主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
罚款区间 · 「二万元以上二十万元以下罚款」
-/
def check_cb6296618fdc_70 := inBand 2000000 20000000
theorem rule_cb6296618fdc_70 (fen : Nat) :
    check_cb6296618fdc_70 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_cb6296618fdc_70 1999999, check_cb6296618fdc_70 2000000, check_cb6296618fdc_70 20000000, check_cb6296618fdc_70 20000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十二条　违反本条例第五十二条第二款规定，从事畜禽规模养殖未及时收集、贮存、利用或者处置养殖过程中产生的畜禽粪污等固体废物的，由生态环境主管部门责令改正，可以处五千元以上十万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
罚款区间 · 「五千元以上十万元以下罚款」
-/
def check_cb6296618fdc_72 := inBand 500000 10000000
theorem rule_cb6296618fdc_72 (fen : Nat) :
    check_cb6296618fdc_72 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 9500000 :=
  offset_iff 500000 10000000 fen (by decide)
example : (check_cb6296618fdc_72 499999, check_cb6296618fdc_72 500000, check_cb6296618fdc_72 10000000, check_cb6296618fdc_72 10000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十三条　违反本条例第五十五条第一款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由城市管理综合执法主管部门责令改正；拒不改正的，予以关闭，并处五万元以上十万元以下罚款。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_cb6296618fdc_73 := inBand 5000000 10000000
theorem rule_cb6296618fdc_73 (fen : Nat) :
    check_cb6296618fdc_73 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_cb6296618fdc_73 4999999, check_cb6296618fdc_73 5000000, check_cb6296618fdc_73 10000000, check_cb6296618fdc_73 10000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十四条　违反本条例第五十八条规定，在区县人民政府和开发区管理委员会划定的禁止区域露天烧烤食品、骑墙烧烤食品或者为露天烧烤食品、骑墙烧烤食品提供场地的，由城市管理综合执法主管部门责令改正，没收烧烤工具和违法所得，并处五百元以上二万元以下罚款。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_cb6296618fdc_74 := inBand 50000 2000000
theorem rule_cb6296618fdc_74 (fen : Nat) :
    check_cb6296618fdc_74 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_cb6296618fdc_74 49999, check_cb6296618fdc_74 50000, check_cb6296618fdc_74 2000000, check_cb6296618fdc_74 2000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十五条　违反本条例第六十条第一款规定，在人口集中地区和其他依法需要特殊保护的区域内，焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质的，由城市管理综合执法主管部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_cb6296618fdc_75 := inBand 1000000 10000000
theorem rule_cb6296618fdc_75 (fen : Nat) :
    check_cb6296618fdc_75 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cb6296618fdc_75 999999, check_cb6296618fdc_75 1000000, check_cb6296618fdc_75 10000000, check_cb6296618fdc_75 10000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十六条　违反本条例第六十一条第一款规定，未采取措施防止排放恶臭气体的，由生态环境主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_cb6296618fdc_76 := inBand 1000000 10000000
theorem rule_cb6296618fdc_76 (fen : Nat) :
    check_cb6296618fdc_76 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_cb6296618fdc_76 999999, check_cb6296618fdc_76 1000000, check_cb6296618fdc_76 10000000, check_cb6296618fdc_76 10000001) =
    (false, true, true, false) := by decide

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文
第七十八条　违反本条例规定，企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
（一）超过大气污染物排放标准或者超过重点大气污染物排放总量控制指标排放大气污染物的；
（二）通过逃避监管的方式排放大气污染物的；
（三）未依法取得排污许可证排放大气污染物的。
任一情形 · 「违反本条例规定，企业事业单位和其他生产经营者有下列行为之一，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：」
-/
def check_cb6296618fdc_78 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_cb6296618fdc_78 (x1 x2 x3 : Bool) :
    check_cb6296618fdc_78 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_cb6296618fdc_78, and_assoc]
example : (check_cb6296618fdc_78 false false false, check_cb6296618fdc_78 false false true, check_cb6296618fdc_78 true false false) =
    (false, true, true) := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文
第二十一条　需要应急使用住宅专项维修资金对共用消防设施进行维修、更新、改造的，业主大会、业主委员会或者物业管理委员会，应当在收到消防救援部门或者公安派出所出具的整改通知书后三个工作日内依法提出使用申请。收到申请的部门应当在五个工作日内审核处理。
市人民政府应当简化住宅专项维修资金应急使用程序，提高应急维修共用消防设施效率。
工作日数余量 · 「三个工作日内」
-/
def check_077758eb21d3_21 := remaining .workday 3
theorem rule_077758eb21d3_21 (used : Nat) :
    (∃ r : Int, check_077758eb21d3_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_077758eb21d3_21 .workday 2, check_077758eb21d3_21 .workday 3, check_077758eb21d3_21 .workday 4, check_077758eb21d3_21 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文
第三十一条　本规定自2026年4月1日起施行。
施行日 · 「本规定自2026年4月1日起施行。」
-/
def check_077758eb21d3_31 := reached 20260401
theorem rule_077758eb21d3_31 (d : Nat) (h : check_077758eb21d3_31 d) (later : Nat) (le : d ≤ later) :
    check_077758eb21d3_31 later := reached_later h le
example : ¬ check_077758eb21d3_31 20260331 ∧ check_077758eb21d3_31 20260401 := by
  unfold check_077758eb21d3_31 reached
  decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文
第三十八条　实施书面监察，市节能监察机构应当将实施监察的依据、内容、时间和需要报送资料的名称及其他要求等事项，书面通知被监察单位。被监察单位应当按照要求如实报送材料。
市节能监察机构应当在二十个工作日内对被监察单位报送材料的完整性、真实性，以及是否符合节能法律、法规和强制性节能标准等情况进行审查。发现被监察单位所报材料信息不完整的，可以要求被监察单位在五个工作日内补充完善或者书面说明。
工作日数余量 · 「二十个工作日内」
-/
def check_a705fd01a9b7_38 := remaining .workday 20
theorem rule_a705fd01a9b7_38 (used : Nat) :
    (∃ r : Int, check_a705fd01a9b7_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_a705fd01a9b7_38 .workday 19, check_a705fd01a9b7_38 .workday 20, check_a705fd01a9b7_38 .workday 21, check_a705fd01a9b7_38 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文
第三十九条　有下列情形之一的，市节能监察机构应当实施现场监察：
（一）节能监察计划规定应当进行现场监察的；
（二）书面监察发现涉嫌违法违规的；
（三）需要对被监察单位的能源利用状况进行现场监测的；
（四）需要现场确认被监察单位落实限期整改通知书要求的；
（五）被监察单位主要用能设备、生产工艺或者能源利用状况发生重大变化影响节能的；
（六）对举报或者投诉内容需要现场核实的；
（七）应当实施现场节能监察的其他情形。
任一情形 · 「有下列情形之一的，市节能监察机构应当实施现场监察：」
-/
def check_a705fd01a9b7_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_a705fd01a9b7_39 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_a705fd01a9b7_39 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_a705fd01a9b7_39, and_assoc]
example : (check_a705fd01a9b7_39 false false false false false false false, check_a705fd01a9b7_39 false false false false false false true, check_a705fd01a9b7_39 true false false false false false false) =
    (false, true, true) := by decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文
第四十一条　被监察单位有违反节能法律、法规和强制性节能标准行为的，市节能监察机构应当依法下达限期整改通知书，并在节能监察活动结束后十五日内送达被监察单位。整改期限一般不超过六个月，经被监察单位申请，市节能监察机构认为确需延长整改期限的，延期最长不得超过三个月。
市节能监察机构在作出限期整改通知书前，应当充分听取被监察单位的意见，对被监察单位提出的事实、理由和证据进行复核。被监察单位提出的事实、理由和证据成立的，应当予以采纳。
日数余量 · 「十五日内」
-/
def check_a705fd01a9b7_41 := remaining .day 15
theorem rule_a705fd01a9b7_41 (used : Nat) :
    (∃ r : Int, check_a705fd01a9b7_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_a705fd01a9b7_41 .day 14, check_a705fd01a9b7_41 .day 15, check_a705fd01a9b7_41 .day 16, check_a705fd01a9b7_41 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文
第四十六条　工业企业有下列情形之一的，由工业信息行政部门和相关部门依据职权，依照《中华人民共和国节约能源法》等法律、法规规定处罚：
（一）用能不符合强制性能耗限额和能效标准的；
（二）能源统计和能源计量不符合国家有关要求的；
（三）能源数据弄虚作假的；
（四）生产、使用国家明令淘汰的高耗能落后用能产品、设备和生产工艺的；
（五）违反节能法律、法规的其他情形。
任一情形 · 「工业企业有下列情形之一的，由工业信息行政部门和相关部门依据职权，依照《中华人民共和国节约能源法》等法律、法规规定处罚：」
-/
def check_a705fd01a9b7_46 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_a705fd01a9b7_46 (x1 x2 x3 x4 x5 : Bool) :
    check_a705fd01a9b7_46 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_a705fd01a9b7_46, and_assoc]
example : (check_a705fd01a9b7_46 false false false false false, check_a705fd01a9b7_46 false false false false true, check_a705fd01a9b7_46 true false false false false) =
    (false, true, true) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第三十二条　禁止在城市桥涵及其保护范围内实施下列行为：
（一）修建建筑物、构筑物；
（二）挖砂、取土、爆破、取石、打井、倾倒垃圾；
（三）存放有毒有害、易燃易爆等违禁物品；
（四）擅自在桥涵设施上装置其他设施；
（五）其他损害城市桥涵的行为。
禁止行为 · 「禁止在城市桥涵及其保护范围内实施下列行为：」
-/
def check_138cc67b1861_32 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_138cc67b1861_32 (x1 x2 x3 x4 x5 : Bool) :
    check_138cc67b1861_32 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_138cc67b1861_32, and_assoc]
example : (check_138cc67b1861_32 false false false false false, check_138cc67b1861_32 false false false false true, check_138cc67b1861_32 true false false false false) =
    (false, true, true) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第五十三条　禁止下列损害城市照明设施的行为：
（一）偷盗、损坏照明设施及附属设施；
（二）擅自迁移、拆卸、改动城市道路照明设施；
（三）在城市照明设施安全距离范围内，擅自植树、挖坑取土、设置其他物体，或者倾倒含酸、碱、盐等具有腐蚀性的废液、废渣；
（四）擅自在城市照明设施上架设线缆或者接用电源；
（五）擅自在城市照明设施上张贴、悬挂、设置宣传品、广告；
（六）其他损害城市照明设施的行为。
禁止行为 · 「禁止下列损害城市照明设施的行为：」
-/
def check_138cc67b1861_53 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_138cc67b1861_53 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_138cc67b1861_53 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_138cc67b1861_53, and_assoc]
example : (check_138cc67b1861_53 false false false false false false, check_138cc67b1861_53 false false false false false true, check_138cc67b1861_53 true false false false false false) =
    (false, true, true) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第五十五条　违反本条例第二十一条第一款、第二十四条第一款、第二十五条规定，未经批准占用、挖掘城市道路、桥涵的，责令限期改正，可以处五十元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款；造成重大危害后果的，处一万元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五十元以上一千元以下罚款」
-/
def check_138cc67b1861_55 := inBand 5000 100000
theorem rule_138cc67b1861_55 (fen : Nat) :
    check_138cc67b1861_55 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000 :=
  offset_iff 5000 100000 fen (by decide)
example : (check_138cc67b1861_55 4999, check_138cc67b1861_55 5000, check_138cc67b1861_55 100000, check_138cc67b1861_55 100001) =
    (false, true, true, false) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第五十六条　违反本条例第二十四条第二款规定，因紧急抢修挖掘城市道路、桥涵未在规定时间补办手续的，责令限期改正，可以处五百元以上二万元以下罚款；造成损失的，依法承担赔偿责任。
罚款区间 · 「五百元以上二万元以下罚款」
-/
def check_138cc67b1861_56 := inBand 50000 2000000
theorem rule_138cc67b1861_56 (fen : Nat) :
    check_138cc67b1861_56 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000 :=
  offset_iff 50000 2000000 fen (by decide)
example : (check_138cc67b1861_56 49999, check_138cc67b1861_56 50000, check_138cc67b1861_56 2000000, check_138cc67b1861_56 2000001) =
    (false, true, true, false) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第五十七条　违反本条例规定，有下列行为之一的，责令限期改正，可以处五百元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款：
（一）未按规定设置明显标志和安全防围设施的；
（二）依附于城市道路建设各种管线设施未按照规定办理批准手续的；
（三）挖掘城市道路、桥涵不遵守相关规定，损害、侵占城市道路、桥涵的；
（四）产权单位未按规定设置标识或者设施缺失、损坏未及时补缺、修复的；
（五）驾驶机动车在桥梁或者非指定的城市道路上试刹车的；
（六）在城市桥涵保护范围内从事危害城市桥涵相关活动的；
（七）利用城市桥梁下空间设置停车场，不遵守相关保护规定，损害、侵占城市桥涵的。
罚款区间 · 「五百元以上五千元以下罚款」
-/
def check_138cc67b1861_57 := inBand 50000 500000
theorem rule_138cc67b1861_57 (fen : Nat) :
    check_138cc67b1861_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_138cc67b1861_57 49999, check_138cc67b1861_57 50000, check_138cc67b1861_57 500000, check_138cc67b1861_57 500001) =
    (false, true, true, false) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第五十八条　违反本条例第三十一条第二款规定，在城市道路、桥涵上倾倒污水、晾晒碾打农作物的，责令停止违法行为，给予警告，并可以处五十元以上五百元以下罚款；情节严重的，处五百元以上五千元以下罚款。
罚款区间 · 「五十元以上五百元以下罚款」
-/
def check_138cc67b1861_58 := inBand 5000 50000
theorem rule_138cc67b1861_58 (fen : Nat) :
    check_138cc67b1861_58 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (check_138cc67b1861_58 4999, check_138cc67b1861_58 5000, check_138cc67b1861_58 50000, check_138cc67b1861_58 50001) =
    (false, true, true, false) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第六十条　违反本条例第三十七条规定，将污水排入雨水管网的，责令改正，给予警告；逾期不改正或者造成严重后果的，对排水单位处十万元以上二十万元以下罚款，对排水个人处二万元以上十万元以下罚款。
罚款区间 · 「十万元以上二十万元以下罚款」
-/
def check_138cc67b1861_60 := inBand 10000000 20000000
theorem rule_138cc67b1861_60 (fen : Nat) :
    check_138cc67b1861_60 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_138cc67b1861_60 9999999, check_138cc67b1861_60 10000000, check_138cc67b1861_60 20000000, check_138cc67b1861_60 20000001) =
    (false, true, true, false) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第六十一条　违反本条例第四十条第一款规定，未取得污水排入排水管网许可证向城市排水设施排放污水的，责令停止违法行为，限期采取治理措施，补办污水排入排水管网许可证，可以处五十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第四十条第一款规定，未按污水排入排水管网许可证的要求排放污水的，责令停止违法行为，限期改正，可以处五万元以下罚款；造成严重后果的，吊销污水排入排水管网许可证，并处五万元以上五十万元以下罚款，可以向社会予以通报；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上五十万元以下罚款」
-/
def check_138cc67b1861_61 := inBand 5000000 50000000
theorem rule_138cc67b1861_61 (fen : Nat) :
    check_138cc67b1861_61 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_138cc67b1861_61 4999999, check_138cc67b1861_61 5000000, check_138cc67b1861_61 50000000, check_138cc67b1861_61 50000001) =
    (false, true, true, false) := by decide

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文
第六十二条　违反本条例第四十五条规定，从事危及城市排水设施安全的活动的，责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
违反本条例第四十五条规定，从事危及城市防洪设施安全的活动的，依照《中华人民共和国防洪法》处罚。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_138cc67b1861_62 := inBand 10000000 30000000
theorem rule_138cc67b1861_62 (fen : Nat) :
    check_138cc67b1861_62 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_138cc67b1861_62 9999999, check_138cc67b1861_62 10000000, check_138cc67b1861_62 30000000, check_138cc67b1861_62 30000001) =
    (false, true, true, false) := by decide

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文
第三十九条　有下列情形之一的，建筑垃圾排放人、消纳人应当向原许可机关提出变更申请：
（一）建设工程施工等相关批准文件发生变更的；
（二）建筑垃圾处置方案中消纳地点或者分类消纳方案需要调整的；
（三）建筑垃圾运输合同主体发生变更的。
任一情形 · 「有下列情形之一的，建筑垃圾排放人、消纳人应当向原许可机关提出变更申请：」
-/
def check_d115a318d2bd_39 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d115a318d2bd_39 (x1 x2 x3 : Bool) :
    check_d115a318d2bd_39 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d115a318d2bd_39, and_assoc]
example : (check_d115a318d2bd_39 false false false, check_d115a318d2bd_39 false false true, check_d115a318d2bd_39 true false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement
