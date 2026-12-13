import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十三条（节选）　消防救援机构可以将高层建筑日常消防安全管理行政处罚信息纳入消防安全信用记录，并依照规定予以公开。
明示主体的整句选择办理
-/
def check_414f7201db68_23 : Rule :=
  ⟨"消防救援机构", "消防救援机构", "", "将高层建筑日常消防安全管理行政处罚信息纳入消防安全信用记录，并依照规定予以公开", .choice⟩
theorem rule_414f7201db68_23 (e : Evidence) :
    review check_414f7201db68_23 e = outcome check_414f7201db68_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_414f7201db68_23.context = .yes ∧ e.party check_414f7201db68_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_414f7201db68_23.action = .yes ∧ qualification check_414f7201db68_23 e = .yes :=
  review_iff check_414f7201db68_23 e
example : tests check_414f7201db68_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
