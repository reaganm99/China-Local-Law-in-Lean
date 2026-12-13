import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第八条（节选）　气象主管机构和有关部门应当依法对相关单位的暴雨灾害防御工作予以监督、指导和服务。
适用语境与履行义务
-/
def check_827649f3ef20_8 : Rule :=
  ⟨"气象主管机构和有关部门", "气象主管机构和有关部门", "", "依法对相关单位的暴雨灾害防御工作予以监督、指导和服务", .duty⟩
theorem rule_827649f3ef20_8 (e : Evidence) :
    review check_827649f3ef20_8 e = outcome check_827649f3ef20_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_827649f3ef20_8.context = .yes ∧ e.party check_827649f3ef20_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_827649f3ef20_8.action = .yes ∧ qualification check_827649f3ef20_8 e = .yes :=
  review_iff check_827649f3ef20_8 e
example : tests check_827649f3ef20_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
