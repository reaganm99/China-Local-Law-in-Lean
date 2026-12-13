import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第六条（节选）　幼儿园布局专项规划应当以县级行政区划为单位，由县（市）教育行政部门会同发展和改革、自然资源等部门根据本行政区域国民经济和社会发展规划、国土空间规划组织编制。
同一事项的主体范围与履行义务
-/
def check_25a9e8f2d5c8_6 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "幼儿园布局专项规划", "", "以县级行政区划为单位，由县（市）教育行政部门会同发展和改革、自然资源等部门根据本行政区域国民经济和社会发展规划、国土空间规划组织编制", .duty⟩
theorem rule_25a9e8f2d5c8_6 (e : Evidence) :
    review check_25a9e8f2d5c8_6 e = outcome check_25a9e8f2d5c8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_25a9e8f2d5c8_6.context = .yes ∧ e.party check_25a9e8f2d5c8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25a9e8f2d5c8_6.action = .yes ∧ qualification check_25a9e8f2d5c8_6 e = .yes :=
  review_iff check_25a9e8f2d5c8_6 e
example : tests check_25a9e8f2d5c8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
