import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《防城港市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190529a047351e8
原文节选
第十八条（节选）　多个行政执法部门对同一市场主体实施联合检查的，可以由同级人民政府确定牵头部门组织实施。
适用语境与选择办理
-/
def check_cad716ad2233_18 : Rule :=
  ⟨"多个行政执法部门对同一市场主体实施联合检查的", "多个行政执法部门对同一市场主体实施联合检查的", "", "由同级人民政府确定牵头部门组织实施", .choice⟩
theorem rule_cad716ad2233_18 (e : Evidence) :
    review check_cad716ad2233_18 e = outcome check_cad716ad2233_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_cad716ad2233_18.context = .yes ∧ e.party check_cad716ad2233_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cad716ad2233_18.action = .yes ∧ qualification check_cad716ad2233_18 e = .yes :=
  review_iff check_cad716ad2233_18 e
example : tests check_cad716ad2233_18 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第九条（节选）　对违反市容和环境卫生管理规定、损害市容和环境卫生的行为，任何人有权劝阻并向市容和环境卫生行政主管部门投诉、举报。
适用语境与行使权利
-/
def check_4ea739918036_9 : Rule :=
  ⟨"对违反市容和环境卫生管理规定、损害市容和环境卫生的行为", "任何人", "", "劝阻并向市容和环境卫生行政主管部门投诉、举报", .right⟩
theorem rule_4ea739918036_9 (e : Evidence) :
    review check_4ea739918036_9 e = outcome check_4ea739918036_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ea739918036_9.context = .yes ∧ e.party check_4ea739918036_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ea739918036_9.action = .yes ∧ qualification check_4ea739918036_9 e = .yes :=
  review_iff check_4ea739918036_9 e
example : tests check_4ea739918036_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
