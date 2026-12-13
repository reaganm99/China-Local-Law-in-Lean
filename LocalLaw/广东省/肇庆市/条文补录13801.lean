import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第二条（节选）　养老服务应当坚持以人民为中心的发展思想，坚持以老年人服务需求为导向，遵循政府主导、家庭尽责、社会参与、保障基本、适度普惠的原则，构建以居家养老为基础、社区养老为依托、机构养老为补充，医养康养相结合，与本市经济社会发展相协调，形成高质量、可持续的养老服务体系。
适用语境与履行义务
-/
def check_f491f052fffd_2 : Rule :=
  ⟨"养老服务", "养老服务", "", "坚持以人民为中心的发展思想，坚持以老年人服务需求为导向，遵循政府主导、家庭尽责、社会参与、保障基本、适度普惠的原则，构建以居家养老为基础、社区养老为依托、机构养老为补充，医养康养相结合，与本市经济社会发展相协调，形成高质量、可持续的养老服务体系", .duty⟩
theorem rule_f491f052fffd_2 (e : Evidence) :
    review check_f491f052fffd_2 e = outcome check_f491f052fffd_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_f491f052fffd_2.context = .yes ∧ e.party check_f491f052fffd_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f491f052fffd_2.action = .yes ∧ qualification check_f491f052fffd_2 e = .yes :=
  review_iff check_f491f052fffd_2 e
example : tests check_f491f052fffd_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
