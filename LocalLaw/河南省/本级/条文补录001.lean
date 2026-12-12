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

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文
第六十二条　本条例自2021年7月1日起施行。
施行日 · 「本条例自2021年7月1日起施行。」
-/
def check_47349151b751_62 := reached 20210701
theorem rule_47349151b751_62 (d : Nat) (h : check_47349151b751_62 d) (later : Nat) (le : d ≤ later) :
    check_47349151b751_62 later := reached_later h le
example : ¬ check_47349151b751_62 20210630 ∧ check_47349151b751_62 20210701 := by
  unfold check_47349151b751_62 reached
  decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第八条　举行集会、游行、示威，必须有负责人。
有下列情形之一的，不得担任集会、游行、示威的负责人：
（一）未成年人、无行为能力或限制行为能力的成年人；
（二）被依法限制人身自由和判处刑罚正在执行的人。
任一情形 · 「有下列情形之一的，不得担任集会、游行、示威的负责人：」
-/
def check_8fdd60fcc0de_8 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8fdd60fcc0de_8 (x1 x2 : Bool) :
    check_8fdd60fcc0de_8 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8fdd60fcc0de_8]
example : (check_8fdd60fcc0de_8 false false, check_8fdd60fcc0de_8 false true, check_8fdd60fcc0de_8 true false) =
    (false, true, true) := by decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第十一条　申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
有关机关或者单位在接到主管机关通知后，应立即就要求解决的具体问题与申请集会、游行、示威的负责人进行协商，并于三日内将协商结果书面告知主管机关。
日数余量 · 「三日内」
-/
def check_8fdd60fcc0de_11 := remaining .day 3
theorem rule_8fdd60fcc0de_11 (used : Nat) :
    (∃ r : Int, check_8fdd60fcc0de_11 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_8fdd60fcc0de_11 .day 2, check_8fdd60fcc0de_11 .day 3, check_8fdd60fcc0de_11 .day 4, check_8fdd60fcc0de_11 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第十三条　申请举行的集会、游行、示威，有下列情形之一的，不予许可：
（一）反对宪法所确定的基本原则的；
（二）危害国家统一、主权和领土完整的；
（三）煽动民族分裂的；
（四）有充分根据认定申请举行的集会、游行、示威将直接危害公共安全或者严重破坏社会秩序的。
任一情形 · 「申请举行的集会、游行、示威，有下列情形之一的，不予许可：」
-/
def check_8fdd60fcc0de_13 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8fdd60fcc0de_13 (x1 x2 x3 x4 : Bool) :
    check_8fdd60fcc0de_13 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8fdd60fcc0de_13, and_assoc]
example : (check_8fdd60fcc0de_13 false false false false, check_8fdd60fcc0de_13 false false false true, check_8fdd60fcc0de_13 true false false false) =
    (false, true, true) := by decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第二十条　依法举行的集会、游行、示威中，遇有下列情形之一的，人民警察应及时依法采取有效措施予以制止：
（一）以暴力、胁迫手段扰乱、破坏集会、游行、示威的；
（二）冲击集会、游行、示威队伍的；
（三）侮辱、诽谤参加集会、游行、示威人员的；
（四）以其他方法干扰集会、游行、示威正常进行的。
任一情形 · 「依法举行的集会、游行、示威中，遇有下列情形之一的，人民警察应及时依法采取有效措施予以制止：」
-/
def check_8fdd60fcc0de_20 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8fdd60fcc0de_20 (x1 x2 x3 x4 : Bool) :
    check_8fdd60fcc0de_20 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8fdd60fcc0de_20, and_assoc]
example : (check_8fdd60fcc0de_20 false false false false, check_8fdd60fcc0de_20 false false false true, check_8fdd60fcc0de_20 true false false false) =
    (false, true, true) := by decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第三十条　举行集会、游行、示威，有违反治安管理行为的，依照治安管理处罚法有关规定予以处罚。
举行集会、游行、示威，有下列情形之一的，公安机关可以对其负责人和直接责任人员处以警告或者十五日以下拘留：
（一）未依照本办法规定申请或者申请未获许可的；
（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行，不听制止的。
任一情形 · 「举行集会、游行、示威，有下列情形之一的，公安机关可以对其负责人和直接责任人员处以警告或者十五日以下拘留：」
-/
def check_8fdd60fcc0de_30 (x1 x2 : Bool) : Bool := x1 || x2
theorem rule_8fdd60fcc0de_30 (x1 x2 : Bool) :
    check_8fdd60fcc0de_30 x1 x2 = false ↔ x1 = false ∧ x2 = false := by
  simp [check_8fdd60fcc0de_30]
example : (check_8fdd60fcc0de_30 false false, check_8fdd60fcc0de_30 false true, check_8fdd60fcc0de_30 true false) =
    (false, true, true) := by decide

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文
第三十三条　当事人对公安机关按照本办法第三十条第二款或者第三十二条规定给予的拘留处罚决定不服的，可以自接到处罚决定通知之日起五日内，向上一级公安机关提出申诉，上一级公安机关应当自接到申诉之日起五日内作出裁决；对上一级公安机关裁决不服的，可以自接到裁决通知之日起五日内，向人民法院提起诉讼。
日数余量 · 「自接到处罚决定通知之日起五日内」
-/
def check_8fdd60fcc0de_33 := remaining .day 5
theorem rule_8fdd60fcc0de_33 (used : Nat) :
    (∃ r : Int, check_8fdd60fcc0de_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_8fdd60fcc0de_33 .day 4, check_8fdd60fcc0de_33 .day 5, check_8fdd60fcc0de_33 .day 6, check_8fdd60fcc0de_33 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文
第四十一条　违反本条例第三十三条规定，电子商务平台经营者对平台内经营者实施侵犯专利权行为未依法采取必要措施的，由负责专利执法的部门责令限期改正，逾期不改正的，处五万元以上五十万元以下的罚款；情节严重的，处五十万元以上二百万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def check_7c9c807c1a6a_41 := inBand 5000000 50000000
theorem rule_7c9c807c1a6a_41 (fen : Nat) :
    check_7c9c807c1a6a_41 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (check_7c9c807c1a6a_41 4999999, check_7c9c807c1a6a_41 5000000, check_7c9c807c1a6a_41 50000000, check_7c9c807c1a6a_41 50000001) =
    (false, true, true, false) := by decide

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文
第五十条　开展中医药文化知识宣传和普及活动，应当聘请中医药专业技术人员进行，并禁止下列行为：
（一）对中医药作虚假、夸大宣传；
（二）以介绍健康养生知识为名变相发布中医医疗、药品、器械广告；
（三）其他冒用中医药名义牟取不正当利益的行为。
禁止行为 · 「开展中医药文化知识宣传和普及活动，应当聘请中医药专业技术人员进行，并禁止下列行为：」
-/
def check_43f39eac41b4_50 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_43f39eac41b4_50 (x1 x2 x3 : Bool) :
    check_43f39eac41b4_50 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_43f39eac41b4_50, and_assoc]
example : (check_43f39eac41b4_50 false false false, check_43f39eac41b4_50 false false true, check_43f39eac41b4_50 true false false) =
    (false, true, true) := by decide

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文
第六十一条　违反本条例规定，举办中医诊所、炮制中药饮片、委托配制中药制剂应当备案而未备案，或者备案时提供虚假材料的，由中医药主管部门和药品监督管理部门按照各自职责分工责令改正，没收违法所得，并处五千元以上三万元以下罚款，向社会公告相关信息；拒不改正的，责令停止执业活动或者责令停止炮制中药饮片、委托配制中药制剂活动，其直接责任人员五年内不得从事中医药相关活动。
罚款区间 · 「五千元以上三万元以下罚款」
-/
def check_43f39eac41b4_61 := inBand 500000 3000000
theorem rule_43f39eac41b4_61 (fen : Nat) :
    check_43f39eac41b4_61 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_43f39eac41b4_61 499999, check_43f39eac41b4_61 500000, check_43f39eac41b4_61 3000000, check_43f39eac41b4_61 3000001) =
    (false, true, true, false) := by decide

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文
第四十九条　本条例自2024年9月1日起施行。
施行日 · 「本条例自2024年9月1日起施行。」
-/
def check_1fe9cc259ca2_49 := reached 20240901
theorem rule_1fe9cc259ca2_49 (d : Nat) (h : check_1fe9cc259ca2_49 d) (later : Nat) (le : d ≤ later) :
    check_1fe9cc259ca2_49 later := reached_later h le
example : ¬ check_1fe9cc259ca2_49 20240831 ∧ check_1fe9cc259ca2_49 20240901 := by
  unfold check_1fe9cc259ca2_49 reached
  decide

/- 《河南省中原科技城总体规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594bfa7d63289
原文
第九条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_118ab34e5335_9 := reached 20230101
theorem rule_118ab34e5335_9 (d : Nat) (h : check_118ab34e5335_9 d) (later : Nat) (le : d ≤ later) :
    check_118ab34e5335_9 later := reached_later h le
example : ¬ check_118ab34e5335_9 20221231 ∧ check_118ab34e5335_9 20230101 := by
  unfold check_118ab34e5335_9 reached
  decide

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文
第七十七条　本条例自2022年3月1日起施行。
施行日 · 「本条例自2022年3月1日起施行。」
-/
def check_5f8b6588fa94_77 := reached 20220301
theorem rule_5f8b6588fa94_77 (d : Nat) (h : check_5f8b6588fa94_77 d) (later : Nat) (le : d ≤ later) :
    check_5f8b6588fa94_77 later := reached_later h le
example : ¬ check_5f8b6588fa94_77 20220228 ∧ check_5f8b6588fa94_77 20220301 := by
  unfold check_5f8b6588fa94_77 reached
  decide

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文
第三十条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_c5bf98457382_30 := reached 20230101
theorem rule_c5bf98457382_30 (d : Nat) (h : check_c5bf98457382_30 d) (later : Nat) (le : d ≤ later) :
    check_c5bf98457382_30 later := reached_later h le
example : ¬ check_c5bf98457382_30 20221231 ∧ check_c5bf98457382_30 20230101 := by
  unfold check_c5bf98457382_30 reached
  decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文
第十五条　云台山景区内禁止下列行为：
（一）采伐、毁坏、移植古树名木，狩猎或者捕捉野生动物；
（二）开山、采石、开矿、挖沙、取土等开采活动；
（三）向水体排放、倾倒未经处理或者处理后未达标的污水和其它污染物，填堵自然水系；
（四）占道经营，圈占景点收费；
（五）运入未经检疫的动植物或者引入新的物种；
（六）其它破坏景区景观和环境的行为。
禁止行为 · 「云台山景区内禁止下列行为：」
-/
def check_9d14d090eaf7_15 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9d14d090eaf7_15 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9d14d090eaf7_15 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9d14d090eaf7_15, and_assoc]
example : (check_9d14d090eaf7_15 false false false false false false, check_9d14d090eaf7_15 false false false false false true, check_9d14d090eaf7_15 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文
第十六条　云台山景区重点保护区内除遵守第十五条规定外，禁止下列行为：
（一）开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
（二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
（三）在景物或者设施上刻划、涂污；
（四）乱扔垃圾；
（五）在非指定区域吸烟、用火；
（六）攀折林木花卉。
禁止行为 · 「云台山景区重点保护区内除遵守第十五条规定外，禁止下列行为：」
-/
def check_9d14d090eaf7_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_9d14d090eaf7_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_9d14d090eaf7_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_9d14d090eaf7_16, and_assoc]
example : (check_9d14d090eaf7_16 false false false false false false, check_9d14d090eaf7_16 false false false false false true, check_9d14d090eaf7_16 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文
第二十七条　违反本条例规定在重点保护区内有下列行为之一的，由景区管理委员会责令限期改正，可以按照下列规定处以罚款；造成损失的，应当依法予以赔偿：
（一）在景物、设施上刻划、涂污的，处五十元罚款；攀折林木花卉的，处三百元罚款；乱扔垃圾的，处一百元以上一千元以下的罚款；
（二）在非指定区域吸烟、用火的，处二百元罚款；
（三）占道经营的，处五百元罚款；
（四）圈占景点收费的，处五千元罚款；
（五）运入未经检疫的动植物或者引入新的物种的，处二千元以上五千元以下罚款。
罚款区间 · 「一百元以上一千元以下的罚款」
-/
def check_9d14d090eaf7_27 := inBand 10000 100000
theorem rule_9d14d090eaf7_27 (fen : Nat) :
    check_9d14d090eaf7_27 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (check_9d14d090eaf7_27 9999, check_9d14d090eaf7_27 10000, check_9d14d090eaf7_27 100000, check_9d14d090eaf7_27 100001) =
    (false, true, true, false) := by decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文
第二十八条　违反本条例规定，未在指定地点和划定范围进行经营活动，或者有欺诈和误导游客、围追兜售、强买强卖、上路揽客等扰乱景区秩序行为的，由云台山景区管理委员会处五百元以上二千元以下罚款。违反治安管理规定的，由公安机关依法处罚。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def check_9d14d090eaf7_28 := inBand 50000 200000
theorem rule_9d14d090eaf7_28 (fen : Nat) :
    check_9d14d090eaf7_28 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (check_9d14d090eaf7_28 49999, check_9d14d090eaf7_28 50000, check_9d14d090eaf7_28 200000, check_9d14d090eaf7_28 200001) =
    (false, true, true, false) := by decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文
第二十九条　在云台山景区重点保护区内进行开山、采石、开矿等开采活动的；或者修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品设施的，由云台山景区管理委员会责令停止违法行为，恢复原状或者限期拆除，没收违法所得，并处五十万元以上一百万元以下罚款。
在云台山景区重点保护区内挖沙、取土、开荒、修坟立碑等破坏景观、植被、地形地貌的，由云台山景区管理委员会责令停止违法行为，限期恢复原状或者采取其他补救措施，没收违法所得，并处二千元以上一万元以下罚款。
罚款区间 · 「五十万元以上一百万元以下罚款」
-/
def check_9d14d090eaf7_29 := inBand 50000000 100000000
theorem rule_9d14d090eaf7_29 (fen : Nat) :
    check_9d14d090eaf7_29 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_9d14d090eaf7_29 49999999, check_9d14d090eaf7_29 50000000, check_9d14d090eaf7_29 100000000, check_9d14d090eaf7_29 100000001) =
    (false, true, true, false) := by decide

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文
第三十条　未经云台山景区管理委员会审核，在云台山景区重点保护区内进行下列活动的，由云台山景区管理委员会责令停止违法行为、限期恢复原状或者采取其他补救措施，有违法所得的予以没收，并处相应罚款；构成犯罪的，依法追究刑事责任：
（一）摆摊设点的，处五百元罚款；
（二）从事餐饮、住宿、运输经营活动的，处三千元罚款；
（三）采伐林木的，处所伐林木价值二至五倍罚款；
（四）采集物种标本和野生药材的，处一千元罚款；
（五）攀岩、滑翔活动或者拍摄影视剧、广告的，处二万元以上五万元以下罚款；
（六）拓印碑碣石刻的，每处处二千元罚款。
罚款区间 · 「二万元以上五万元以下罚款」
-/
def check_9d14d090eaf7_30 := inBand 2000000 5000000
theorem rule_9d14d090eaf7_30 (fen : Nat) :
    check_9d14d090eaf7_30 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000 :=
  offset_iff 2000000 5000000 fen (by decide)
example : (check_9d14d090eaf7_30 1999999, check_9d14d090eaf7_30 2000000, check_9d14d090eaf7_30 5000000, check_9d14d090eaf7_30 5000001) =
    (false, true, true, false) := by decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文
第十七条　县级以上产品质量监督部门依照《中华人民共和国产品质量法》第十八条的规定进行查封、扣押的期限不超过三十日，情况复杂的，经行政机关负责人批准，可以延长，但是延长期限不得超过三十日。法律、行政法规另有规定的除外。确需延长查封、扣押期限的，应当报上一级产品质量监督部门批准，延长时间不得超过一个月。产品安全使用期或者失效期不足六十日的，查封、扣押后的处理不得超过产品的安全使用期或者失效日期。
产品质量监督部门应当在查封、扣押期间作出处理决定。逾期未作出处理决定的，视为自动解除查封、扣押。
被查封、扣押的产品经检验或者鉴定不属于依法应当没收的产品的，应当自收到检验、鉴定结论之日立即解除查封、扣押，并于三日内通知当事人。
日数余量 · 「三日内」
-/
def check_b58a1ca4ad30_17 := remaining .day 3
theorem rule_b58a1ca4ad30_17 (used : Nat) :
    (∃ r : Int, check_b58a1ca4ad30_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_b58a1ca4ad30_17 .day 2, check_b58a1ca4ad30_17 .day 3, check_b58a1ca4ad30_17 .day 4, check_b58a1ca4ad30_17 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文
第三十二条　生产者违反本条例第二十四条第二款规定，使用不符合强制性标准的包装物的，责令改正，处一千元以上三千元以下罚款；给人体健康、人身财产安全造成危害的，依法承担赔偿责任。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_b58a1ca4ad30_32 := inBand 100000 300000
theorem rule_b58a1ca4ad30_32 (fen : Nat) :
    check_b58a1ca4ad30_32 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b58a1ca4ad30_32 99999, check_b58a1ca4ad30_32 100000, check_b58a1ca4ad30_32 300000, check_b58a1ca4ad30_32 300001) =
    (false, true, true, false) := by decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文
