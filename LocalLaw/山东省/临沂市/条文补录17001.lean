import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第三十四条（节选）　农村红白理事会、村民议事会、道德评议会、禁毒禁赌会和人民调解委员会等群众组织应当通过开展议事协商、乡风评议、矛盾纠纷排查化解等工作，引导村民自我服务、自我教育、自我管理，推动形成文明乡风建设的自治机制。
同一主体整组行为的履行义务
-/
def check_5697bfb4a235_34 : Rule :=
  ⟨"本条适用范围与共同条件", "农村红白理事会、村民议事会、道德评议会、禁毒禁赌会和人民调解委员会等群众组织", "", "通过开展议事协商、乡风评议、矛盾纠纷排查化解等工作，引导村民自我服务、自我教育、自我管理，推动形成文明乡风建设的自治机制", .duty⟩
theorem rule_5697bfb4a235_34 (e : Evidence) :
    review check_5697bfb4a235_34 e = outcome check_5697bfb4a235_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5697bfb4a235_34.context = .yes ∧ e.party check_5697bfb4a235_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5697bfb4a235_34.action = .yes ∧ qualification check_5697bfb4a235_34 e = .yes :=
  review_iff check_5697bfb4a235_34 e
example : tests check_5697bfb4a235_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
