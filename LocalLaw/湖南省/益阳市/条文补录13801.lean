import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《益阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01951d8a14d16603
原文节选
第十条（节选）　向社会公众开放的停车设施经营者或者管理者应当配建停车引导设施，建立信息管理系统，并按照城市管理部门的要求接入智慧停车管理服务平台。
适用语境与履行义务
-/
def check_107252bc72e6_10 : Rule :=
  ⟨"向社会公众开放的停车设施经营者或者管理者", "向社会公众开放的停车设施经营者或者管理者", "", "配建停车引导设施，建立信息管理系统，并按照城市管理部门的要求接入智慧停车管理服务平台", .duty⟩
theorem rule_107252bc72e6_10 (e : Evidence) :
    review check_107252bc72e6_10 e = outcome check_107252bc72e6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_107252bc72e6_10.context = .yes ∧ e.party check_107252bc72e6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_107252bc72e6_10.action = .yes ∧ qualification check_107252bc72e6_10 e = .yes :=
  review_iff check_107252bc72e6_10 e
example : tests check_107252bc72e6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
