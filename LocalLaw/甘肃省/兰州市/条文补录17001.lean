import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第六十二条（节选）　突发事件发生后，履行统一领导职责或者组织处置突发事件的人民政府应当针对事件的性质、特点、危害程度和影响范围等，立即组织有关部门，依法采取相应的应急处置措施。
同一主体整组行为的履行义务
-/
def check_8329ec8dcfcf_62 : Rule :=
  ⟨"突发事件发生后", "履行统一领导职责或者组织处置突发事件的人民政府", "", "针对事件的性质、特点、危害程度和影响范围等，立即组织有关部门，依法采取相应的应急处置措施", .duty⟩
theorem rule_8329ec8dcfcf_62 (e : Evidence) :
    review check_8329ec8dcfcf_62 e = outcome check_8329ec8dcfcf_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_8329ec8dcfcf_62.context = .yes ∧ e.party check_8329ec8dcfcf_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8329ec8dcfcf_62.action = .yes ∧ qualification check_8329ec8dcfcf_62 e = .yes :=
  review_iff check_8329ec8dcfcf_62 e
example : tests check_8329ec8dcfcf_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
