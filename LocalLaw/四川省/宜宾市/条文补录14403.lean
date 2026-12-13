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
第三十三条（节选）　任何单位和个人发现不文明行为，有权予以劝阻。
适用语境与行使权利
-/
def check_614c6c0a2801_33 : Rule :=
  ⟨"任何单位和个人发现不文明行为", "任何单位和个人发现不文明行为", "", "予以劝阻", .right⟩
theorem rule_614c6c0a2801_33 (e : Evidence) :
    review check_614c6c0a2801_33 e = outcome check_614c6c0a2801_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_614c6c0a2801_33.context = .yes ∧ e.party check_614c6c0a2801_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_614c6c0a2801_33.action = .yes ∧ qualification check_614c6c0a2801_33 e = .yes :=
  review_iff check_614c6c0a2801_33 e
example : tests check_614c6c0a2801_33 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
