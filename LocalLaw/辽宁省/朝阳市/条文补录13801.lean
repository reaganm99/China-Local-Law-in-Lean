import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朝阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bda8ef6a7dd8
原文节选
第五条（节选）　本市生活垃圾分类管理工作应当遵循“政府推动、全民参与、城乡统筹、循序渐进、因地制宜、简便易行”的原则，逐步提高生活垃圾减量化、资源化、无害化水平。
适用语境与履行义务
-/
def check_56f412c2b1ac_5 : Rule :=
  ⟨"本市生活垃圾分类管理工作", "本市生活垃圾分类管理工作", "", "遵循“政府推动、全民参与、城乡统筹、循序渐进、因地制宜、简便易行”的原则，逐步提高生活垃圾减量化、资源化、无害化水平", .duty⟩
theorem rule_56f412c2b1ac_5 (e : Evidence) :
    review check_56f412c2b1ac_5 e = outcome check_56f412c2b1ac_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_56f412c2b1ac_5.context = .yes ∧ e.party check_56f412c2b1ac_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56f412c2b1ac_5.action = .yes ∧ qualification check_56f412c2b1ac_5 e = .yes :=
  review_iff check_56f412c2b1ac_5 e
example : tests check_56f412c2b1ac_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
