import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第二十二条（节选）　公安机关、国家安全机关应当依法指导、监督机关、团体、企业事业单位以及其他组织内部治安保卫和人民防线工作。
整句前提与履行义务
-/
def check_27be0a16f300_22 : Rule :=
  ⟨"公安机关、国家安全机关", "公安机关、国家安全机关", "依法", "指导、监督机关、团体、企业事业单位以及其他组织内部治安保卫和人民防线工作", .duty⟩
theorem rule_27be0a16f300_22 (e : Evidence) :
    review check_27be0a16f300_22 e = outcome check_27be0a16f300_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_27be0a16f300_22.context = .yes ∧ e.party check_27be0a16f300_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27be0a16f300_22.action = .yes ∧ qualification check_27be0a16f300_22 e = .yes :=
  review_iff check_27be0a16f300_22 e
example : tests check_27be0a16f300_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