第三十三条　生产者违反本条例第二十六条第一款规定，对产品未经检验附加合格标识的，责令改正，处一千元以上三千元以下罚款；产品不合格的，依照《中华人民共和国产品质量法》第五十条的规定处罚。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def check_b58a1ca4ad30_33 := inBand 100000 300000
theorem rule_b58a1ca4ad30_33 (fen : Nat) :
    check_b58a1ca4ad30_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (check_b58a1ca4ad30_33 99999, check_b58a1ca4ad30_33 100000, check_b58a1ca4ad30_33 300000, check_b58a1ca4ad30_33 300001) =
    (false, true, true, false) := by decide

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文
第三十四条　生产者、销售者违反本条例第二十七条规定的，责令改正，处三千元以上一万元以下罚款；伪造、涂改或者冒用产品质量检验机构的检验报告，以次充好、以不合格产品冒充合格产品的，依照《中华人民共和国产品质量法》第五十条的规定处罚。
罚款区间 · 「三千元以上一万元以下罚款」
-/
def check_b58a1ca4ad30_34 := inBand 300000 1000000
theorem rule_b58a1ca4ad30_34 (fen : Nat) :
    check_b58a1ca4ad30_34 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_b58a1ca4ad30_34 299999, check_b58a1ca4ad30_34 300000, check_b58a1ca4ad30_34 1000000, check_b58a1ca4ad30_34 1000001) =
    (false, true, true, false) := by decide

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文
第二十一条　经营性人力资源服务机构从事职业中介活动的，应当依法向登记地县级以上人民政府人力资源社会保障部门申请，取得人力资源服务许可证。人力资源社会保障部门应当自收到申请之日起二十日内依法作出行政许可决定。选择告知承诺制申请行政许可的，人力资源社会保障部门应当按照有关规定予以办理。
经营性人力资源服务机构开展人力资源供求信息的收集和发布、就业和创业指导、人力资源管理咨询、人力资源测评、人力资源培训、人力资源服务外包等业务的，应当自开展业务之日起十五日内向登记地县级以上人民政府人力资源社会保障部门备案。
日数余量 · 「自收到申请之日起二十日内」
-/
def check_60274f72c4ac_21 := remaining .day 20
theorem rule_60274f72c4ac_21 (used : Nat) :
    (∃ r : Int, check_60274f72c4ac_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .day 20 used
example : (check_60274f72c4ac_21 .day 19, check_60274f72c4ac_21 .day 20, check_60274f72c4ac_21 .day 21, check_60274f72c4ac_21 .workday 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文
第二十四条　人力资源服务机构不得有下列行为：
（一）以欺诈、暴力、胁迫或者其他不正当手段开展人力资源服务；
（二）以招聘为名牟取不正当利益；
（三）介绍单位或者个人从事违法活动；
（四）泄露、违法使用所知悉的商业秘密和个人信息；
（五）发布虚假或者违法的求职、招聘信息；
（六）为无合法证照的用人单位提供人力资源服务；
（七）伪造、涂改、转让人力资源服务许可证；
（八）扣押个人身份证件和其他证件；
（九）向个人收取或者变相收取押金等财物；
（十）其他违反法律、法规规定的行为。
禁止行为 · 「人力资源服务机构不得有下列行为：」
-/
def check_60274f72c4ac_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_60274f72c4ac_24 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_60274f72c4ac_24 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_60274f72c4ac_24, and_assoc]
example : (check_60274f72c4ac_24 false false false false false false false false false false, check_60274f72c4ac_24 false false false false false false false false false true, check_60274f72c4ac_24 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文
第四十六条　县级以上人民政府有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：
（一）不按照规定落实人力资源市场各项政策措施的；
（二）不依法作出行政许可决定的；
（三）在办理行政许可或者备案、实施监督检查中，索取或者收受他人财物，或者谋取其他利益的；
（四）不依法履行监督职责或者监督不力，造成严重后果的；
（五）不依法处理举报、投诉，造成严重后果的；
（六）其他滥用职权、玩忽职守、徇私舞弊的情形。
任一情形 · 「县级以上人民政府有关部门及其工作人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分：」
-/
def check_60274f72c4ac_46 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_60274f72c4ac_46 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_60274f72c4ac_46 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_60274f72c4ac_46, and_assoc]
example : (check_60274f72c4ac_46 false false false false false false, check_60274f72c4ac_46 false false false false false true, check_60274f72c4ac_46 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文
第四十八条　违反本条例第二十一条第一款规定，未经许可擅自从事职业中介活动的，由县级以上人民政府人力资源社会保障部门责令关闭或者责令停止从事职业中介活动；有违法所得的，没收违法所得，并处一万元以上五万元以下的罚款。
违反本条例第二十一条第二款规定，开展人力资源服务业务未备案，或者违反本条例第二十二条规定，设立分支机构、办理变更或者注销登记未书面报告的，由县级以上人民政府人力资源社会保障部门责令改正；拒不改正的，处五千元以上一万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_60274f72c4ac_48 := inBand 1000000 5000000
theorem rule_60274f72c4ac_48 (fen : Nat) :
    check_60274f72c4ac_48 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_60274f72c4ac_48 999999, check_60274f72c4ac_48 1000000, check_60274f72c4ac_48 5000000, check_60274f72c4ac_48 5000001) =
    (false, true, true, false) := by decide

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文
第十三条　实施人工影响天气作业，必须同时具备下列条件：
（一）有适宜的天气条件和作业时机；
（二）经过飞行管制部门的批准；
（三）有完善的安全措施；
（四）有符合条件的作业组织和指挥及操作人员；
（五）指挥系统健全，通信系统畅通；
（六）作业器具质量完好，符合使用要求。
全部条件 · 「实施人工影响天气作业，必须同时具备下列条件：」
-/
def check_8d38401746cb_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 && x2 && x3 && x4 && x5 && x6
theorem rule_8d38401746cb_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8d38401746cb_13 x1 x2 x3 x4 x5 x6 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true ∧ x4 = true ∧ x5 = true ∧ x6 = true := by
  simp [check_8d38401746cb_13, and_assoc]
example : (check_8d38401746cb_13 true true true true true true, check_8d38401746cb_13 true true true true true false, check_8d38401746cb_13 false true true true true true) =
    (true, false, false) := by decide

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文
第二十六条　侵占作业场地或者损毁、擅自移动人工影响天气专用装备及相关设施的，由县级以上气象主管机构责令改正，给予警告；拒不改正的，处以一千元以上一万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_8d38401746cb_26 := inBand 100000 1000000
theorem rule_8d38401746cb_26 (fen : Nat) :
    check_8d38401746cb_26 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_8d38401746cb_26 99999, check_8d38401746cb_26 100000, check_8d38401746cb_26 1000000, check_8d38401746cb_26 1000001) =
    (false, true, true, false) := by decide

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文
第十九条　常委会组成人员有下列情形之一的，应当依法辞去组成人员职务：
（一）未经批准一年内两次以上不出席常委会会议或者缺席常委会会议天数超过全年会议总天数三分之一以上的；
（二）因身体健康、其他工作和社会活动等原因难以履行常委会组成人员职责的；
（三）其他严重违反本守则规定的。
任一情形 · 「常委会组成人员有下列情形之一的，应当依法辞去组成人员职务：」
-/
def check_f5dfc67c0671_19 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f5dfc67c0671_19 (x1 x2 x3 : Bool) :
    check_f5dfc67c0671_19 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f5dfc67c0671_19, and_assoc]
example : (check_f5dfc67c0671_19 false false false, check_f5dfc67c0671_19 false false true, check_f5dfc67c0671_19 true false false) =
    (false, true, true) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第三十条　违反本条例第十八条第一款规定拒绝或拖延检查的，责令改正，可处以一千元以上一万元以下的罚款；销毁、隐匿价格资料的，可处以一千元以上一万元以下的罚款；情节严重的，处以一万元以上五万元以下的罚款。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_36cc2c82e290_30 := inBand 1000000 5000000
theorem rule_36cc2c82e290_30 (fen : Nat) :
    check_36cc2c82e290_30 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_36cc2c82e290_30 999999, check_36cc2c82e290_30 1000000, check_36cc2c82e290_30 5000000, check_36cc2c82e290_30 5000001) =
    (false, true, true, false) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第三十一条　有本条例第二十条所列行为之一的，责令改正，给予警告。有违法所得的，予以没收，可处以违法所得一倍以上三倍以下的罚款；情节严重的，处以违法所得三倍以上五倍以下的罚款。无违法所得的，可处以一千元以上一万元以下的罚款；情节严重的，处以一万元以上十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_36cc2c82e290_31 := inBand 100000 1000000
theorem rule_36cc2c82e290_31 (fen : Nat) :
    check_36cc2c82e290_31 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_36cc2c82e290_31 99999, check_36cc2c82e290_31 100000, check_36cc2c82e290_31 1000000, check_36cc2c82e290_31 1000001) =
    (false, true, true, false) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第三十二条　有本条例第二十一条所列行为之一的，责令改正，给予警告。有违法所得的，予以没收，可处以违法所得一倍以上三倍以下的罚款；情节严重的，处以违法所得三倍以上五倍以下的罚款。无违法所得的，可处以五千元以上三万元以下的罚款；情节严重的，处以三万元以上十万元以下的罚款。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_36cc2c82e290_32 := inBand 500000 3000000
theorem rule_36cc2c82e290_32 (fen : Nat) :
    check_36cc2c82e290_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_36cc2c82e290_32 499999, check_36cc2c82e290_32 500000, check_36cc2c82e290_32 3000000, check_36cc2c82e290_32 3000001) =
    (false, true, true, false) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第三十三条　有本条例第二十二条第（一）项行为的，责令改正，给予警告。有违法所得的，予以没收，可处以违法所得一倍以上三倍以下的罚款；无违法所得的，可处以一千元以上一万元以下的罚款；情节严重的，处以一万元以上五万元以下的罚款。本条所列其他违法行为，按照有关法律、法规的规定予以处罚。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_36cc2c82e290_33 := inBand 100000 1000000
theorem rule_36cc2c82e290_33 (fen : Nat) :
    check_36cc2c82e290_33 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_36cc2c82e290_33 99999, check_36cc2c82e290_33 100000, check_36cc2c82e290_33 1000000, check_36cc2c82e290_33 1000001) =
    (false, true, true, false) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第三十五条　对无法计算违法所得的价格违法行为，可处以一千元以上一万元以下的罚款；情节严重的，可处以一万元以上十万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_36cc2c82e290_35 := inBand 100000 1000000
theorem rule_36cc2c82e290_35 (fen : Nat) :
    check_36cc2c82e290_35 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_36cc2c82e290_35 99999, check_36cc2c82e290_35 100000, check_36cc2c82e290_35 1000000, check_36cc2c82e290_35 1000001) =
    (false, true, true, false) := by decide

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文
第三十七条　对价格违法行为直接负责的主要人员和其他直接责任人员，可处以五百元以下的罚款；情节严重的，处以五百元以上五千元以下的罚款，并建议有关主管部门给予行政处分。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_36cc2c82e290_37 := inBand 50000 500000
theorem rule_36cc2c82e290_37 (fen : Nat) :
    check_36cc2c82e290_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_36cc2c82e290_37 49999, check_36cc2c82e290_37 50000, check_36cc2c82e290_37 500000, check_36cc2c82e290_37 500001) =
    (false, true, true, false) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第十三条　协商代表产生后，应当于三个工作日内在本单位公布。
