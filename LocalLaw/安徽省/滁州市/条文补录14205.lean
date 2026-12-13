import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第九条（节选）　公民可以根据自己的实际情况和专业特长，参与文明行为促进工作，引领社会风尚。
适用语境与选择办理
-/
def check_1b32cbeff3d9_9 : Rule :=
  ⟨"公民", "公民", "", "根据自己的实际情况和专业特长，参与文明行为促进工作，引领社会风尚", .choice⟩
theorem rule_1b32cbeff3d9_9 (e : Evidence) :
    review check_1b32cbeff3d9_9 e = outcome check_1b32cbeff3d9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b32cbeff3d9_9.context = .yes ∧ e.party check_1b32cbeff3d9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b32cbeff3d9_9.action = .yes ∧ qualification check_1b32cbeff3d9_9 e = .yes :=
  review_iff check_1b32cbeff3d9_9 e
example : tests check_1b32cbeff3d9_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
