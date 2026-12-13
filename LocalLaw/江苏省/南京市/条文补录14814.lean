import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第五十三条（节选）　公共汽车经营者因承担免费和优惠乘车、开通冷僻线路运营、执行抢险救灾等政府指令性任务所增加的支出，市、区、县人民政府应当给予专项财政补贴。
适用语境与履行义务
-/
def check_ea838167428b_53 : Rule :=
  ⟨"公共汽车经营者因承担免费和优惠乘车、开通冷僻线路运营、执行抢险救灾等政府指令性任务所增加的支出", "市、区、县人民政府", "", "给予专项财政补贴", .duty⟩
theorem rule_ea838167428b_53 (e : Evidence) :
    review check_ea838167428b_53 e = outcome check_ea838167428b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea838167428b_53.context = .yes ∧ e.party check_ea838167428b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea838167428b_53.action = .yes ∧ qualification check_ea838167428b_53 e = .yes :=
  review_iff check_ea838167428b_53 e
example : tests check_ea838167428b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第五十九条（节选）　从事喷漆、车辆修理和清洗等可能污染环境的作业，应当采取防治措施，防止环境污染。
适用语境与履行义务
-/
def check_d8a6dd6de064_59 : Rule :=
  ⟨"从事喷漆、车辆修理和清洗等可能污染环境的作业", "从事喷漆、车辆修理和清洗等可能污染环境的作业", "", "采取防治措施，防止环境污染", .duty⟩
theorem rule_d8a6dd6de064_59 (e : Evidence) :
    review check_d8a6dd6de064_59 e = outcome check_d8a6dd6de064_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8a6dd6de064_59.context = .yes ∧ e.party check_d8a6dd6de064_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8a6dd6de064_59.action = .yes ∧ qualification check_d8a6dd6de064_59 e = .yes :=
  review_iff check_d8a6dd6de064_59 e
example : tests check_d8a6dd6de064_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第五十二条（节选）　市、区人民政府和江北新区管理机构应当制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案并公布。
适用语境与履行义务
-/
def check_7be9f2a3a457_52 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", "市、区人民政府和江北新区管理机构", "", "制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案并公布", .duty⟩
theorem rule_7be9f2a3a457_52 (e : Evidence) :
    review check_7be9f2a3a457_52 e = outcome check_7be9f2a3a457_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_7be9f2a3a457_52.context = .yes ∧ e.party check_7be9f2a3a457_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7be9f2a3a457_52.action = .yes ∧ qualification check_7be9f2a3a457_52 e = .yes :=
  review_iff check_7be9f2a3a457_52 e
example : tests check_7be9f2a3a457_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
