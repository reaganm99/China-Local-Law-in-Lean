import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第十五条（节选）　立法规划和年度立法计划在实施过程中需要调整的，有关机关或者组织应当提出报告，
首项明确行为的履行义务
-/
def check_d7404f1a78c8_15 : Rule :=
  ⟨"立法规划和年度立法计划在实施过程中需要调整的", "有关机关或者组织", "", "提出报告", .duty⟩
theorem rule_d7404f1a78c8_15 (e : Evidence) :
    review check_d7404f1a78c8_15 e = outcome check_d7404f1a78c8_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7404f1a78c8_15.context = .yes ∧ e.party check_d7404f1a78c8_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7404f1a78c8_15.action = .yes ∧ qualification check_d7404f1a78c8_15 e = .yes :=
  review_iff check_d7404f1a78c8_15 e
example : tests check_d7404f1a78c8_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三十八条（节选）　电动车充电场所管理者、充电设施服务经营者应当建立保障用电安全的制度和措施，
首项明确行为的履行义务
-/
def check_b9a31a5a3abc_38 : Rule :=
  ⟨"本条适用范围与共同条件", "电动车充电场所管理者、充电设施服务经营者", "", "建立保障用电安全的制度和措施", .duty⟩
theorem rule_b9a31a5a3abc_38 (e : Evidence) :
    review check_b9a31a5a3abc_38 e = outcome check_b9a31a5a3abc_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9a31a5a3abc_38.context = .yes ∧ e.party check_b9a31a5a3abc_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9a31a5a3abc_38.action = .yes ∧ qualification check_b9a31a5a3abc_38 e = .yes :=
  review_iff check_b9a31a5a3abc_38 e
example : tests check_b9a31a5a3abc_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
