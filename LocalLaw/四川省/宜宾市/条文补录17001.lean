import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第二十八条（节选）　在自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应对处置期间，公民、法人和其他组织应当服从、配合有关部门单位的统一指挥和管理，按照相关规定积极、有序参与突发事件应对工作，不造谣、不信谣、不传谣。
同一主体整组行为的履行义务
-/
def check_614c6c0a2801_28 : Rule :=
  ⟨"在自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件应对处置期间", "公民、法人和其他组织", "", "服从、配合有关部门单位的统一指挥和管理，按照相关规定积极、有序参与突发事件应对工作，不造谣、不信谣、不传谣", .duty⟩
theorem rule_614c6c0a2801_28 (e : Evidence) :
    review check_614c6c0a2801_28 e = outcome check_614c6c0a2801_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_614c6c0a2801_28.context = .yes ∧ e.party check_614c6c0a2801_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_614c6c0a2801_28.action = .yes ∧ qualification check_614c6c0a2801_28 e = .yes :=
  review_iff check_614c6c0a2801_28 e
example : tests check_614c6c0a2801_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
