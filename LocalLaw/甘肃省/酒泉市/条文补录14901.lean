import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第三十三条（节选）　有关人民政府应当根据情况及时启动应急预案，采取有效措施，保障饮用水安全。
明示主体的整句履行义务
-/
def check_0d34ae0a35ec_33 : Rule :=
  ⟨"有关人民政府", "有关人民政府", "", "根据情况及时启动应急预案，采取有效措施，保障饮用水安全", .duty⟩
theorem rule_0d34ae0a35ec_33 (e : Evidence) :
    review check_0d34ae0a35ec_33 e = outcome check_0d34ae0a35ec_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d34ae0a35ec_33.context = .yes ∧ e.party check_0d34ae0a35ec_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d34ae0a35ec_33.action = .yes ∧ qualification check_0d34ae0a35ec_33 e = .yes :=
  review_iff check_0d34ae0a35ec_33 e
example : tests check_0d34ae0a35ec_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
