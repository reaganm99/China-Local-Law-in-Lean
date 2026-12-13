import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第三十六条（节选）　体育彩票公益金应当按照国家有关规定用于全民健身事业，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ee8c890a4a03_36 : Rule :=
  ⟨"体育彩票公益金", "本分句依上下文确定的适用主体", "", "按照国家有关规定用于全民健身事业", .duty⟩
theorem rule_ee8c890a4a03_36 (e : Evidence) :
    review check_ee8c890a4a03_36 e = outcome check_ee8c890a4a03_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee8c890a4a03_36.context = .yes ∧ e.party check_ee8c890a4a03_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee8c890a4a03_36.action = .yes ∧ qualification check_ee8c890a4a03_36 e = .yes :=
  review_iff check_ee8c890a4a03_36 e
example : tests check_ee8c890a4a03_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第六十九条（节选）　城管执法部门进行监督检查的情况和对违反城乡规划行为的处理结果，应当依法公开，供公众查阅和监督。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01de1bcc0d36_69 : Rule :=
  ⟨"城管执法部门进行监督检查的情况和对违反城乡规划行为的处理结果，", "本分句依上下文确定的适用主体", "", "依法公开，供公众查阅和监督", .duty⟩
theorem rule_01de1bcc0d36_69 (e : Evidence) :
    review check_01de1bcc0d36_69 e = outcome check_01de1bcc0d36_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_01de1bcc0d36_69.context = .yes ∧ e.party check_01de1bcc0d36_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01de1bcc0d36_69.action = .yes ∧ qualification check_01de1bcc0d36_69 e = .yes :=
  review_iff check_01de1bcc0d36_69 e
example : tests check_01de1bcc0d36_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第三十条（节选）　对违反前款规定的乘客,经劝阻无效的,驾乘人员有权拒绝其乘车。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aad1d9883f2f_30 : Rule :=
  ⟨"本条适用范围与共同条件", "对违反前款规定的乘客,经劝阻无效的,驾乘人员", "", "拒绝其乘车", .right⟩
theorem rule_aad1d9883f2f_30 (e : Evidence) :
    review check_aad1d9883f2f_30 e = outcome check_aad1d9883f2f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_aad1d9883f2f_30.context = .yes ∧ e.party check_aad1d9883f2f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aad1d9883f2f_30.action = .yes ∧ qualification check_aad1d9883f2f_30 e = .yes :=
  review_iff check_aad1d9883f2f_30 e
example : tests check_aad1d9883f2f_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十条（节选）　烟草专卖行政主管部门在查处涉嫌违反烟草专卖法律、法规案件时,可以自行或者会同有关部门,在机场、车站、码头、港口和烟草专卖品的生产、经营、存储场所进行烟草专卖检查,对烟草专卖品的运输活动进行检查。
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c68bfe09d54_10 : Rule :=
  ⟨"烟草专卖行政主管部门在查处涉嫌违反烟草专卖法律、法规案件时,", "本分句依上下文确定的适用主体", "", "自行或者会同有关部门,在机场、车站、码头、港口和烟草专卖品的生产、经营、存储场所进行烟草专卖检查,对烟草专卖品的运输活动进行检查", .choice⟩
theorem rule_0c68bfe09d54_10 (e : Evidence) :
    review check_0c68bfe09d54_10 e = outcome check_0c68bfe09d54_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c68bfe09d54_10.context = .yes ∧ e.party check_0c68bfe09d54_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c68bfe09d54_10.action = .yes ∧ qualification check_0c68bfe09d54_10 e = .yes :=
  review_iff check_0c68bfe09d54_10 e
example : tests check_0c68bfe09d54_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第四十六条（节选）　风景区内从事经营活动的单位和个人应当在风景区管理机构指定的地点和划定的范围内经营，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2825c2053589_46 : Rule :=
  ⟨"本条适用范围与共同条件", "风景区内从事经营活动的单位和个人", "", "在风景区管理机构指定的地点和划定的范围内经营", .duty⟩
theorem rule_2825c2053589_46 (e : Evidence) :
    review check_2825c2053589_46 e = outcome check_2825c2053589_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_2825c2053589_46.context = .yes ∧ e.party check_2825c2053589_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2825c2053589_46.action = .yes ∧ qualification check_2825c2053589_46 e = .yes :=
  review_iff check_2825c2053589_46 e
example : tests check_2825c2053589_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e5f533eb
原文节选
第十条（节选）　志愿服务组织招募志愿者,应当以适当的方式公告志愿服务项目和志愿者的条件、数量、服务内容等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7c01f934b1eb_10 : Rule :=
  ⟨"志愿服务组织招募志愿者,", "本分句依上下文确定的适用主体", "", "以适当的方式公告志愿服务项目和志愿者的条件、数量、服务内容等", .duty⟩
theorem rule_7c01f934b1eb_10 (e : Evidence) :
    review check_7c01f934b1eb_10 e = outcome check_7c01f934b1eb_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c01f934b1eb_10.context = .yes ∧ e.party check_7c01f934b1eb_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c01f934b1eb_10.action = .yes ∧ qualification check_7c01f934b1eb_10 e = .yes :=
  review_iff check_7c01f934b1eb_10 e
example : tests check_7c01f934b1eb_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第十三条（节选）　在城市建成区内，禁止从事以动物以及动物产品生产、经营为目的的动物饲养活动。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_628777519e11_13 : Rule :=
  ⟨"在城市建成区内，", "本分句依上下文确定的适用主体", "", "从事以动物以及动物产品生产、经营为目的的动物饲养活动", .ban⟩
theorem rule_628777519e11_13 (e : Evidence) :
    review check_628777519e11_13 e = outcome check_628777519e11_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_628777519e11_13.context = .yes ∧ e.party check_628777519e11_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_628777519e11_13.action = .yes ∧ qualification check_628777519e11_13 e = .yes :=
  review_iff check_628777519e11_13 e
example : tests check_628777519e11_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二十八条（节选）　禁止向海域排放油类、酸液、碱液、剧毒废液。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aaa49c3aa5b6_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向海域排放油类、酸液、碱液、剧毒废液", .ban⟩
theorem rule_aaa49c3aa5b6_28 (e : Evidence) :
    review check_aaa49c3aa5b6_28 e = outcome check_aaa49c3aa5b6_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaa49c3aa5b6_28.context = .yes ∧ e.party check_aaa49c3aa5b6_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaa49c3aa5b6_28.action = .yes ∧ qualification check_aaa49c3aa5b6_28 e = .yes :=
  review_iff check_aaa49c3aa5b6_28 e
example : tests check_aaa49c3aa5b6_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
