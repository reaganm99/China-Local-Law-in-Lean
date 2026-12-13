import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第三十五条（节选）　对阻挠、拒绝抢修供热设施，热源单位、供热单位可以依法向当地公安机关报案，由当地公安机关依法处置。
同一事项的主体范围与选择办理
-/
def check_8bd86154a2e1_35 : Rule :=
  ⟨"对阻挠、拒绝抢修供热设施", "热源单位、供热单位", "", "依法向当地公安机关报案，由当地公安机关依法处置", .choice⟩
theorem rule_8bd86154a2e1_35 (e : Evidence) :
    review check_8bd86154a2e1_35 e = outcome check_8bd86154a2e1_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_8bd86154a2e1_35.context = .yes ∧ e.party check_8bd86154a2e1_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8bd86154a2e1_35.action = .yes ∧ qualification check_8bd86154a2e1_35 e = .yes :=
  review_iff check_8bd86154a2e1_35 e
example : tests check_8bd86154a2e1_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
