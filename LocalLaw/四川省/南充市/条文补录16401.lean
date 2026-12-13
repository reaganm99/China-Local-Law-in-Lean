import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第二十七条（节选）　地方性法规草案新设行政许可、行政处罚、行政强制措施的，存在重大意见分歧或者涉及利益关系重大调整的，以及其他涉及行政管理部门与管理相对人之间重大利害关系的，应当依法举行听证。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d463517bf8b4_27 : Rule :=
  ⟨"地方性法规草案新设行政许可、行政处罚、行政强制措施的，存在重大意见分歧或者涉及利益关系重大调整的，以及其他涉及行政管理部门与管理相对人之间重大利害关系的，", "本分句依上下文确定的适用主体", "", "依法举行听证", .duty⟩
theorem rule_d463517bf8b4_27 (e : Evidence) :
    review check_d463517bf8b4_27 e = outcome check_d463517bf8b4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d463517bf8b4_27.context = .yes ∧ e.party check_d463517bf8b4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d463517bf8b4_27.action = .yes ∧ qualification check_d463517bf8b4_27 e = .yes :=
  review_iff check_d463517bf8b4_27 e
example : tests check_d463517bf8b4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
