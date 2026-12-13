import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十六条（节选）　列入常务委员会会议第二次、第三次审议的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见，对法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿，对重要的不同意见应当在修改情况报告或者审议结果报告中予以说明。
适用语境与履行义务
-/
def check_7ec086671e9d_36 : Rule :=
  ⟨"列入常务委员会会议第二次、第三次审议的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见或者常务委员会有关的工作机构的审查意见和各方面提出的意见，对法规案进行统一审议，向常务委员会会议提出修改情况报告或者审议结果报告和法规草案修改稿", "对重要的不同意见", "", "在修改情况报告或者审议结果报告中予以说明", .duty⟩
theorem rule_7ec086671e9d_36 (e : Evidence) :
    review check_7ec086671e9d_36 e = outcome check_7ec086671e9d_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec086671e9d_36.context = .yes ∧ e.party check_7ec086671e9d_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec086671e9d_36.action = .yes ∧ qualification check_7ec086671e9d_36 e = .yes :=
  review_iff check_7ec086671e9d_36 e
example : tests check_7ec086671e9d_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
