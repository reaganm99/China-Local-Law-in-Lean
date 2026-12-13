import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第三十条（节选）　候补成员有权列席业主委员会会议，不具有表决权。
同一主体整组行为的行使权利
-/
def check_6a0924ef5b6d_30 : Rule :=
  ⟨"本条适用范围与共同条件", "候补成员", "", "列席业主委员会会议，不具有表决权", .right⟩
theorem rule_6a0924ef5b6d_30 (e : Evidence) :
    review check_6a0924ef5b6d_30 e = outcome check_6a0924ef5b6d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a0924ef5b6d_30.context = .yes ∧ e.party check_6a0924ef5b6d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a0924ef5b6d_30.action = .yes ∧ qualification check_6a0924ef5b6d_30 e = .yes :=
  review_iff check_6a0924ef5b6d_30 e
example : tests check_6a0924ef5b6d_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第十八条（节选）　市交通运输、市市政公用部门应当会同市公安机关交通管理部门依据国家标准及行业标准，结合实际，制定道路交通安全设施建设标准并报市人民政府批准。
同一主体整组行为的履行义务
-/
def check_4e3e1f2a03cc_18 : Rule :=
  ⟨"本条适用范围与共同条件", "市交通运输、市市政公用部门", "", "会同市公安机关交通管理部门依据国家标准及行业标准，结合实际，制定道路交通安全设施建设标准并报市人民政府批准", .duty⟩
theorem rule_4e3e1f2a03cc_18 (e : Evidence) :
    review check_4e3e1f2a03cc_18 e = outcome check_4e3e1f2a03cc_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e3e1f2a03cc_18.context = .yes ∧ e.party check_4e3e1f2a03cc_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e3e1f2a03cc_18.action = .yes ∧ qualification check_4e3e1f2a03cc_18 e = .yes :=
  review_iff check_4e3e1f2a03cc_18 e
example : tests check_4e3e1f2a03cc_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