协商双方无正当理由不得随意更换本方的协商代表。确需更换的，应当遵守本条例规定的协商代表产生程序。
工作日数余量 · 「三个工作日内」
-/
def check_1cd99d1303c2_13 := remaining .workday 3
theorem rule_1cd99d1303c2_13 (used : Nat) :
    (∃ r : Int, check_1cd99d1303c2_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_1cd99d1303c2_13 .workday 2, check_1cd99d1303c2_13 .workday 3, check_1cd99d1303c2_13 .workday 4, check_1cd99d1303c2_13 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第二十一条　职工方和企业方均可以提出工资集体协商要约，被要约方应当自收到要约书之日起十个工作日内给予答复。被要约方无正当理由不得拒绝协商。
要约和答复应当采用书面形式，明确协商时间、地点、内容、本方协商代表，并且对本方主张作出说明。
工作日数余量 · 「自收到要约书之日起十个工作日内」
-/
def check_1cd99d1303c2_21 := remaining .workday 10
theorem rule_1cd99d1303c2_21 (used : Nat) :
    (∃ r : Int, check_1cd99d1303c2_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_1cd99d1303c2_21 .workday 9, check_1cd99d1303c2_21 .workday 10, check_1cd99d1303c2_21 .workday 11, check_1cd99d1303c2_21 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第二十八条　企业应当在工资专项集体合同签订之日起五个工作日内，将下列资料报送有管辖权的劳动行政部门：
（一）要约书、答复书；
（二）工资专项集体合同；
（三）双方协商代表名单及资格证明；
（四）职工（代表）大会审议通过的决议。
工作日数余量 · 「五个工作日内」
-/
def check_1cd99d1303c2_28 := remaining .workday 5
theorem rule_1cd99d1303c2_28 (used : Nat) :
    (∃ r : Int, check_1cd99d1303c2_28 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1cd99d1303c2_28 .workday 4, check_1cd99d1303c2_28 .workday 5, check_1cd99d1303c2_28 .workday 6, check_1cd99d1303c2_28 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第二十九条　劳动行政部门应当自收到企业报送的相关资料之日起十五日内，进行合法性审查、出具意见书并且通知企业。
劳动行政部门的审查意见书对工资专项集体合同提出异议的，双方对异议部分再行协商并重新报送。
劳动行政部门自收到工资专项集体合同之日起十五日内未提出异议的，工资专项集体合同即行生效。
日数余量 · 「自收到企业报送的相关资料之日起十五日内」
-/
def check_1cd99d1303c2_29 := remaining .day 15
theorem rule_1cd99d1303c2_29 (used : Nat) :
    (∃ r : Int, check_1cd99d1303c2_29 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1cd99d1303c2_29 .day 14, check_1cd99d1303c2_29 .day 15, check_1cd99d1303c2_29 .day 16, check_1cd99d1303c2_29 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第三十七条　工资集体协商在本条例第二十六条规定的期限内达不成一致但确有协商意愿的，双方均可以自期满之日起十五日内以书面形式向有管辖权的劳动行政部门提出协调处理申请。双方在十五日之内未提出申请的，本次协商终止。
日数余量 · 「自期满之日起十五日内」
-/
def check_1cd99d1303c2_37 := remaining .day 15
theorem rule_1cd99d1303c2_37 (used : Nat) :
    (∃ r : Int, check_1cd99d1303c2_37 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_1cd99d1303c2_37 .day 14, check_1cd99d1303c2_37 .day 15, check_1cd99d1303c2_37 .day 16, check_1cd99d1303c2_37 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec05092bb6
原文
第三十八条　劳动行政部门自收到申请之日起五个工作日内，自行或者会同同级工会、企业代表组织进行协调处理。
劳动行政部门应当在三十日内完成协调处理工作。争议复杂需要延期的，延长期限不得超过十五日。经协调处理达成一致的，双方签订协议；达不成一致的，本次协商终止。
工作日数余量 · 「自收到申请之日起五个工作日内」
-/
def check_1cd99d1303c2_38 := remaining .workday 5
theorem rule_1cd99d1303c2_38 (used : Nat) :
    (∃ r : Int, check_1cd99d1303c2_38 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_1cd99d1303c2_38 .workday 4, check_1cd99d1303c2_38 .workday 5, check_1cd99d1303c2_38 .workday 6, check_1cd99d1303c2_38 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第九条　职工或企业一方书面提出签订集体合同要求的，另一方应在十五日内就签订集体合同的有关事项做出书面答复并进行协商。
日数余量 · 「十五日内」
-/
def check_7badb2e6bccf_9 := remaining .day 15
theorem rule_7badb2e6bccf_9 (used : Nat) :
    (∃ r : Int, check_7badb2e6bccf_9 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7badb2e6bccf_9 .day 14, check_7badb2e6bccf_9 .day 15, check_7badb2e6bccf_9 .day 16, check_7badb2e6bccf_9 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第十六条　企业应当在集体合同双方签字后七日内，将集体合同文本及说明等材料一式三份报送有管辖权的劳动行政部门，同时报送上一级地方工会。
劳动行政部门在收到集体合同文本时应当办理登记手续。
日数余量 · 「七日内」
-/
def check_7badb2e6bccf_16 := remaining .day 7
theorem rule_7badb2e6bccf_16 (used : Nat) :
    (∃ r : Int, check_7badb2e6bccf_16 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_7badb2e6bccf_16 .day 6, check_7badb2e6bccf_16 .day 7, check_7badb2e6bccf_16 .day 8, check_7badb2e6bccf_16 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第三十一条　劳动行政部门协调处理签订集体合同发生的争议，应当自受理之日起三十日内处理完毕。争议复杂需要延期的，延长期限不得超过十五日。
县级以上工会组织应当协助同级劳动行政部门处理签订集体合同发生的争议。
日数余量 · 「自受理之日起三十日内」
-/
def check_7badb2e6bccf_31 := remaining .day 30
theorem rule_7badb2e6bccf_31 (used : Nat) :
    (∃ r : Int, check_7badb2e6bccf_31 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_7badb2e6bccf_31 .day 29, check_7badb2e6bccf_31 .day 30, check_7badb2e6bccf_31 .day 31, check_7badb2e6bccf_31 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第三十二条　履行集体合同发生争议，双方协商解决不成的，可以向劳动争议仲裁委员会申请仲裁；对仲裁裁决不服的，可以自收到仲裁裁决书之日起十五日内向人民法院提起诉讼。
签订或履行集体合同发生争议时，双方应维护正常的生产经营和工作秩序。
日数余量 · 「自收到仲裁裁决书之日起十五日内」
-/
def check_7badb2e6bccf_32 := remaining .day 15
theorem rule_7badb2e6bccf_32 (used : Nat) :
    (∃ r : Int, check_7badb2e6bccf_32 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_7badb2e6bccf_32 .day 14, check_7badb2e6bccf_32 .day 15, check_7badb2e6bccf_32 .day 16, check_7badb2e6bccf_32 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文
第三十三条　违反本条例规定，有下列情形之一的，由劳动行政部门责令限期改正或行政处罚：
（一）不依法签订集体合同的；
（二）无正当理由拒绝对方或故意拖延集体协商和签订集体合同要求的；
（三）在签订和履行集体合同过程中，不提供或者不如实提供对方所需资料的；
（四）企业不当变更或解除协商代表劳动合同的。
任一情形 · 「违反本条例规定，有下列情形之一的，由劳动行政部门责令限期改正或行政处罚：」
-/
def check_7badb2e6bccf_33 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_7badb2e6bccf_33 (x1 x2 x3 x4 : Bool) :
    check_7badb2e6bccf_33 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_7badb2e6bccf_33, and_assoc]
example : (check_7badb2e6bccf_33 false false false false, check_7badb2e6bccf_33 false false false true, check_7badb2e6bccf_33 true false false false) =
    (false, true, true) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文
第四十五条　对一般经营项目的企业开办，申请人提交材料齐全、符合法定形式的，县级以上人民政府有关部门应当即时办结；不能即时办结的，应当在一个工作日内办结。
工作日数余量 · 「一个工作日内」
-/
def check_691b26ad3739_45 := remaining .workday 1
theorem rule_691b26ad3739_45 (used : Nat) :
    (∃ r : Int, check_691b26ad3739_45 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 1 :=
  remaining_iff .workday 1 used
example : (check_691b26ad3739_45 .workday 0, check_691b26ad3739_45 .workday 1, check_691b26ad3739_45 .workday 2, check_691b26ad3739_45 .day 1) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文
第九十八条　水电气热等公用企业事业单位有以下情形之一，由有关部门按照职责权限责令改正；拒不改正的，处一万元以上五万元以下的罚款；有违法所得的，没收违法所得。情节严重的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）不向社会公开服务范围、服务标准、资费标准、服务流程、办理时限等信息的；
（二）在材料齐全的情况下，办理报装超过期限的；
（三）强迫经营主体接受不合理的服务条件的；
（四）向经营主体收取不合理费用的。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_691b26ad3739_98 := inBand 1000000 5000000
theorem rule_691b26ad3739_98 (fen : Nat) :
    check_691b26ad3739_98 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_691b26ad3739_98 999999, check_691b26ad3739_98 1000000, check_691b26ad3739_98 5000000, check_691b26ad3739_98 5000001) =
    (false, true, true, false) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文
第九十九条　行业协会商会违反本条例规定，有下列情形之一，由有关部门责令改正，依法追究法律责任：
（一）强制或者变相强制经营主体入会、退会的；
（二）违法向经营主体收费，强制要求经营主体捐赠、赞助等；
（三）违法强制经营主体到特定机构检测、认证的；
（四）没有法律法规依据，强制或者变相强制经营主体参加评比、达标、表彰、培训、考核、考试等活动的；
（五）出具虚假证明或者报告，谋取不正当利益的；
（六）对已取消的资格资质变相进行认定的；
（七）组织本行业的经营者达成或者实施垄断协议、分割市场区域、扰乱市场秩序等影响市场公平竞争的。
任一情形 · 「行业协会商会违反本条例规定，有下列情形之一，由有关部门责令改正，依法追究法律责任：」
-/
def check_691b26ad3739_99 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_691b26ad3739_99 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_691b26ad3739_99 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_691b26ad3739_99, and_assoc]
example : (check_691b26ad3739_99 false false false false false false false, check_691b26ad3739_99 false false false false false false true, check_691b26ad3739_99 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文
第一百条　违反本条例规定，有关组织或者个人未经国家认可或者法定授权开展营商环境评价工作并对外发布评价结果，非国家机关冒用国家机关的名义开展营商环境评价或者发布评价结果的，由优化营商环境工作主管部门责令改正；拒不改正的，处一万元以上五万元以下的罚款；情节严重的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_691b26ad3739_100 := inBand 1000000 5000000
theorem rule_691b26ad3739_100 (fen : Nat) :
    check_691b26ad3739_100 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_691b26ad3739_100 999999, check_691b26ad3739_100 1000000, check_691b26ad3739_100 5000000, check_691b26ad3739_100 5000001) =
    (false, true, true, false) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第十八条　新设立的单位应当自设立之日起三十日内到住房公积金管理中心办理住房公积金缴存登记，并自登记之日起二十日内持住房公积金管理中心的审核文件，到受委托银行为本单位职工办理住房公积金账户设立手续。
单位合并、分立、撤销、解散或者被依法宣告破产的，应当自发生上述情况之日起三十日内由原单位或者清算组织到住房公积金管理中心办理变更登记或者注销登记，并自办妥变更登记或者注销登记之日起二十日内持住房公积金管理中心的审核文件，到受委托银行为本单位职工办理住房公积金账户转移或者封存手续。
日数余量 · 「自设立之日起三十日内」
-/
def check_df76a975640b_18 := remaining .day 30
theorem rule_df76a975640b_18 (used : Nat) :
    (∃ r : Int, check_df76a975640b_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_df76a975640b_18 .day 29, check_df76a975640b_18 .day 30, check_df76a975640b_18 .day 31, check_df76a975640b_18 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第十九条　单位录用职工的，应当自录用之日起三十日内到住房公积金管理中心办理缴存登记，并持住房公积金管理中心的审核文件，到受委托银行办理职工住房公积金账户的设立或者转移手续。
单位与职工终止劳动关系的，单位应当自劳动关系终止之日起三十日内到住房公积金管理中心办理变更登记，并持住房公积金管理中心的审核文件，到受委托银行办理职工住房公积金账户转移或者封存手续。
日数余量 · 「自录用之日起三十日内」
-/
def check_df76a975640b_19 := remaining .day 30
theorem rule_df76a975640b_19 (used : Nat) :
    (∃ r : Int, check_df76a975640b_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_df76a975640b_19 .day 29, check_df76a975640b_19 .day 30, check_df76a975640b_19 .day 31, check_df76a975640b_19 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第二十一条　职工个人缴存的住房公积金由单位每月从职工个人的工资中代扣代缴。
单位应于每月工资发放之日起五日内将单位缴存的和为职工代缴的住房公积金汇缴到住房公积金专户内，由受委托银行计入职工住房公积金账户。
住房公积金自存入受委托银行职工住房公积金账户之日起按照国家规定的利率计息。
日数余量 · 「五日内」
-/
def check_df76a975640b_21 := remaining .day 5
theorem rule_df76a975640b_21 (used : Nat) :
    (∃ r : Int, check_df76a975640b_21 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_df76a975640b_21 .day 4, check_df76a975640b_21 .day 5, check_df76a975640b_21 .day 6, check_df76a975640b_21 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第二十四条　单位应当按时、足额缴存住房公积金，不得逾期缴存或者少缴。
单位缴存住房公积金确有困难的，经本单位企业职工代表大会或者工会通过，并经住房公积金管理中心审核，报住房公积金管理委员会批准后，可以降低缴存比例或者缓缴；待单位经济效益好转后，再恢复缴存比例或者补缴缓缴部分。单位缓缴的期限不得超过一年。超过一年，需要继续缓缴的，应当重新办理申请手续。
前款所称确有困难，是指具有下列情形之一：
（一）处于停产半停产状态的；
（二）发生严重亏损的；
（三）经依法批准缓缴养老和失业保险金的；
（四）其他确有困难的情形。
任一情形 · 「前款所称确有困难，是指具有下列情形之一：」
-/
def check_df76a975640b_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_df76a975640b_24 (x1 x2 x3 x4 : Bool) :
    check_df76a975640b_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_df76a975640b_24, and_assoc]
example : (check_df76a975640b_24 false false false false, check_df76a975640b_24 false false false true, check_df76a975640b_24 true false false false) =
    (false, true, true) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第三十二条　缴存住房公积金的职工在购买、建造、翻建、大修自住住房时，可以向住房公积金管理中心申请住房公积金贷款。
住房公积金管理中心应当按照中国人民银行关于个人住房贷款的有关规定，自受理申请之日起十个工作日内作出准予贷款或者不准贷款的决定。准予贷款的，由受委托银行办理贷款手续；不准予贷款的，书面通知申请人，并说明理由。
住房公积金贷款的风险，由住房公积金管理中心承担。
工作日数余量 · 「自受理申请之日起十个工作日内」
-/
def check_df76a975640b_32 := remaining .workday 10
theorem rule_df76a975640b_32 (used : Nat) :
    (∃ r : Int, check_df76a975640b_32 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .workday 10 used
example : (check_df76a975640b_32 .workday 9, check_df76a975640b_32 .workday 10, check_df76a975640b_32 .workday 11, check_df76a975640b_32 .day 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第四十一条　住房公积金账户每年对账一次。住房公积金管理中心应在每年住房公积金结息日后三十日内向单位提供对账单，并由单位及时书面告知职工缴存、提取住房公积金等情况。
日数余量 · 「三十日内」
-/
def check_df76a975640b_41 := remaining .day 30
theorem rule_df76a975640b_41 (used : Nat) :
    (∃ r : Int, check_df76a975640b_41 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_df76a975640b_41 .day 29, check_df76a975640b_41 .day 30, check_df76a975640b_41 .day 31, check_df76a975640b_41 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第四十二条　住房公积金管理中心、受委托银行应当建立电话、计算机网络等方便群众的住房公积金账户查询系统。职工、单位有权查询本人、本单位住房公积金的缴存、提取情况，住房公积金管理中心、受委托银行不得拒绝。
职工、单位对住房公积金账户内的存储余额有异议的，可以申请受委托银行复核；对复核结果有异议的，可以申请住房公积金管理中心重新复核。受委托银行、住房公积金管理中心应当自收到职工、单位复核申请之日起三个工作日内给予书面答复。
工作日数余量 · 「自收到职工、单位复核申请之日起三个工作日内」
-/
def check_df76a975640b_42 := remaining .workday 3
theorem rule_df76a975640b_42 (used : Nat) :
    (∃ r : Int, check_df76a975640b_42 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_df76a975640b_42 .workday 2, check_df76a975640b_42 .workday 3, check_df76a975640b_42 .workday 4, check_df76a975640b_42 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文
第四十五条　单位为职工出具虚假住房公积金提取证明或者贷款证明的，由住房公积金管理中心对单位处以二千元以上一万元以下罚款。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_df76a975640b_45 := inBand 200000 1000000
theorem rule_df76a975640b_45 (fen : Nat) :
    check_df76a975640b_45 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_df76a975640b_45 199999, check_df76a975640b_45 200000, check_df76a975640b_45 1000000, check_df76a975640b_45 1000001) =
    (false, true, true, false) := by decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文
第三十八条　经营高危险性体育项目，应当符合下列条件：
（一）相关体育设施符合国家标准；
（二）具有达到规定数量的取得相应国家职业资格证书或者职业技能等级证书的社会体育指导人员和救助人员；
（三）具有相应的安全保障、应急救援制度和措施。
全部条件 · 「经营高危险性体育项目，应当符合下列条件：」
-/
def check_4568346432a9_38 (x1 x2 x3 : Bool) : Bool := x1 && x2 && x3
theorem rule_4568346432a9_38 (x1 x2 x3 : Bool) :
    check_4568346432a9_38 x1 x2 x3 = true ↔ x1 = true ∧ x2 = true ∧ x3 = true := by
  simp [check_4568346432a9_38, and_assoc]
example : (check_4568346432a9_38 true true true, check_4568346432a9_38 true true false, check_4568346432a9_38 false true true) =
    (true, false, false) := by decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文
第四十九条　未经许可经营高危险性体育项目的，由县级以上人民政府体育行政部门会同有关部门责令限期关闭；逾期未关闭的，处十万元以上五十万元以下的罚款；有违法所得的，没收违法所得。
违法经营高危险性体育项目的，由县级以上人民政府体育行政部门责令改正；逾期未改正的，处五万元以上五十万元以下的罚款；有违法所得的，没收违法所得；造成严重后果的，由主管部门责令关闭，吊销许可证照，五年内不得再从事该项目经营活动。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_4568346432a9_49 := inBand 10000000 50000000
theorem rule_4568346432a9_49 (fen : Nat) :
    check_4568346432a9_49 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_4568346432a9_49 9999999, check_4568346432a9_49 10000000, check_4568346432a9_49 50000000, check_4568346432a9_49 50000001) =
    (false, true, true, false) := by decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文
第五十条　违反本条例第四十条规定，体育经营者未采取防范措施防止危险发生或者对可能危及人身安全的体育经营项目未作出明确警示和真实说明的，由县级以上人民政府体育行政部门责令改正；拒不改正的，处二千元以上五千元以下的罚款；造成损害的，依法承担法律责任。
罚款区间 · 「二千元以上五千元以下的罚款」
-/
def check_4568346432a9_50 := inBand 200000 500000
theorem rule_4568346432a9_50 (fen : Nat) :
    check_4568346432a9_50 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000 :=
  offset_iff 200000 500000 fen (by decide)
example : (check_4568346432a9_50 199999, check_4568346432a9_50 200000, check_4568346432a9_50 500000, check_4568346432a9_50 500001) =
    (false, true, true, false) := by decide

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文
第五十三条　有下列行为之一的，由教育或体育行政部门责令限期改正，并对直接负责的主管人员和其他直接责任人员给予批评教育或者处分：
（一）未按照规定开设或者随意停止体育课，或者未保证学生在校期间每天一小时体育活动时间的；
（二）未按照规定举行全校性体育运动会的；
（三）未按规定配置体育场地设施，或者将学校体育场地、设施挪作他用的；
（四）未按规定配备体育教师的；
（五）出具虚假体育成绩证明的。
任一情形 · 「有下列行为之一的，由教育或体育行政部门责令限期改正，并对直接负责的主管人员和其他直接责任人员给予批评教育或者处分：」
-/
def check_4568346432a9_53 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_4568346432a9_53 (x1 x2 x3 x4 x5 : Bool) :
    check_4568346432a9_53 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_4568346432a9_53, and_assoc]
example : (check_4568346432a9_53 false false false false false, check_4568346432a9_53 false false false false true, check_4568346432a9_53 true false false false false) =
    (false, true, true) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第十三条　用电人认为供电企业装设的计费电能表不准时，有权向供电企业提出校验申请，供电企业受理申请后，应当在五个工作日内检验，并将检验结果通知用电人。用电人对检验结果有异议时，可以向有资质的计量检定机构申请检定。
经检定，异议成立的，检定费用由供电企业承担；异议不成立的，检定费用由用电人承担。
工作日数余量 · 「五个工作日内」
-/
def check_257d9f1ff3e6_13 := remaining .workday 5
theorem rule_257d9f1ff3e6_13 (used : Nat) :
    (∃ r : Int, check_257d9f1ff3e6_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .workday 5 used
example : (check_257d9f1ff3e6_13 .workday 4, check_257d9f1ff3e6_13 .workday 5, check_257d9f1ff3e6_13 .workday 6, check_257d9f1ff3e6_13 .day 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第十五条　用电人对供电企业中断供电有异议的，可以向供电企业查询，也可以向电力行政管理部门或者电力监管机构投诉。接到投诉的部门应当及时调查，并在三个工作日内作出是否恢复供电的决定。用电人对处理决定不服的，可以依法申请行政复议或者提起行政诉讼。
工作日数余量 · 「三个工作日内」
-/
def check_257d9f1ff3e6_15 := remaining .workday 3
theorem rule_257d9f1ff3e6_15 (used : Nat) :
    (∃ r : Int, check_257d9f1ff3e6_15 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .workday 3 used
example : (check_257d9f1ff3e6_15 .workday 2, check_257d9f1ff3e6_15 .workday 3, check_257d9f1ff3e6_15 .workday 4, check_257d9f1ff3e6_15 .day 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第三十二条　在架空电力线路保护区内禁止下列行为：
（一）种植可能危及电力设施安全的树木、竹子等高杆植物；
（二）兴建建筑物、构筑物；
（三）导致导线对地距离减少的堆积、铺垫、填埋；
（四）烧窑、烧荒；
（五）垂钓；
（六）燃放烟花爆竹；
（七）飘悬气球；
（八）其他危害电力线路安全的行为。
禁止行为 · 「在架空电力线路保护区内禁止下列行为：」
-/
def check_257d9f1ff3e6_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8
theorem rule_257d9f1ff3e6_32 (x1 x2 x3 x4 x5 x6 x7 x8 : Bool) :
    check_257d9f1ff3e6_32 x1 x2 x3 x4 x5 x6 x7 x8 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false := by
  simp [check_257d9f1ff3e6_32, and_assoc]
example : (check_257d9f1ff3e6_32 false false false false false false false false, check_257d9f1ff3e6_32 false false false false false false false true, check_257d9f1ff3e6_32 true false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第三十三条　在已划定的架空电力线路保护区内，违法种植的或者自然生长的树木、竹子等高杆植物可能危及电力设施安全的，电力设施产权人应当告知高杆植物产权人或者管理人及时排除障碍；拒不排除的，予以修剪或者砍伐，并不予补偿。
对电力设施保护区外，因不可抗力、自然灾害或者生产、交通等事故，造成高杆植物倾斜、倒伏严重危及电力设施安全的，电力设施产权人可以先行修剪、扶正、砍伐或者采取其他必要的安全处理措施，并应当自采取措施之日起三日内告知高杆植物产权人或者管理人，依法补办相关手续。
在架空电力线路保护区内兴建建筑物、构筑物等，供电企业不得供电。
日数余量 · 「自采取措施之日起三日内」
-/
def check_257d9f1ff3e6_33 := remaining .day 3
theorem rule_257d9f1ff3e6_33 (used : Nat) :
    (∃ r : Int, check_257d9f1ff3e6_33 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (check_257d9f1ff3e6_33 .day 2, check_257d9f1ff3e6_33 .day 3, check_257d9f1ff3e6_33 .day 4, check_257d9f1ff3e6_33 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第四十四条　供电企业在发电、供电系统正常情况下，应当连续向用电人供电。有下列情形之一的，供电企业应当按照规定中断供电：
（一）供电设施计划检修、临时检修的；
（二）用电设施不符合有关安全规范和标准，在限期内仍未整改合格的；
（三）用电设备对电网的供电质量产生干扰与妨碍，在限期内仍未整改合格的；
（四）未按供用电合同约定缴纳电费，经催告逾期仍不缴纳的；
（五）用电人用电设施存在严重威胁电力系统安全运行和人身安全的隐患，用电人拒不整改的；
（六）在限期内拒不拆除私增用电容量设施或者设备的；
（七）擅自转供电能逾期拒不改正的；
（八）违反安全用电规定用电，或者拒不执行政府制定的有序用电方案，扰乱供用电秩序的；
（九）不可抗力或者紧急避险；
（十）国家规定可以中断供电的其他情形。
任一情形 · 「有下列情形之一的，供电企业应当按照规定中断供电：」
-/
def check_257d9f1ff3e6_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_257d9f1ff3e6_44 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_257d9f1ff3e6_44 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_257d9f1ff3e6_44, and_assoc]
example : (check_257d9f1ff3e6_44 false false false false false false false false false false, check_257d9f1ff3e6_44 false false false false false false false false false true, check_257d9f1ff3e6_44 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第五十一条　有下列情形之一的，供电企业应当在二十四小时内恢复供电：
（一）因窃电被中断供电的用电人停止窃电行为，补缴电费并承担了损害赔偿责任；
（二）被中断供电的用电人提供了担保；
（三）电力行政管理部门或者电力监管机构作出了恢复供电的书面决定。
任一情形 · 「有下列情形之一的，供电企业应当在二十四小时内恢复供电：」
-/
def check_257d9f1ff3e6_51 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_257d9f1ff3e6_51 (x1 x2 x3 : Bool) :
    check_257d9f1ff3e6_51 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_257d9f1ff3e6_51, and_assoc]
example : (check_257d9f1ff3e6_51 false false false, check_257d9f1ff3e6_51 false false true, check_257d9f1ff3e6_51 true false false) =
    (false, true, true) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第五十三条　违反本条例第九条第（一）项、第（四）项规定的，由电力监管机构责令改正；拒不改正的，处以十万元以上一百万元以下罚款。
违反本条例第九条第（三）项、第（五）项规定的，由电力监管机构责令改正，给予警告；情节严重的，对直接负责人的主管人员和其他直接责任人员，依法给予处分；造成用电人损失的，依法承担赔偿责任。
罚款区间 · 「十万元以上一百万元以下罚款」
-/
def check_257d9f1ff3e6_53 := inBand 10000000 100000000
theorem rule_257d9f1ff3e6_53 (fen : Nat) :
    check_257d9f1ff3e6_53 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_257d9f1ff3e6_53 9999999, check_257d9f1ff3e6_53 10000000, check_257d9f1ff3e6_53 100000000, check_257d9f1ff3e6_53 100000001) =
    (false, true, true, false) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第五十四条　违反本条例第十七条第一款规定的，由电力行政管理部门责令改正，拒不改正的，处以一万元以上三万元以下罚款；造成用电人损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def check_257d9f1ff3e6_54 := inBand 1000000 3000000
theorem rule_257d9f1ff3e6_54 (fen : Nat) :
    check_257d9f1ff3e6_54 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (check_257d9f1ff3e6_54 999999, check_257d9f1ff3e6_54 1000000, check_257d9f1ff3e6_54 3000000, check_257d9f1ff3e6_54 3000001) =
    (false, true, true, false) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第五十七条　违反本条例第三十条、第三十一条规定的，由电力行政管理部门责令改正；拒不改正的，处五百元以上五千元以下的罚款。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_257d9f1ff3e6_57 := inBand 50000 500000
theorem rule_257d9f1ff3e6_57 (fen : Nat) :
    check_257d9f1ff3e6_57 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_257d9f1ff3e6_57 49999, check_257d9f1ff3e6_57 50000, check_257d9f1ff3e6_57 500000, check_257d9f1ff3e6_57 500001) =
    (false, true, true, false) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第五十八条　违反本条例第四十四条、第四十五条规定的，由电力监管机构给予警告，并责令限期改正；情节严重的，处一千元以上一万元以下罚款，对有关主管人员和直接责任人员依法给予处分；给用电人造成损失的，依法承担赔偿责任。
罚款区间 · 「一千元以上一万元以下罚款」
-/
def check_257d9f1ff3e6_58 := inBand 100000 1000000
theorem rule_257d9f1ff3e6_58 (fen : Nat) :
    check_257d9f1ff3e6_58 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_257d9f1ff3e6_58 99999, check_257d9f1ff3e6_58 100000, check_257d9f1ff3e6_58 1000000, check_257d9f1ff3e6_58 1000001) =
    (false, true, true, false) := by decide

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文
第六十条　违反本条例第四十九条胁迫、指使、协助他人窃电或者向他人传授窃电方法的，由电力行政管理部门责令停止违法行为，没收违法所得，并处二千元以上一万元以下罚款；构成犯罪的，依法追究刑事责任。
违反本条例第四十九条规定，制造窃电装置的，由电力行政管理部门责令停止违法行为，没收生产工具、窃电装置及违法所得，情节严重的并处生产窃电装置货值金额二倍以上五倍以下的罚款；销售窃电装置的，责令停止违法行为，没收窃电装置及违法所得，情节严重的，并处销售窃电装置货值金额一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
罚款区间 · 「二千元以上一万元以下罚款」
-/
def check_257d9f1ff3e6_60 := inBand 200000 1000000
theorem rule_257d9f1ff3e6_60 (fen : Nat) :
    check_257d9f1ff3e6_60 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_257d9f1ff3e6_60 199999, check_257d9f1ff3e6_60 200000, check_257d9f1ff3e6_60 1000000, check_257d9f1ff3e6_60 1000001) =
    (false, true, true, false) := by decide

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文
第四十六条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_c61d383ebe2d_46 := reached 20260701
theorem rule_c61d383ebe2d_46 (d : Nat) (h : check_c61d383ebe2d_46 d) (later : Nat) (le : d ≤ later) :
    check_c61d383ebe2d_46 later := reached_later h le
example : ¬ check_c61d383ebe2d_46 20260630 ∧ check_c61d383ebe2d_46 20260701 := by
  unfold check_c61d383ebe2d_46 reached
  decide

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文
第三十六条　本条例自2023年12月1日起施行。
施行日 · 「本条例自2023年12月1日起施行。」
-/
def check_79443357d75e_36 := reached 20231201
theorem rule_79443357d75e_36 (d : Nat) (h : check_79443357d75e_36 d) (later : Nat) (le : d ≤ later) :
    check_79443357d75e_36 later := reached_later h le
example : ¬ check_79443357d75e_36 20231130 ∧ check_79443357d75e_36 20231201 := by
  unfold check_79443357d75e_36 reached
  decide

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文
第二十一条　下列信息，除法律、行政法规另有规定外，有关单位应当在该信息发生或者变更后二十个工作日内在政务公众信息网上发布，供单位和个人无偿查询：
（一）地方性法规、规章和其他规范性文件；
（二）国家机关的机构设置、职能、职责和办事程序；
（三）行政许可的事项、依据、条件、需要申请人注意的事项、数量、程序、期限、实施主体和结果；
（四）收费项目、标准和依据；
（五）依照法律、法规应当公开的其他政务信息。
工作日数余量 · 「二十个工作日内」
-/
def check_87e005b3f4a7_21 := remaining .workday 20
theorem rule_87e005b3f4a7_21 (used : Nat) :
    (∃ r : Int, check_87e005b3f4a7_21 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 20 :=
  remaining_iff .workday 20 used
example : (check_87e005b3f4a7_21 .workday 19, check_87e005b3f4a7_21 .workday 20, check_87e005b3f4a7_21 .workday 21, check_87e005b3f4a7_21 .day 20) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文
第十九条　南湾水库饮用水水源准保护区内禁止下列行为：
（一）新建、扩建对水体造成污染的建设项目；
（二）改建建设项目增加排污量；
（三）向水体排放工业废渣和其他废弃物；
（四）违法运输危险化学品；
（五）使用剧毒、高残留农药；
（六）毒鱼、炸鱼以及电鱼；
（七）围湖造地、筑土拦坝等种植养殖活动；
（八）非更新性采伐、破坏水源涵养林、护岸林及保护区植被；
（九）使用未配置防污染设备和器材的机动船舶从事载人、载物等活动；
（十）对水源造成污染的其他行为。
禁止行为 · 「南湾水库饮用水水源准保护区内禁止下列行为：」
-/
def check_396681e8ad0c_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7 || x8 || x9 || x10
theorem rule_396681e8ad0c_19 (x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 : Bool) :
    check_396681e8ad0c_19 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false ∧ x8 = false ∧ x9 = false ∧ x10 = false := by
  simp [check_396681e8ad0c_19, and_assoc]
example : (check_396681e8ad0c_19 false false false false false false false false false false, check_396681e8ad0c_19 false false false false false false false false false true, check_396681e8ad0c_19 true false false false false false false false false false) =
    (false, true, true) := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文
第三十二条　违反本条例第十九条规定，按照下列规定予以处罚：
（一）违反第一、二项规定，由市生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款，并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）违反第三项规定，由市生态环境主管部门责令停止违法行为，限期采取治理措施，消除污染，处十万元以上一百万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（三）违反第四项规定，由市公安部门、交通运输行政主管部门按照职责分工责令改正，处二万元以上十万元以下罚款；
（四）违反第五项规定，由市农业行政主管部门责令停止违法行为，处五百元以上五千元以下罚款；
（五）违反第六项规定，由市渔业渔政主管部门没收捕鱼工具、渔获物和违法所得，处二千元以上二万元以下罚款；
（六）违反第七项规定，由市水行政主管部门责令停止违法行为，限期清除障碍或者采取其他补救措施，处一万元以上五万元以下罚款；
（七）违反第八项规定，由信阳市、浉河区林业行政主管部门责令停止违法行为，依照《中华人民共和国森林法》和国家有关规定处理；
（八）违反第九项规定，由市海事管理机构、渔业渔政主管部门按照职责分工，责令限期改正，处五千元以上五万元以下罚款；逾期不改正的，责令船舶临时停航。
罚款区间 · 「十万元以上五十万元以下罚款」
-/
def check_396681e8ad0c_32 := inBand 10000000 50000000
theorem rule_396681e8ad0c_32 (fen : Nat) :
    check_396681e8ad0c_32 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_396681e8ad0c_32 9999999, check_396681e8ad0c_32 10000000, check_396681e8ad0c_32 50000000, check_396681e8ad0c_32 50000001) =
    (false, true, true, false) := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文
第三十三条　违反本条例第二十条规定，按照下列规定予以处罚：
（一）违反第一项规定，由县级以上人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治；
（二）违反第二、三项规定，由市生态环境主管部门责令停止违法行为，处十万元以上五十万元以下罚款；并报经有批准权的人民政府批准，责令拆除或者关闭；
（三）违反第四项规定，由市生态环境主管部门责令停止违法行为，恢复原状，处五十元以上二百元以下罚款；
（四）违反第五项规定，由生态环境主管部门责令停止违法行为，采取治理措施消除污染，处二万元以上二十万元以下罚款，可以责令采取限制生产、停产整治等措施；拒不采取治理措施的，可以指定有治理能力的单位代为治理，所需费用由违法者承担；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；
（五）违反第六项规定，由市海事管理机构、渔业渔政主管部门按照职责分工，责令停止违法行为，处一万元以上十万元以下罚款；造成水污染的，责令限期采取治理措施，消除污染；逾期不采取治理措施的，市海事管理机构、渔业渔政主管部门可以指定有治理能力的单位代为治理，所需费用由违法者承担；
（六）违反第七项规定，由市生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭。
罚款区间 · 「五十万元以上一百万元以下的罚款」
-/
def check_396681e8ad0c_33 := inBand 50000000 100000000
theorem rule_396681e8ad0c_33 (fen : Nat) :
    check_396681e8ad0c_33 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000 :=
  offset_iff 50000000 100000000 fen (by decide)
example : (check_396681e8ad0c_33 49999999, check_396681e8ad0c_33 50000000, check_396681e8ad0c_33 100000000, check_396681e8ad0c_33 100000001) =
    (false, true, true, false) := by decide

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文
第三十四条　违反本条例第二十一条规定，按照下列规定予以处罚：
（一）违反第一项规定，由市生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款；并报经有批准权的人民政府批准，责令拆除或者关闭；
（二）违反第二项规定，从事网箱养殖或者组织进行旅游、垂钓或者其他可能污染饮用水水体的活动的，由市生态环境主管部门责令停止违法行为，处二万元以上十万元以下罚款；个人游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由生态环境主管部门责令停止违法行为，可以处五百元以下罚款；
（三）违反第三项规定，由市海事管理机构、渔业渔政主管部门按照职责分工责令停止违法行为，造成水源污染的，处二千元以上二万元以下罚款。
罚款区间 · 「十万元以上五十万元以下的罚款」
-/
def check_396681e8ad0c_34 := inBand 10000000 50000000
theorem rule_396681e8ad0c_34 (fen : Nat) :
    check_396681e8ad0c_34 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000 :=
  offset_iff 10000000 50000000 fen (by decide)
example : (check_396681e8ad0c_34 9999999, check_396681e8ad0c_34 10000000, check_396681e8ad0c_34 50000000, check_396681e8ad0c_34 50000001) =
    (false, true, true, false) := by decide

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文
第八条　举办本条例第二条第（五）项大型活动的，主办单位应当于举办日期的十日前，向举办地的县（市、区）公安机关提出书面申请；在城市举办跨区域的大型活动，向举办地的上一级公安机关提出书面申请。公安机关应当在接到书面申请之日起五日内，将许可或者不许可的决定书面通知主办单位。
公安机关对许可举办的大型活动，应当协助、督促主办单位落实安全措施。在活动过程中发生紧急情况，应当及时采取应急措施。
日数余量 · 「五日内」
-/
def check_3cac3d42e318_8 := remaining .day 5
theorem rule_3cac3d42e318_8 (used : Nat) :
    (∃ r : Int, check_3cac3d42e318_8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_3cac3d42e318_8 .day 4, check_3cac3d42e318_8 .day 5, check_3cac3d42e318_8 .day 6, check_3cac3d42e318_8 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文
第十三条　公安机关的工作人员，不得有下列行为：
（一）参与公共场所营利性的经营活动，或者受雇于业主、经营单位，为其充当保护人；
（二）徇私枉法，包庇、放纵违法犯罪活动；
（三）违反国家和本省有关规定收费、罚款；
（四）索取、收受贿赂；
（五）执行公务时玩忽职守或者刁难经营者；
（六）利用职权为本单位和个人谋取利益。
禁止行为 · 「公安机关的工作人员，不得有下列行为：」
-/
def check_3cac3d42e318_13 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_3cac3d42e318_13 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_3cac3d42e318_13 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_3cac3d42e318_13, and_assoc]
example : (check_3cac3d42e318_13 false false false false false false, check_3cac3d42e318_13 false false false false false true, check_3cac3d42e318_13 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文
第十六条　公共场所经营单位有下列情形之一的，由公安机关责令停业整顿，没收违法所得，可并处五千元以上一万元以下罚款；对治安责任人依照国家有关法律、法规规定处罚：
（一）为赌博提供条件的；
（二）设置便利色情淫亵活动设施，提供淫亵性按摩和色情陪侍服务，以色情招徕顾客的；
（三）欺骗、敲诈、勒索顾客的；
（四）制作、复制、出售或者传播淫秽、反动物品的；
（五）多次发生刑事、治安案件或者发生治安灾害事故造成严重后果的。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_3cac3d42e318_16 := inBand 500000 1000000
theorem rule_3cac3d42e318_16 (fen : Nat) :
    check_3cac3d42e318_16 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_3cac3d42e318_16 499999, check_3cac3d42e318_16 500000, check_3cac3d42e318_16 1000000, check_3cac3d42e318_16 1000001) =
    (false, true, true, false) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第十三条　技防系统竣工后，按照国家规定应当检测的，由建设单位委托具有检验资格的检测机构进行检测。检测合格，按照国家规定应当验收的，由县级以上公安机关组织验收。未经验收或者验收不合格的，不得投入使用。
公安机关应当在检测合格后的十五个工作日内完成验收。
工作日数余量 · 「十五个工作日内」
-/
def check_c5560bdb8e23_13 := remaining .workday 15
theorem rule_c5560bdb8e23_13 (used : Nat) :
    (∃ r : Int, check_c5560bdb8e23_13 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .workday 15 used
example : (check_c5560bdb8e23_13 .workday 14, check_c5560bdb8e23_13 .workday 15, check_c5560bdb8e23_13 .workday 16, check_c5560bdb8e23_13 .day 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第十六条　从事技防系统安装、运营业务的单位及其工作人员不得有下列行为：
（一）擅自拆除、损坏或者挪用系统设备、设施；
（二）无故中断或者妨碍系统的正常使用；
（三）擅自改变系统的用途和适用范围；
（四）擅自修改、删除、破坏系统运行程序和记录；
（五）不履行职责致使技防系统不能发挥正常作用；
（六）其他影响系统运行安全的行为。
禁止行为 · 「从事技防系统安装、运营业务的单位及其工作人员不得有下列行为：」
-/
def check_c5560bdb8e23_16 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_c5560bdb8e23_16 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_c5560bdb8e23_16 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_c5560bdb8e23_16, and_assoc]
example : (check_c5560bdb8e23_16 false false false false false false, check_c5560bdb8e23_16 false false false false false true, check_c5560bdb8e23_16 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第二十二条　任何单位和个人不得有下列行为：
（一）买卖、传播或者未经公安机关或者有关单位同意查看、复制技防系统采集、保存的信息；
（二）故意隐匿、删改、毁弃技防系统采集、保存的信息；
（三）擅自改变技防系统的主要用途和范围；
（四）破坏技防系统的运行程序，泄露系统的秘密。
禁止行为 · 「任何单位和个人不得有下列行为：」
-/
def check_c5560bdb8e23_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_c5560bdb8e23_22 (x1 x2 x3 x4 : Bool) :
    check_c5560bdb8e23_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_c5560bdb8e23_22, and_assoc]
example : (check_c5560bdb8e23_22 false false false false, check_c5560bdb8e23_22 false false false true, check_c5560bdb8e23_22 true false false false) =
    (false, true, true) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第二十四条　公安机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：
（一）不认真履行管理、使用和维护职责，致使由政府投资建设的技防系统不能发挥正常作用的；
（二）技防系统经检测不合格仍然同意投入使用的；
（三）非因公共安全的需要或者未征得相关单位的同意，强行对其投资建设的技防系统实行联网的；
（四）向安装技防产品或者建设技防系统的单位、个人指定技防产品以及技防系统的设计、安装、运营、维修单位，或者在履行本条例规定职责时收取费用的；
（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「公安机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分：」
-/
def check_c5560bdb8e23_24 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_c5560bdb8e23_24 (x1 x2 x3 x4 x5 : Bool) :
    check_c5560bdb8e23_24 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_c5560bdb8e23_24, and_assoc]
example : (check_c5560bdb8e23_24 false false false false false, check_c5560bdb8e23_24 false false false false true, check_c5560bdb8e23_24 true false false false false) =
    (false, true, true) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第二十五条　违反本条例第七条规定，应当安装技防系统而未安装的，由县级以上公安机关责令限期安装；逾期仍不安装的，处以五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def check_c5560bdb8e23_25 := inBand 500000 2000000
theorem rule_c5560bdb8e23_25 (fen : Nat) :
    check_c5560bdb8e23_25 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_c5560bdb8e23_25 499999, check_c5560bdb8e23_25 500000, check_c5560bdb8e23_25 2000000, check_c5560bdb8e23_25 2000001) =
    (false, true, true, false) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第二十六条　违反本条例第十一条规定，在社会公共区域，或者在宾馆客房、公共宿舍、公共浴室、更衣室、卫生间等涉及公民隐私的场所安装视频监控系统的，由县级以上公安机关责令拆除，对单位处以三千元以上三万元以下罚款；对个人处以一千元以上五千元以下罚款。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_c5560bdb8e23_26 := inBand 300000 3000000
theorem rule_c5560bdb8e23_26 (fen : Nat) :
    check_c5560bdb8e23_26 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_c5560bdb8e23_26 299999, check_c5560bdb8e23_26 300000, check_c5560bdb8e23_26 3000000, check_c5560bdb8e23_26 3000001) =
    (false, true, true, false) := by decide

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文
第二十七条　违反本条例第十六条规定的，由县级以上公安机关责令限期改正，可以处三千元以上三万元以下罚款；有违反治安管理行为的，对单位直接负责的主管人员和其他直接责任人员依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「三千元以上三万元以下罚款」
-/
def check_c5560bdb8e23_27 := inBand 300000 3000000
theorem rule_c5560bdb8e23_27 (fen : Nat) :
    check_c5560bdb8e23_27 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000 :=
  offset_iff 300000 3000000 fen (by decide)
example : (check_c5560bdb8e23_27 299999, check_c5560bdb8e23_27 300000, check_c5560bdb8e23_27 3000000, check_c5560bdb8e23_27 3000001) =
    (false, true, true, false) := by decide

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文
第五十九条　本条例自2022年12月1日起施行。
施行日 · 「本条例自2022年12月1日起施行。」
-/
def check_b66457cdcfc8_59 := reached 20221201
theorem rule_b66457cdcfc8_59 (d : Nat) (h : check_b66457cdcfc8_59 d) (later : Nat) (le : d ≤ later) :
    check_b66457cdcfc8_59 later := reached_later h le
example : ¬ check_b66457cdcfc8_59 20221130 ∧ check_b66457cdcfc8_59 20221201 := by
  unfold check_b66457cdcfc8_59 reached
  decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第四十条　养老机构不得非法吸纳社会公众资金。
养老机构预先收取服务费的，金额不得超过三个月的服务费。
养老机构因支付老年人入住期间的医疗等应急费用，收取押金的，金额不得超过一个月的服务费。服务关系终止后，养老机构应当在十日内退还预付费、押金的余额。养老机构不得收取或者变相收取其他费用。
养老机构收取的预付费、押金应当建立专户存储，并采取商业银行第三方存管方式确保资金管理使用安全。预付费、押金的收支情况，应当每季度向入住的老年人或者其监护人公布。民政部门每年应当对养老机构收取预付费、押金的情况进行监督检查。
日数余量 · 「十日内」
-/
def check_6c7ad6bbc85f_40 := remaining .day 10
theorem rule_6c7ad6bbc85f_40 (used : Nat) :
    (∃ r : Int, check_6c7ad6bbc85f_40 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_6c7ad6bbc85f_40 .day 9, check_6c7ad6bbc85f_40 .day 10, check_6c7ad6bbc85f_40 .day 11, check_6c7ad6bbc85f_40 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第八十条　享受供地优惠支持政策的养老服务设施，未取得建设工程规划许可证或者未按照建设工程规划许可进行建设的，由县级以上人民政府自然资源部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。
对于享受供地优惠支持政策的养老服务设施，擅自改变其用途或者使用性质的，由县级以上人民政府民政部门责令限期改正，没收违法所得；逾期未改正的，责令补交供地优惠费用，并处五万元以上十五万元以下罚款；情节严重的，处十五万元以上三十万元以下罚款，禁止参与养老服务领域相关项目投标活动并予以公告。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_6c7ad6bbc85f_80 := inBand 5000000 15000000
theorem rule_6c7ad6bbc85f_80 (fen : Nat) :
    check_6c7ad6bbc85f_80 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_6c7ad6bbc85f_80 4999999, check_6c7ad6bbc85f_80 5000000, check_6c7ad6bbc85f_80 15000000, check_6c7ad6bbc85f_80 15000001) =
    (false, true, true, false) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第八十一条　擅自改变政府投资或者资助建设的养老服务设施用途或者使用性质的，由县级以上人民政府民政部门责令限期改正，没收违法所得；逾期未改正的，责令退还补贴资金和有关费用，并处五万元以上十五万元以下罚款；情节严重的，处十五万元以上三十万元以下罚款，禁止参与养老服务领域相关项目投标活动并予以公告。
罚款区间 · 「五万元以上十五万元以下罚款」
-/
def check_6c7ad6bbc85f_81 := inBand 5000000 15000000
theorem rule_6c7ad6bbc85f_81 (fen : Nat) :
    check_6c7ad6bbc85f_81 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 10000000 :=
  offset_iff 5000000 15000000 fen (by decide)
example : (check_6c7ad6bbc85f_81 4999999, check_6c7ad6bbc85f_81 5000000, check_6c7ad6bbc85f_81 15000000, check_6c7ad6bbc85f_81 15000001) =
    (false, true, true, false) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第八十四条　养老机构有下列行为之一的，由县级以上人民政府民政部门责令改正，给予警告；逾期未改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款：
（一）未按照规定开展入住评估活动的；
（二）未与老年人或者其代理人签订服务协议，或者未按照协议约定提供服务的；
（三）未按照有关强制性国家标准提供服务的；
（四）暂停、终止养老服务前未按照规定提交安置方案，或者暂停、终止养老服务后未妥善安置入住老年人的；
（五）利用养老机构的房屋、场地、设施等开展与养老服务无关的活动的；
（六）未依照本条例规定预防和处置突发事件的；
（七）歧视、侮辱、虐待、遗弃老年人以及其他侵害老年人合法权益的；
（八）向负责监督检查的民政部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况真实材料的；
（九）法律、行政法规规定的其他违法行为。
养老服务机构护理人员歧视、侮辱、虐待、遗弃老年人或者其他侵犯老年人合法权益的，十年内不得从事养老服务工作；情节严重的，终生不得从事养老服务工作。
养老服务机构工作人员违反本条例有关规定，构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一万元以上五万元以下罚款」
-/
def check_6c7ad6bbc85f_84 := inBand 1000000 5000000
theorem rule_6c7ad6bbc85f_84 (fen : Nat) :
    check_6c7ad6bbc85f_84 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_6c7ad6bbc85f_84 999999, check_6c7ad6bbc85f_84 1000000, check_6c7ad6bbc85f_84 5000000, check_6c7ad6bbc85f_84 5000001) =
    (false, true, true, false) := by decide

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文
第八十七条　本条例自2022年10月1日起施行。
施行日 · 「本条例自2022年10月1日起施行。」
-/
def check_6c7ad6bbc85f_87 := reached 20221001
theorem rule_6c7ad6bbc85f_87 (d : Nat) (h : check_6c7ad6bbc85f_87 d) (later : Nat) (le : d ≤ later) :
    check_6c7ad6bbc85f_87 later := reached_later h le
example : ¬ check_6c7ad6bbc85f_87 20220930 ∧ check_6c7ad6bbc85f_87 20221001 := by
  unfold check_6c7ad6bbc85f_87 reached
  decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第三十一条　禁止下列危害航道通航安全的行为：
（一）在航道内设置渔具或者水产养殖设施；
（二）在航道和航道保护范围内倾倒砂石、泥土、垃圾以及其他废弃物；
（三）在通航建筑物及其引航道和船舶调度区内从事货物装卸、水上补能、船舶维修、捕捞等，影响通航建筑物正常运行；
（四）危害航道设施安全；
（五）在航道内非法设置拦河设施；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止下列危害航道通航安全的行为：」
-/
def check_35f68b6191dd_31 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_35f68b6191dd_31 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_35f68b6191dd_31 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_35f68b6191dd_31, and_assoc]
example : (check_35f68b6191dd_31 false false false false false false, check_35f68b6191dd_31 false false false false false true, check_35f68b6191dd_31 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第三十六条　禁止在港口水域内从事下列行为：
（一）养殖、种植活动；
（二）倾倒砂石、泥土以及其他废弃物；
（三）违法排放超过规定标准的有毒、有害物质；
（四）擅自进行可能危及港口安全的采掘、爆破活动；
（五）法律、法规禁止的其他行为。
禁止行为 · 「禁止在港口水域内从事下列行为：」
-/
def check_35f68b6191dd_36 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_35f68b6191dd_36 (x1 x2 x3 x4 x5 : Bool) :
    check_35f68b6191dd_36 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_35f68b6191dd_36, and_assoc]
example : (check_35f68b6191dd_36 false false false false false, check_35f68b6191dd_36 false false false false true, check_35f68b6191dd_36 true false false false false) =
    (false, true, true) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第五十六条　遇有下列情形之一的，由设区的市、县级人民政府交通运输主管部门发布航行通告或者航行警告，并可以采取限制航行、单向通航、封航等交通限制性措施：
（一）恶劣天气、异常水情、自然灾害；
（二）影响通航安全的水上水下作业和活动；
（三）影响航行的水上交通事故；
（四）航道实际尺度达不到维护尺度；
（五）对航行安全影响较大的其他情形。
任一情形 · 「遇有下列情形之一的，由设区的市、县级人民政府交通运输主管部门发布航行通告或者航行警告，并可以采取限制航行、单向通航、封航等交通限制性措施：」
-/
def check_35f68b6191dd_56 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_35f68b6191dd_56 (x1 x2 x3 x4 x5 : Bool) :
    check_35f68b6191dd_56 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_35f68b6191dd_56, and_assoc]
example : (check_35f68b6191dd_56 false false false false false, check_35f68b6191dd_56 false false false false true, check_35f68b6191dd_56 true false false false false) =
    (false, true, true) := by decide

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文
第八十三条　本条例自2026年7月1日起施行。
施行日 · 「本条例自2026年7月1日起施行。」
-/
def check_35f68b6191dd_83 := reached 20260701
theorem rule_35f68b6191dd_83 (d : Nat) (h : check_35f68b6191dd_83 d) (later : Nat) (le : d ≤ later) :
    check_35f68b6191dd_83 later := reached_later h le
example : ¬ check_35f68b6191dd_83 20260630 ∧ check_35f68b6191dd_83 20260701 := by
  unfold check_35f68b6191dd_83 reached
  decide

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文
第四十五条　本条例自2024年1月1日起施行。
施行日 · 「本条例自2024年1月1日起施行。」
-/
def check_8de74ae6bae2_45 := reached 20240101
theorem rule_8de74ae6bae2_45 (d : Nat) (h : check_8de74ae6bae2_45 d) (later : Nat) (le : d ≤ later) :
    check_8de74ae6bae2_45 later := reached_later h le
example : ¬ check_8de74ae6bae2_45 20231231 ∧ check_8de74ae6bae2_45 20240101 := by
  unfold check_8de74ae6bae2_45 reached
  decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文
第四十一条　在农村公路及其用地范围内禁止下列行为：
（一）设置障碍、挖沟引水、打场晒粮；
（二）从事修车洗车、摆摊设点、集市贸易等经营活动；
（三）堆放物料、倾倒垃圾；
（四）采石取土、焚烧物品、堵塞边沟；
（五）其他损坏、污染公路和影响公路畅通的行为。
禁止行为 · 「在农村公路及其用地范围内禁止下列行为：」
-/
def check_9104310cc12f_41 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_9104310cc12f_41 (x1 x2 x3 x4 x5 : Bool) :
    check_9104310cc12f_41 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_9104310cc12f_41, and_assoc]
example : (check_9104310cc12f_41 false false false false false, check_9104310cc12f_41 false false false false true, check_9104310cc12f_41 true false false false false) =
    (false, true, true) := by decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文
第五十三条　违反本条例规定，有下列行为之一的，由县级交通运输主管部门责令停止违法行为，处五百元以上五千元以下的罚款；造成村道损害的，应当限期修复或者予以赔偿：
（一）擅自占用、挖掘村道的；
（二）从事爆破等危害村道安全作业的；
（三）未经同意或者未按照公路工程技术标准的要求跨越、穿越村道修建桥梁、渡槽或者架设、埋设管线、电缆等设施的；
（四）铁轮车、履带车和其他可能损害公路路面的机具或者车辆擅自在村道上行驶的；
（五）损坏或者擅自移动、涂改村道附属设施和标志的。
罚款区间 · 「五百元以上五千元以下的罚款」
-/
def check_9104310cc12f_53 := inBand 50000 500000
theorem rule_9104310cc12f_53 (fen : Nat) :
    check_9104310cc12f_53 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000 :=
  offset_iff 50000 500000 fen (by decide)
example : (check_9104310cc12f_53 49999, check_9104310cc12f_53 50000, check_9104310cc12f_53 500000, check_9104310cc12f_53 500001) =
    (false, true, true, false) := by decide

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文
第五十四条　违反本条例规定，在村道公路建筑控制区内修建建筑物、构筑物或者擅自架设、埋设管线、电缆等设施的，由县级交通运输主管部门责令限期拆除，并处五千元以上三万元以下的罚款。
对本条例第五十三条和本条规定的违法行为，有关乡（镇）人民政府应当及时制止，并报告县级交通运输主管部门。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_9104310cc12f_54 := inBand 500000 3000000
theorem rule_9104310cc12f_54 (fen : Nat) :
    check_9104310cc12f_54 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_9104310cc12f_54 499999, check_9104310cc12f_54 500000, check_9104310cc12f_54 3000000, check_9104310cc12f_54 3000001) =
    (false, true, true, false) := by decide

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文
第五十四条　本条例自2025年10月1日起施行。
施行日 · 「本条例自2025年10月1日起施行。」
-/
def check_7d6005b5c16f_54 := reached 20251001
theorem rule_7d6005b5c16f_54 (d : Nat) (h : check_7d6005b5c16f_54 d) (later : Nat) (le : d ≤ later) :
    check_7d6005b5c16f_54 later := reached_later h le
example : ¬ check_7d6005b5c16f_54 20250930 ∧ check_7d6005b5c16f_54 20251001 := by
  unfold check_7d6005b5c16f_54 reached
  decide

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文
第五十二条　本条例自2023年1月1日起施行。
施行日 · 「本条例自2023年1月1日起施行。」
-/
def check_10eb2a81027e_52 := reached 20230101
theorem rule_10eb2a81027e_52 (d : Nat) (h : check_10eb2a81027e_52 d) (later : Nat) (le : d ≤ later) :
    check_10eb2a81027e_52 later := reached_later h le
example : ¬ check_10eb2a81027e_52 20221231 ∧ check_10eb2a81027e_52 20230101 := by
  unfold check_10eb2a81027e_52 reached
  decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第十三条　现场监察应当制作笔录，并由劳动保障监察人员和被检查单位有关负责人签名盖章。被检查单位拒绝签名盖章的，应当由劳动保障监察人员注明拒签事由。
劳动保障行政部门可以向被检查单位下达劳动保障监察询问通知书，被检查单位应当在七日内作出书面答复。
日数余量 · 「七日内」
-/
def check_693524add130_13 := remaining .day 7
theorem rule_693524add130_13 (used : Nat) :
    (∃ r : Int, check_693524add130_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_693524add130_13 .day 6, check_693524add130_13 .day 7, check_693524add130_13 .day 8, check_693524add130_13 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第十四条　劳动保障行政部门收集证据时，在证据可能灭失或者难以取得的情况下，经劳动保障行政部门负责人批准，可以先行登记保存，并应当在七日内及时作出处理决定，在此期间，当事人或者有关人员不得销毁或者转移证据。
日数余量 · 「七日内」
-/
def check_693524add130_14 := remaining .day 7
theorem rule_693524add130_14 (used : Nat) :
    (∃ r : Int, check_693524add130_14 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_693524add130_14 .day 6, check_693524add130_14 .day 7, check_693524add130_14 .day 8, check_693524add130_14 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第十五条　劳动保障行政部门对监察中发现的问题，应当按照下列情况分别作出处理：
（一）对违反劳动和社会保障法律、法规行为的投诉、举报或者监察中发现的问题，应当在七日内决定是否立案，并通知投诉人或者举报人；
（二）对违法事实不成立的，应当终止检查，并及时告知被检查单位、投诉人或者举报人；
（三）对违法行为轻微，依法可以不予处罚的，应当向被检查单位下达限期改正文书，被检查单位应当在规定时间内改正，并书面报告改正情况；
（四）对违反劳动和社会保障法律、法规，依法应当给予行政处罚的，依照《中华人民共和国行政处罚法》规定的程序给予行政处罚；
（五）对属于劳动争议纠纷的，应当告知当事人可以依法申请调解、仲裁或者提起诉讼；
（六）对涉及其他行政部门职责范围的案件，应当及时书面通知或移送有关部门依法查处；
（七）对构成犯罪的，应当移送司法机关依法处理。
日数余量 · 「七日内」
-/
def check_693524add130_15 := remaining .day 7
theorem rule_693524add130_15 (used : Nat) :
    (∃ r : Int, check_693524add130_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_693524add130_15 .day 6, check_693524add130_15 .day 7, check_693524add130_15 .day 8, check_693524add130_15 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第二十三条　用人单位违反国家和省有关女职工和未成年工特殊保护规定，侵害其合法权益的，由劳动保障行政部门责令改正，并按照每侵害一人处以一千元以上五千元以下罚款；对女职工或者未成年工造成损害的，应当依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def check_693524add130_23 := inBand 100000 500000
theorem rule_693524add130_23 (fen : Nat) :
    check_693524add130_23 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (check_693524add130_23 99999, check_693524add130_23 100000, check_693524add130_23 500000, check_693524add130_23 500001) =
    (false, true, true, false) := by decide

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文
第二十四条　用人单位有下列行为之一的，由劳动保障行政部门对用人单位处以二千元以上一万元以下罚款，对直接负责的主管人员和其他直接责任人员处以五百元以上三千元以下罚款：
（一）无理阻挠劳动保障监察人员依法行使监督检查职权的；
（二）伪造、变造有关帐册、材料或者隐匿、毁灭证据的；
（三）拒绝执行劳动保障行政部门下达的劳动保障监察询问通知书或者限期改正文书的；
（四）打击报复举报人、证人和劳动保障监察人员的。
任一情形 · 「用人单位有下列行为之一的，由劳动保障行政部门对用人单位处以二千元以上一万元以下罚款，对直接负责的主管人员和其他直接责任人员处以五百元以上三千元以下罚款：」
-/
def check_693524add130_24 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_693524add130_24 (x1 x2 x3 x4 : Bool) :
    check_693524add130_24 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_693524add130_24, and_assoc]
example : (check_693524add130_24 false false false false, check_693524add130_24 false false false true, check_693524add130_24 true false false false) =
    (false, true, true) := by decide

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文
第四十八条　本条例自2024年10月1日起施行。
施行日 · 「本条例自2024年10月1日起施行。」
-/
def check_724feb0f9d73_48 := reached 20241001
theorem rule_724feb0f9d73_48 (d : Nat) (h : check_724feb0f9d73_48 d) (later : Nat) (le : d ≤ later) :
    check_724feb0f9d73_48 later := reached_later h le
example : ¬ check_724feb0f9d73_48 20240930 ∧ check_724feb0f9d73_48 20241001 := by
  unfold check_724feb0f9d73_48 reached
  decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第十五条　在南水北调饮用水水源保护范围内，禁止下列行为：
（一）向水体排放油类、酸液、碱液或者剧毒废液；
（二）在水体清洗装贮过油类或者有毒有害污染物的车辆和容器；
（三）向水体排放、倾倒危险废物、工业固体废物、生活垃圾、建筑垃圾、粪便及其他废弃物；
（四）使用剧毒、高残留农药；
（五）使用炸药、毒药、电捕杀鱼类和其他生物；
（六）破坏水源涵养林以及与水源保护相关的植被；
（七）法律、法规禁止的其他行为。
禁止行为 · 「在南水北调饮用水水源保护范围内，禁止下列行为：」
-/
def check_8c4887704ab6_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_8c4887704ab6_15 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_8c4887704ab6_15 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_8c4887704ab6_15, and_assoc]
example : (check_8c4887704ab6_15 false false false false false false false, check_8c4887704ab6_15 false false false false false false true, check_8c4887704ab6_15 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第十六条　在饮用水水源准保护区内，除第十五条禁止的行为以外，还应当禁止下列行为：
（一）新建、扩建对水体污染严重的建设项目；改建建设项目增加排污量；
（二）设置化工原料、危险废物和易溶性、有毒有害废弃物的暂存及转运站；
（三）拦汊筑坝、围网和网箱养殖；
（四）法律、法规禁止的其他行为。
禁止行为 · 「在饮用水水源准保护区内，除第十五条禁止的行为以外，还应当禁止下列行为：」
-/
def check_8c4887704ab6_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_8c4887704ab6_16 (x1 x2 x3 x4 : Bool) :
    check_8c4887704ab6_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_8c4887704ab6_16, and_assoc]
example : (check_8c4887704ab6_16 false false false false, check_8c4887704ab6_16 false false false true, check_8c4887704ab6_16 true false false false) =
    (false, true, true) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第二十九条　禁止危害南水北调工程设施的下列行为：
（一）侵占、损毁输水渠道（管道、河道）、堤防、护岸；
（二）在地下输水管道、堤坝上方地面种植深根植物或者修建鱼池等储水设施、堆放超重物品；
（三）侵占、损毁或者擅自使用、操作专用输电线路、专用通信线路、闸门等设施；
（四）侵占、损毁交通、通信、水文水质监测等其他设施；
（五）移动、覆盖、涂改、损毁标志物；
（六）法律、法规禁止的其他行为。
禁止行为 · 「禁止危害南水北调工程设施的下列行为：」
-/
def check_8c4887704ab6_29 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_8c4887704ab6_29 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_8c4887704ab6_29 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_8c4887704ab6_29, and_assoc]
example : (check_8c4887704ab6_29 false false false false false false, check_8c4887704ab6_29 false false false false false true, check_8c4887704ab6_29 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十二条　违反本条例第十二条第二款、第二十九条第五项规定的，由所在地县级以上人民政府确定的监督管理部门责令停止违法行为，限期恢复原状；情节严重的，处二千元以上一万元以下的罚款。
罚款区间 · 「二千元以上一万元以下的罚款」
-/
def check_8c4887704ab6_62 := inBand 200000 1000000
theorem rule_8c4887704ab6_62 (fen : Nat) :
    check_8c4887704ab6_62 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000 :=
  offset_iff 200000 1000000 fen (by decide)
example : (check_8c4887704ab6_62 199999, check_8c4887704ab6_62 200000, check_8c4887704ab6_62 1000000, check_8c4887704ab6_62 1000001) =
    (false, true, true, false) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十三条　违反本条例规定，设置化工原料、危险废物和易溶性、有毒有害废弃物的暂存及转运站的，报经有批准权的人民政府批准，责令停业或者关闭，处十万元以上一百万元以下的罚款，并没收违法所得。
罚款区间 · 「十万元以上一百万元以下的罚款」
-/
def check_8c4887704ab6_63 := inBand 10000000 100000000
theorem rule_8c4887704ab6_63 (fen : Nat) :
    check_8c4887704ab6_63 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000 :=
  offset_iff 10000000 100000000 fen (by decide)
example : (check_8c4887704ab6_63 9999999, check_8c4887704ab6_63 10000000, check_8c4887704ab6_63 100000000, check_8c4887704ab6_63 100000001) =
    (false, true, true, false) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十五条　违反本条例规定，组织进行游泳、垂钓的，责令停止违法行为，处二万元以上十万元以下的罚款；个人进行游泳、垂钓的，责令停止违法行为，处二百元以上五百元以下的罚款。
违反本条例规定，组织进行放生的，责令停止违法行为，处二万元以上十万元以下的罚款；个人进行放生的，责令停止违法行为，处五千元以上二万元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def check_8c4887704ab6_65 := inBand 20000 50000
theorem rule_8c4887704ab6_65 (fen : Nat) :
    check_8c4887704ab6_65 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_8c4887704ab6_65 19999, check_8c4887704ab6_65 20000, check_8c4887704ab6_65 50000, check_8c4887704ab6_65 50001) =
    (false, true, true, false) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十六条　违反本条例规定，使用不符合国家规定防污条件的运载工具运输油类、粪便及其他有毒有害物品的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_8c4887704ab6_66 := inBand 500000 2000000
theorem rule_8c4887704ab6_66 (fen : Nat) :
    check_8c4887704ab6_66 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8c4887704ab6_66 499999, check_8c4887704ab6_66 500000, check_8c4887704ab6_66 2000000, check_8c4887704ab6_66 2000001) =
    (false, true, true, false) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十七条　违反本条例第十九条第一款第二项规定的，责令驶离；拒不驶离的，处五千元以上二万元以下的罚款。
违反本条例第十九条第一款第三项规定的，责令改正，对个人处二百元以上五百元以下的罚款，对单位处二万元以上五万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_8c4887704ab6_67 := inBand 500000 2000000
theorem rule_8c4887704ab6_67 (fen : Nat) :
    check_8c4887704ab6_67 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8c4887704ab6_67 499999, check_8c4887704ab6_67 500000, check_8c4887704ab6_67 2000000, check_8c4887704ab6_67 2000001) =
    (false, true, true, false) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十八条　违反本条例第二十七条第三款和第二十九条第一项、第三项、第四项规定的，由所在地县级以上人民政府水行政主管部门责令停止违法行为，采取补救措施，处一万元以上五万元以下的罚款；违反治安管理处罚法的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任；给他人造成损失的，依法承担赔偿责任。
罚款区间 · 「一万元以上五万元以下的罚款」
-/
def check_8c4887704ab6_68 := inBand 1000000 5000000
theorem rule_8c4887704ab6_68 (fen : Nat) :
    check_8c4887704ab6_68 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000 :=
  offset_iff 1000000 5000000 fen (by decide)
example : (check_8c4887704ab6_68 999999, check_8c4887704ab6_68 1000000, check_8c4887704ab6_68 5000000, check_8c4887704ab6_68 5000001) =
    (false, true, true, false) := by decide

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文
第六十九条　违反本条例第三十八条规定，在消落区使用农药化肥的，责令改正；拒不改正的，处五千元以上二万元以下的罚款。
罚款区间 · 「五千元以上二万元以下的罚款」
-/
def check_8c4887704ab6_69 := inBand 500000 2000000
theorem rule_8c4887704ab6_69 (fen : Nat) :
    check_8c4887704ab6_69 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (check_8c4887704ab6_69 499999, check_8c4887704ab6_69 500000, check_8c4887704ab6_69 2000000, check_8c4887704ab6_69 2000001) =
    (false, true, true, false) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文
第十六条　经营者不得以排挤竞争对手为目的，以低于成本的价格销售商品。但有下列情形之一的，不属于不正当竞争行为：
（一）销售鲜活商品；
（二）处理有效期限即将到期的商品或者其他积压的商品；
（三）季节性降价；
（四）因清偿债务、转产、歇业降价销售商品。
任一情形 · 「但有下列情形之一的，不属于不正当竞争行为：」
-/
def check_3f887d66067d_16 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_3f887d66067d_16 (x1 x2 x3 x4 : Bool) :
    check_3f887d66067d_16 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_3f887d66067d_16, and_assoc]
example : (check_3f887d66067d_16 false false false false, check_3f887d66067d_16 false false false true, check_3f887d66067d_16 true false false false) =
    (false, true, true) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文
第三十二条　大众传播媒体发布有碍公平竞争的宣传报道的，监督检查部门应责令其公开纠正，并根据情节处以五千元以上三万元以下的罚款，没收直接责任人员的违法所得。
罚款区间 · 「五千元以上三万元以下的罚款」
-/
def check_3f887d66067d_32 := inBand 500000 3000000
theorem rule_3f887d66067d_32 (fen : Nat) :
    check_3f887d66067d_32 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000 :=
  offset_iff 500000 3000000 fen (by decide)
example : (check_3f887d66067d_32 499999, check_3f887d66067d_32 500000, check_3f887d66067d_32 3000000, check_3f887d66067d_32 3000001) =
    (false, true, true, false) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文
第三十四条　经营者违背购买者意愿强行搭售商品或者附加其他不合理条件的，监督检查部门应责令其改正；拒不改正的，可以根据情节处以一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def check_3f887d66067d_34 := inBand 100000 1000000
theorem rule_3f887d66067d_34 (fen : Nat) :
    check_3f887d66067d_34 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (check_3f887d66067d_34 99999, check_3f887d66067d_34 100000, check_3f887d66067d_34 1000000, check_3f887d66067d_34 1000001) =
    (false, true, true, false) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文
第三十五条　经营者捏造、散布虚伪事实，损害竞争对手的商业信誉、商品声誉的，监督检查部门应责令其停止违法行为，消除影响，恢复名誉，并根据情节处以一万元以上二十万元以下的罚款。其中，已造成较轻影响的，处以一万元以上五万元以下的罚款；造成重大影响的，处以五万元以上十万元以下的罚款；造成严重后果，影响特别恶劣的，处以十万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上二十万元以下的罚款」
-/
def check_3f887d66067d_35 := inBand 1000000 20000000
theorem rule_3f887d66067d_35 (fen : Nat) :
    check_3f887d66067d_35 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_3f887d66067d_35 999999, check_3f887d66067d_35 1000000, check_3f887d66067d_35 20000000, check_3f887d66067d_35 20000001) =
    (false, true, true, false) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文
第三十六条　经营者采取联合方式进行不正当竞争的，监督检查部门应责令其改正，并可以根据情节，对联合各方分别处以一万元以上二十万元以下的罚款。其中，情节较轻的，处以一万元以上五万元以下的罚款；情节严重的，处以五万元以上十万元以下的罚款；情节恶劣，造成重大后果的，处以十万元以上二十万元以下的罚款。
罚款区间 · 「一万元以上二十万元以下的罚款」
-/
def check_3f887d66067d_36 := inBand 1000000 20000000
theorem rule_3f887d66067d_36 (fen : Nat) :
    check_3f887d66067d_36 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 19000000 :=
  offset_iff 1000000 20000000 fen (by decide)
example : (check_3f887d66067d_36 999999, check_3f887d66067d_36 1000000, check_3f887d66067d_36 20000000, check_3f887d66067d_36 20000001) =
    (false, true, true, false) := by decide

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文
第三十七条　经营者在经营活动中，实施强买强卖、欺行霸市以及其他方法强迫对方接受不合理的交易条件的，监督检查部门应责令其改正，并根据情节处以五百元以上一万元以下的罚款。
罚款区间 · 「五百元以上一万元以下的罚款」
-/
def check_3f887d66067d_37 := inBand 50000 1000000
theorem rule_3f887d66067d_37 (fen : Nat) :
    check_3f887d66067d_37 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 950000 :=
  offset_iff 50000 1000000 fen (by decide)
example : (check_3f887d66067d_37 49999, check_3f887d66067d_37 50000, check_3f887d66067d_37 1000000, check_3f887d66067d_37 1000001) =
    (false, true, true, false) := by decide

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文
第十九条　本规定自2026年1月1日起施行。
施行日 · 「本规定自2026年1月1日起施行。」
-/
def check_29f7a5152ef7_19 := reached 20260101
theorem rule_29f7a5152ef7_19 (d : Nat) (h : check_29f7a5152ef7_19 d) (later : Nat) (le : d ≤ later) :
    check_29f7a5152ef7_19 later := reached_later h le
example : ¬ check_29f7a5152ef7_19 20251231 ∧ check_29f7a5152ef7_19 20260101 := by
  unfold check_29f7a5152ef7_19 reached
  decide

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文
第二十三条　发展规划经本级人民代表大会审查和批准后公布实施。专项规划、区域规划应当在本级人民政府批准或者编制部门决定之日起三十日内向社会公布，法律、法规另有规定或者涉及国家秘密的除外。
发展规划主管部门应当在发展规划草案经本级人民代表大会审查和批准后，及时报送上一级发展规划主管部门备案。专项规划、区域规划编制部门应当在专项规划、区域规划公布后，及时送同级发展规划主管部门备案。
日数余量 · 「三十日内」
-/
def check_d8803f276de1_23 := remaining .day 30
theorem rule_d8803f276de1_23 (used : Nat) :
    (∃ r : Int, check_d8803f276de1_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_d8803f276de1_23 .day 29, check_d8803f276de1_23 .day 30, check_d8803f276de1_23 .day 31, check_d8803f276de1_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第二十二条　司法鉴定人有下列情形之一的，应当自行回避或由所在的司法鉴定机构决定其回避：
（一）是本案当事人或者当事人近亲属的；
（二）本人或其近亲属与本案有利害关系的；
（三）担任过本案的侦查、检察、审判人员或者证人、辩护人、诉讼代理人的；
（四）与本案有其他关系，可能影响鉴定公正的。
任一情形 · 「司法鉴定人有下列情形之一的，应当自行回避或由所在的司法鉴定机构决定其回避：」
-/
def check_d3a4547c00b5_22 (x1 x2 x3 x4 : Bool) : Bool := x1 || x2 || x3 || x4
theorem rule_d3a4547c00b5_22 (x1 x2 x3 x4 : Bool) :
    check_d3a4547c00b5_22 x1 x2 x3 x4 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false := by
  simp [check_d3a4547c00b5_22, and_assoc]
example : (check_d3a4547c00b5_22 false false false false, check_d3a4547c00b5_22 false false false true, check_d3a4547c00b5_22 true false false false) =
    (false, true, true) := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第二十五条　有下列情形之一的鉴定委托，司法鉴定机构不予受理：
（一）鉴定委托主体不合法的；
（二）送鉴材料不具备鉴定条件或与鉴定要求不相符的；
（三）委托鉴定的项目超出鉴定机构的鉴定范围的；
（四）委托鉴定的项目属于法律、法规、国家有关规定所禁止或限制的。
不予受理的，应在七日内告知委托人。
日数余量 · 「七日内」
-/
def check_d3a4547c00b5_25 := remaining .day 7
theorem rule_d3a4547c00b5_25 (used : Nat) :
    (∃ r : Int, check_d3a4547c00b5_25 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_d3a4547c00b5_25 .day 6, check_d3a4547c00b5_25 .day 7, check_d3a4547c00b5_25 .day 8, check_d3a4547c00b5_25 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3a6b0b8d
原文
第二十七条　有下列情形之一的，可以进行补充鉴定：
（一）发现新的相关鉴定材料；
（二）原鉴定项目有遗漏；
（三）其他需要补充鉴定的情况。
任一情形 · 「有下列情形之一的，可以进行补充鉴定：」
-/
def check_d3a4547c00b5_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_d3a4547c00b5_27 (x1 x2 x3 : Bool) :
    check_d3a4547c00b5_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_d3a4547c00b5_27, and_assoc]
example : (check_d3a4547c00b5_27 false false false, check_d3a4547c00b5_27 false false true, check_d3a4547c00b5_27 true false false) =
    (false, true, true) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第十三条　备案审查工作机构应当自收到备案材料之日起十日内进行形式审查，对符合备案要求的，予以备案登记；对不符合备案要求的，通知制定机关十日内补充材料或者重新报备。
对不属于本条例规定的备案范围的文件，备案审查工作机构予以退回并说明理由。
日数余量 · 「自收到备案材料之日起十日内」
-/
def check_d76a9909748f_13 := remaining .day 10
theorem rule_d76a9909748f_13 (used : Nat) :
    (∃ r : Int, check_d76a9909748f_13 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_d76a9909748f_13 .day 9, check_d76a9909748f_13 .day 10, check_d76a9909748f_13 .day 11, check_d76a9909748f_13 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第二十二条　有下列情形之一的，人大常委会可以进行专项审查：
（一）涉及党中央决策部署、国家重大改革和政策调整；
（二）涉及重要法律、法规实施；
（三）涉及法律、法规修改；
（四）涉及人民群众切身利益和社会普遍关注的重大问题；
（五）上级人民代表大会及其常务委员会要求开展专项审查；
（六）发现特定领域或者相关类别的规范性文件存在共性问题；
（七）其他需要进行专项审查的情形。
任一情形 · 「有下列情形之一的，人大常委会可以进行专项审查：」
-/
def check_d76a9909748f_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6 || x7
theorem rule_d76a9909748f_22 (x1 x2 x3 x4 x5 x6 x7 : Bool) :
    check_d76a9909748f_22 x1 x2 x3 x4 x5 x6 x7 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false ∧ x7 = false := by
  simp [check_d76a9909748f_22, and_assoc]
example : (check_d76a9909748f_22 false false false false false false false, check_d76a9909748f_22 false false false false false false true, check_d76a9909748f_22 true false false false false false false) =
    (false, true, true) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第二十四条　有下列情形之一的，可以不启动审查程序：
（一）提请审查的理由不明确或者不成立；
（二）提请审查的事项已有审查结论；
（三）提请审查的文件已经修改、废止或者失效；
（四）其他不需要启动审查程序的情形。
备案审查工作机构应当自作出不启动审查程序决定之日起五日内告知提请人。
日数余量 · 「自作出不启动审查程序决定之日起五日内」
-/
def check_d76a9909748f_24 := remaining .day 5
theorem rule_d76a9909748f_24 (used : Nat) :
    (∃ r : Int, check_d76a9909748f_24 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_d76a9909748f_24 .day 4, check_d76a9909748f_24 .day 5, check_d76a9909748f_24 .day 6, check_d76a9909748f_24 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第二十八条　备案审查工作机构认为规范性文件应当予以纠正，经与制定机关沟通达成一致意见的，制定机关应当在十五日内提出书面处理计划。书面处理计划包括处理方式、完成时限和责任单位等内容。制定机关应当在三个月内完成处理工作，最长不得超过六个月。
规范性文件违反法律、法规规定的，制定机关应当立即停止执行，或者立即停止执行违反法律、法规的相关内容，并向社会公告。
日数余量 · 「十五日内」
-/
def check_d76a9909748f_28 := remaining .day 15
theorem rule_d76a9909748f_28 (used : Nat) :
    (∃ r : Int, check_d76a9909748f_28 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d76a9909748f_28 .day 14, check_d76a9909748f_28 .day 15, check_d76a9909748f_28 .day 16, check_d76a9909748f_28 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第三十四条　人大常委会应当将规范性文件备案审查工作列入年度工作要点，每年听取和审议备案审查工作情况报告。
备案审查工作情况报告包括规范性文件报送备案情况、开展审查情况、审查发现的问题、纠正处理情况等内容。备案审查工作情况报告应当在本级人大常委会公报或者门户网站上公开。
备案审查工作机构应当自备案审查工作情况报告审议结束之日起十五日内将报告及审议情况，报送上一级人大常委会备案审查工作机构。
日数余量 · 「自备案审查工作情况报告审议结束之日起十五日内」
-/
def check_d76a9909748f_34 := remaining .day 15
theorem rule_d76a9909748f_34 (used : Nat) :
    (∃ r : Int, check_d76a9909748f_34 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_d76a9909748f_34 .day 14, check_d76a9909748f_34 .day 15, check_d76a9909748f_34 .day 16, check_d76a9909748f_34 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文
第四十条　本条例自2025年3月1日起施行。
施行日 · 「本条例自2025年3月1日起施行。」
-/
def check_d76a9909748f_40 := reached 20250301
theorem rule_d76a9909748f_40 (d : Nat) (h : check_d76a9909748f_40 d) (later : Nat) (le : d ≤ later) :
    check_d76a9909748f_40 later := reached_later h le
example : ¬ check_d76a9909748f_40 20250228 ∧ check_d76a9909748f_40 20250301 := by
  unfold check_d76a9909748f_40 reached
  decide

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文
第六十四条　违反本条例第十八条规定，接受省外转入固体废物的单位发现固体废物的名称、数量、特性、形态等与审批内容或者报送信息不符，未及时向所在地生态环境主管部门报告的，由生态环境主管部门责令改正，处三千元以上一万元以下的罚款。
罚款区间 · 「三千元以上一万元以下的罚款」
-/
def check_044d9136fc0b_64 := inBand 300000 1000000
theorem rule_044d9136fc0b_64 (fen : Nat) :
    check_044d9136fc0b_64 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 700000 :=
  offset_iff 300000 1000000 fen (by decide)
example : (check_044d9136fc0b_64 299999, check_044d9136fc0b_64 300000, check_044d9136fc0b_64 1000000, check_044d9136fc0b_64 1000001) =
    (false, true, true, false) := by decide

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文
第六十五条　违反本条例第二十二条第二款规定，工业固体废物产生单位未按照规定建立工业固体废物管理台账并如实记录的，由生态环境主管部门责令改正；拒不改正的，处五万元以上二十万元以下的罚款。
违反本条例第三十二条第一款规定，危险废物产生单位未按照规定建立危险废物管理台账并如实记录的，由生态环境主管部门责令改正，没收违法所得，并处五万元以上二十万元以下的罚款，拒不改正的，处二十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上一百万元以下的罚款」
-/
def check_044d9136fc0b_65 := inBand 20000000 100000000
theorem rule_044d9136fc0b_65 (fen : Nat) :
    check_044d9136fc0b_65 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000 :=
  offset_iff 20000000 100000000 fen (by decide)
example : (check_044d9136fc0b_65 19999999, check_044d9136fc0b_65 20000000, check_044d9136fc0b_65 100000000, check_044d9136fc0b_65 100000001) =
    (false, true, true, false) := by decide

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文
第六十七条　违反本条例第三十四条第二款规定，危险废物道路运输单位未采取防止污染环境的措施，造成危险废物扬散、流失、渗漏或者其他环境污染的，由生态环境主管部门责令改正，处二十万元以上二百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。
罚款区间 · 「二十万元以上二百万元以下的罚款」
-/
def check_044d9136fc0b_67 := inBand 20000000 200000000
theorem rule_044d9136fc0b_67 (fen : Nat) :
    check_044d9136fc0b_67 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000 :=
  offset_iff 20000000 200000000 fen (by decide)
example : (check_044d9136fc0b_67 19999999, check_044d9136fc0b_67 20000000, check_044d9136fc0b_67 200000000, check_044d9136fc0b_67 200000001) =
    (false, true, true, false) := by decide

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文
第六条　凡属本条例第四条所列建设项目，建设单位应当报国家安全机关审查批准。
发展改革、自然资源、住房城乡建设、商务、生态环境等部门在受理建设单位申请时，对属于本条例第四条所列的建设项目，应当书面告知建设单位先期进行涉及国家安全事项审批。
国家安全机关应当在接到建设单位的申报材料后十日内予以审批。经国家安全机关审查批准后，相关部门方可办理有关手续。
日数余量 · 「十日内」
-/
def check_5dacc0773899_6 := remaining .day 10
theorem rule_5dacc0773899_6 (used : Nat) :
    (∃ r : Int, check_5dacc0773899_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_5dacc0773899_6 .day 9, check_5dacc0773899_6 .day 10, check_5dacc0773899_6 .day 11, check_5dacc0773899_6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文
第十八条　建设单位违反本条例第六条第一款规定的，由国家安全机关责令改正；拒不改正的，责令停止建设或者使用，属于非经营性质的，可并处五千元以上一万元以下罚款，属于经营性质的，可并处一万元以上五万元以下罚款。
国家安全机关在涉及国家安全事项的建设项目审查中发现失信行为的，依法将相关失信信息共享至信用信息共享平台，由相关部门依法予以惩戒。
罚款区间 · 「五千元以上一万元以下罚款」
-/
def check_5dacc0773899_18 := inBand 500000 1000000
theorem rule_5dacc0773899_18 (fen : Nat) :
    check_5dacc0773899_18 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_5dacc0773899_18 499999, check_5dacc0773899_18 500000, check_5dacc0773899_18 1000000, check_5dacc0773899_18 1000001) =
    (false, true, true, false) := by decide

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文
第十八条　立案应当符合下列条件：
（一）有明确的行为人；
（二）有违反土地管理法律、法规的事实；
（三）依照土地管理法律、法规应当追究法律责任的；
（四）属于本部门管辖的。
经查证符合前款条件的，应当受理，并在七日内报本级土地管理部门负责人批准立案。
日数余量 · 「七日内」
-/
def check_da4667a964d0_18 := remaining .day 7
theorem rule_da4667a964d0_18 (used : Nat) :
    (∃ r : Int, check_da4667a964d0_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_da4667a964d0_18 .day 6, check_da4667a964d0_18 .day 7, check_da4667a964d0_18 .day 8, check_da4667a964d0_18 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文
第二十三条　案件调查结束后，承办人应写出土地违法案件调查报告，经本级土地管理部门负责人审查，依法分别作出如下决定：
（一）土地违法行为经查证属实，依法应当给予行政处罚的，作出行政处罚决定，并制作《土地违法案件行政处罚决定书》；
（二）认定侵犯土地所有权或者使用权的，作出行政处理决定，并制作《土地侵权行为处理决定书》；
（三）违法事实不能成立的，不得给予行政处罚；
（四）违法行为已构成犯罪的，移送司法机关。
对情节复杂或者重大违法行为给予较重的行政处罚的，管辖案件的土地管理部门的负责人应当集体讨论决定。参加讨论人员应在讨论记录上签名。
行政处罚、处理决定书应当在七日内，依照民事诉讼法的有关规定送达当事人。
日数余量 · 「七日内」
-/
def check_da4667a964d0_23 := remaining .day 7
theorem rule_da4667a964d0_23 (used : Nat) :
    (∃ r : Int, check_da4667a964d0_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (check_da4667a964d0_23 .day 6, check_da4667a964d0_23 .day 7, check_da4667a964d0_23 .day 8, check_da4667a964d0_23 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文
第六十三条　各级人民政府、生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，有下列行为之一的，对负有责任的领导人员和其他直接责任人员依法给予处分：
（一）未按照规定开展土壤污染普查、详查、调查的；
（二）未按照规定开展土壤污染监测和监督检查的；
（三）未按照规定制定、更新土壤污染重点监管单位名录的；
（四）未按照规定开展土壤污染风险管控和修复工作的；
（五）在对相关评估报告评审中弄虚作假的；
（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
任一情形 · 「各级人民政府、生态环境主管部门和其他负有土壤污染防治监督管理职责的部门，有下列行为之一的，对负有责任的领导人员和其他直接责任人员依法给予处分：」
-/
def check_e299141fd178_63 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e299141fd178_63 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e299141fd178_63 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e299141fd178_63, and_assoc]
example : (check_e299141fd178_63 false false false false false false, check_e299141fd178_63 false false false false false true, check_e299141fd178_63 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文
第六十四条　违反本条例规定，土壤污染责任人或者土地使用权人有下列行为之一的，由生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下的罚款；拒不改正的，处二十万元以上一百万元以下的罚款，并委托他人代为履行，所需费用由土壤污染责任人或者土地使用权人承担；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下的罚款：
（一）未按照规定进行土壤污染状况调查的；
（二）未按照规定进行土壤污染风险评估的；
（三）未按照规定采取风险管控措施的；
（四）未按照规定实施修复的；
（五）风险管控、修复活动完成后，未另行委托有关单位对风险管控效果、修复效果进行评估的。
土壤污染责任人或者土地使用权人有前款第三项、第四项规定行为之一，情节严重的，生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门可以将案件移送公安机关依法处理。
罚款区间 · 「二万元以上二十万元以下的罚款」
-/
def check_e299141fd178_64 := inBand 2000000 20000000
theorem rule_e299141fd178_64 (fen : Nat) :
    check_e299141fd178_64 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000 :=
  offset_iff 2000000 20000000 fen (by decide)
example : (check_e299141fd178_64 1999999, check_e299141fd178_64 2000000, check_e299141fd178_64 20000000, check_e299141fd178_64 20000001) =
    (false, true, true, false) := by decide

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文
第六十六条　违反本条例规定，农业投入品生产者、销售者、使用者未按照规定及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，或者未按照规定及时回收农药包装废弃物交由专门的机构或者组织进行无害化处理的，由县级以上人民政府农业农村主管部门责令改正，处一万元以上十万元以下罚款；农业投入品使用者为个人的，可以处二百元以上二千元以下的罚款。
罚款区间 · 「一万元以上十万元以下罚款」
-/
def check_e299141fd178_66 := inBand 1000000 10000000
theorem rule_e299141fd178_66 (fen : Nat) :
    check_e299141fd178_66 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000 :=
  offset_iff 1000000 10000000 fen (by decide)
example : (check_e299141fd178_66 999999, check_e299141fd178_66 1000000, check_e299141fd178_66 10000000, check_e299141fd178_66 10000001) =
    (false, true, true, false) := by decide

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文
第七十五条　报请批准的地方性法规的规定有下列情形之一的，为抵触：
（一）超越立法权限；
（二）上位法有明确规定的，违反该规定；
（三）上位法没有明确规定的，违反上位法的基本原则和精神。
任一情形 · 「报请批准的地方性法规的规定有下列情形之一的，为抵触：」
-/
def check_8f72b9c1c125_75 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_8f72b9c1c125_75 (x1 x2 x3 : Bool) :
    check_8f72b9c1c125_75 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_8f72b9c1c125_75, and_assoc]
example : (check_8f72b9c1c125_75 false false false, check_8f72b9c1c125_75 false false true, check_8f72b9c1c125_75 true false false) =
    (false, true, true) := by decide

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文
第二十八条　禁止下列危害铁路行车安全的行为：
（一）非法拦截列车；
（二）偷乘货车，攀附行进中的列车或击打列车；
（三）在铁路两侧２０米以内的地域放牧；
（四）在铁路线路上行走或坐卧；
（五）损毁、移动铁路信号装置及其他行车装置，或在铁路线上放置障碍物；
（六）其他危害铁路行车安全的行为。
禁止行为 · 「禁止下列危害铁路行车安全的行为：」
-/
def check_0a94fb1f6351_28 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_0a94fb1f6351_28 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_0a94fb1f6351_28 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_0a94fb1f6351_28, and_assoc]
example : (check_0a94fb1f6351_28 false false false false false false, check_0a94fb1f6351_28 false false false false false true, check_0a94fb1f6351_28 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文
第三十八条　违反本条例第十一条规定，侵占、损毁、非法移动地质环境监测和保护设施及标志的，由县级以上人民政府自然资源主管部门责令停止违法行为，限期恢复原状、赔偿或者采取补救措施，可以处一千元以上三万元以下的罚款。构成犯罪的，依法追究刑事责任。
罚款区间 · 「一千元以上三万元以下的罚款」
-/
def check_c9dd69faef50_38 := inBand 100000 3000000
theorem rule_c9dd69faef50_38 (fen : Nat) :
    check_c9dd69faef50_38 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 2900000 :=
  offset_iff 100000 3000000 fen (by decide)
example : (check_c9dd69faef50_38 99999, check_c9dd69faef50_38 100000, check_c9dd69faef50_38 3000000, check_c9dd69faef50_38 3000001) =
    (false, true, true, false) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第五条　设立房地产开发企业，应当向市场监管部门申请登记。市场监管部门应当依据国家有关规定进行审查，对符合条件的，应当自收到申请之日起三十日内予以登记；对不符合条件不予登记的，应当说明理由。
日数余量 · 「自收到申请之日起三十日内」
-/
def check_05959a896a9e_5 := remaining .day 30
theorem rule_05959a896a9e_5 (used : Nat) :
    (∃ r : Int, check_05959a896a9e_5 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05959a896a9e_5 .day 29, check_05959a896a9e_5 .day 30, check_05959a896a9e_5 .day 31, check_05959a896a9e_5 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第十条　企业变更名称、住所、法定代表人等，应当在营业执照变更后三十日内，向原资质证书核发部门办理变更手续。
日数余量 · 「三十日内」
-/
def check_05959a896a9e_10 := remaining .day 30
theorem rule_05959a896a9e_10 (used : Nat) :
    (∃ r : Int, check_05959a896a9e_10 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05959a896a9e_10 .day 29, check_05959a896a9e_10 .day 30, check_05959a896a9e_10 .day 31, check_05959a896a9e_10 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第十八条　房地产开发企业在获得开发项目之日起五日内，应当到项目所在地省辖市住房城乡建设主管部门领取房地产开发项目手册。
房地产开发企业应当将项目建设过程中的主要事项如实记录在项目手册中，并送住房城乡建设主管部门备案。
日数余量 · 「五日内」
-/
def check_05959a896a9e_18 := remaining .day 5
theorem rule_05959a896a9e_18 (used : Nat) :
    (∃ r : Int, check_05959a896a9e_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_05959a896a9e_18 .day 4, check_05959a896a9e_18 .day 5, check_05959a896a9e_18 .day 6, check_05959a896a9e_18 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第二十三条　房地产开发项目的转让，必须符合《中华人民共和国城市房地产管理法》第三十九条、第四十条规定的条件。
转让房地产开发项目，受让人应当具有相应的房地产开发资质等级，转让人和受让人应当自土地使用权变更登记手续办理完毕之日起三十日内，持房地产开发项目转让合同到住房城乡建设主管部门备案。
日数余量 · 「自土地使用权变更登记手续办理完毕之日起三十日内」
-/
def check_05959a896a9e_23 := remaining .day 30
theorem rule_05959a896a9e_23 (used : Nat) :
    (∃ r : Int, check_05959a896a9e_23 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_05959a896a9e_23 .day 29, check_05959a896a9e_23 .day 30, check_05959a896a9e_23 .day 31, check_05959a896a9e_23 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第三十五条　隐瞒真实情况骗取资质证书或伪造、涂改、租借、受让资质证书开发房地产的，按照国务院《城市房地产开发经营管理条例》第三十四条的规定进行处罚；尚未从事开发活动的，处以五千元以上一万元以下的罚款。
出租、出借、转让资质证书的，由原发证机关吊销资质证书，并处以一万元的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_05959a896a9e_35 := inBand 500000 1000000
theorem rule_05959a896a9e_35 (fen : Nat) :
    check_05959a896a9e_35 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_05959a896a9e_35 499999, check_05959a896a9e_35 500000, check_05959a896a9e_35 1000000, check_05959a896a9e_35 1000001) =
    (false, true, true, false) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第三十七条　房地产开发企业未按照本条例第十条的规定办理变更手续的，由住房城乡建设主管部门给予警告，责令限期改正；逾期不改正的，处以五千元以上一万元以下的罚款。
罚款区间 · 「五千元以上一万元以下的罚款」
-/
def check_05959a896a9e_37 := inBand 500000 1000000
theorem rule_05959a896a9e_37 (fen : Nat) :
    check_05959a896a9e_37 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000 :=
  offset_iff 500000 1000000 fen (by decide)
example : (check_05959a896a9e_37 499999, check_05959a896a9e_37 500000, check_05959a896a9e_37 1000000, check_05959a896a9e_37 1000001) =
    (false, true, true, false) := by decide

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文
第四十条　房地产开发企业擅自改变房地产开发项目中涉及公共安全和公众利益的内容，侵害买受人利益的，由住房城乡建设主管部门没收其违法所得，并处以十万元以上二十万元以下的罚款。房地产开发企业应当给予买受人以经济补偿。
罚款区间 · 「十万元以上二十万元以下的罚款」
-/
def check_05959a896a9e_40 := inBand 10000000 20000000
theorem rule_05959a896a9e_40 (fen : Nat) :
    check_05959a896a9e_40 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000 :=
  offset_iff 10000000 20000000 fen (by decide)
example : (check_05959a896a9e_40 9999999, check_05959a896a9e_40 10000000, check_05959a896a9e_40 20000000, check_05959a896a9e_40 20000001) =
    (false, true, true, false) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文
第六条　县级以上人民政府是本行政区域内国有土地的产权代表。同级人民政府土地管理部门具体负责土地使用权出让、终止工作；依法对土地使用权的出让、转让、出租、抵押、终止进行监督检查。
土地使用权和地上建筑物、其他附着物转让、出租、抵押的，由房地产交易管理部门办理有关手续。权属发生变更的，当事人持有关手续到县级以上人民政府土地管理部门和房产管理部门办理权属变更登记。
在办理手续和权属变更登记时，有关部门应联合办公，并在接到申请之日后十日内办理完毕。
日数余量 · 「十日内」
-/
def check_169e13b00238_6 := remaining .day 10
theorem rule_169e13b00238_6 (used : Nat) :
    (∃ r : Int, check_169e13b00238_6 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 10 :=
  remaining_iff .day 10 used
example : (check_169e13b00238_6 .day 9, check_169e13b00238_6 .day 10, check_169e13b00238_6 .day 11, check_169e13b00238_6 .workday 10) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文
第十八条　协议出让土地使用权程序：
（一）受让人持建设项目批准文件、法人资格证书或法定代表人身份证明、资金来源证明或担保文书，向出让方提出书面申请。
（二）受让人按建设项目批准文件要求，从提出申请之日起九十日内提交土地开发建设方案及图件，与出让方协商出让金数额和付款方式等事宜。
（三）签订出让合同，受让人按合同约定给付定金。
（四）受让人在六十日内支付出让金，办理登记，领取土地使用证。
日数余量 · 「九十日内」
-/
def check_169e13b00238_18 := remaining .day 90
theorem rule_169e13b00238_18 (used : Nat) :
    (∃ r : Int, check_169e13b00238_18 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 90 :=
  remaining_iff .day 90 used
example : (check_169e13b00238_18 .day 89, check_169e13b00238_18 .day 90, check_169e13b00238_18 .day 91, check_169e13b00238_18 .workday 90) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文
第十九条　招标出让土地使用权程序：
（一）县级以上人民政府土地管理部门会同有关部门编制招标文书，由土地管理部门发布招标公告。
（二）投标者按照招标文书规定交付投标保证金（不计利息），填写投标文书，参加投标。
（三）出让方按照招标文书规定的程序确定中标者后，发出中标通知书，中标者在中标通知书规定的期限内与出让方签订出让合同，并给付出让金总额百分之十的定金。投标保证金可抵充定金。未中标者的保证金在决标后五日内予以退还。
（四）中标者在六十日内支付出让金，办理登记，领取土地使用证。
开标、评标和决标应邀请公证机关参加。
日数余量 · 「五日内」
-/
def check_169e13b00238_19 := remaining .day 5
theorem rule_169e13b00238_19 (used : Nat) :
    (∃ r : Int, check_169e13b00238_19 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (check_169e13b00238_19 .day 4, check_169e13b00238_19 .day 5, check_169e13b00238_19 .day 6, check_169e13b00238_19 .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文
第三十八条　抵押人到期未能清偿债务或在抵押合同期间宣告解散、破产的，抵押权人有权依照法律、法规和抵押合同的约定处分抵押财产，并享有优先受偿权。
因处分抵押财产而取得土地使用权和地上建筑物、其他附着物所有权的，在处分抵押财产后十五日内，应依照本规定第六条第二款的规定办理过户手续和权属变更登记。
日数余量 · 「十五日内」
-/
def check_169e13b00238_38 := remaining .day 15
theorem rule_169e13b00238_38 (used : Nat) :
    (∃ r : Int, check_169e13b00238_38 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 15 :=
  remaining_iff .day 15 used
example : (check_169e13b00238_38 .day 14, check_169e13b00238_38 .day 15, check_169e13b00238_38 .day 16, check_169e13b00238_38 .workday 15) =
    (some 1, some 0, some (-1), none) := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文
第五十条　违反本条例第二十四条规定，从事危及城镇排水与污水处理设施安全活动的，由市、县级人民政府城镇排水与污水处理主管部门责令停止违法行为，限期恢复原状或者采取其他补救措施，给予警告；逾期不采取补救措施或者造成严重后果的，对单位处十万元以上三十万元以下罚款，对个人处二万元以上十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「十万元以上三十万元以下罚款」
-/
def check_3cca5c803ff5_50 := inBand 10000000 30000000
theorem rule_3cca5c803ff5_50 (fen : Nat) :
    check_3cca5c803ff5_50 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000 :=
  offset_iff 10000000 30000000 fen (by decide)
example : (check_3cca5c803ff5_50 9999999, check_3cca5c803ff5_50 10000000, check_3cca5c803ff5_50 30000000, check_3cca5c803ff5_50 30000001) =
    (false, true, true, false) := by decide

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文
第五十一条　违反本条例第四十三条规定，由市、县级人民政府城镇排水与污水处理主管部门责令限期改正；逾期不改正的，对单位处五万元以上十万元以下罚款，对个人处一万元以上三万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款区间 · 「五万元以上十万元以下罚款」
-/
def check_3cca5c803ff5_51 := inBand 5000000 10000000
theorem rule_3cca5c803ff5_51 (fen : Nat) :
    check_3cca5c803ff5_51 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (check_3cca5c803ff5_51 4999999, check_3cca5c803ff5_51 5000000, check_3cca5c803ff5_51 10000000, check_3cca5c803ff5_51 10000001) =
    (false, true, true, false) := by decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文
第十七条　基本农田保护区内禁止下列行为：
（一）非法将耕地变为非耕地；
（二）建窑、建房、建坟或者擅自挖砂、采石、采矿、取土、堆放固体废弃物；
（三）毁坏水利设施；
（四）擅自砍伐农田防护林、防风固沙林和水土保持林；
（五）排放具有污染性的废水、废气、废渣；
（六）其他破坏基本农田的行为。
禁止行为 · 「基本农田保护区内禁止下列行为：」
-/
def check_f35c2731f1ab_17 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_f35c2731f1ab_17 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_f35c2731f1ab_17 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_f35c2731f1ab_17, and_assoc]
example : (check_f35c2731f1ab_17 false false false false false false, check_f35c2731f1ab_17 false false false false false true, check_f35c2731f1ab_17 true false false false false false) =
    (false, true, true) := by decide

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文
第二十七条　违反本条例规定，有下列行为之一的，依照国家和省有关土地管理法律、法规的规定处罚：
（一）未经批准或者采取欺骗手段骗取批准，非法占用或超过批准数量占用基本农田的；
（二）非法批准占用基本农田的；
（三）买卖或者以其他形式非法转让基本农田的。
任一情形 · 「违反本条例规定，有下列行为之一的，依照国家和省有关土地管理法律、法规的规定处罚：」
-/
def check_f35c2731f1ab_27 (x1 x2 x3 : Bool) : Bool := x1 || x2 || x3
theorem rule_f35c2731f1ab_27 (x1 x2 x3 : Bool) :
    check_f35c2731f1ab_27 x1 x2 x3 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false := by
  simp [check_f35c2731f1ab_27, and_assoc]
example : (check_f35c2731f1ab_27 false false false, check_f35c2731f1ab_27 false false true, check_f35c2731f1ab_27 true false false) =
    (false, true, true) := by decide

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文
第七十三条　本条例自2023年6月1日起施行。
施行日 · 「本条例自2023年6月1日起施行。」
-/
def check_d03b0556b916_73 := reached 20230601
theorem rule_d03b0556b916_73 (d : Nat) (h : check_d03b0556b916_73 d) (later : Nat) (le : d ≤ later) :
    check_d03b0556b916_73 later := reached_later h le
example : ¬ check_d03b0556b916_73 20230531 ∧ check_d03b0556b916_73 20230601 := by
  unfold check_d03b0556b916_73 reached
  decide

end LocalLaw.Supplement
