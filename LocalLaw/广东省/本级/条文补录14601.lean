import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第五条（节选）　铁路运输企业、铁路监督管理机构以及其他有关部门应当公开投诉、举报电话，或者运用移动终端、互联网等现代信息技术手段，为公众投诉、举报提供便利。
适用语境与履行义务
-/
def check_e0da50bc38ba_5 : Rule :=
  ⟨"铁路运输企业、铁路监督管理机构以及其他有关部门", "铁路运输企业、铁路监督管理机构以及其他有关部门", "", "公开投诉、举报电话，或者运用移动终端、互联网等现代信息技术手段，为公众投诉、举报提供便利", .duty⟩
theorem rule_e0da50bc38ba_5 (e : Evidence) :
    review check_e0da50bc38ba_5 e = outcome check_e0da50bc38ba_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0da50bc38ba_5.context = .yes ∧ e.party check_e0da50bc38ba_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0da50bc38ba_5.action = .yes ∧ qualification check_e0da50bc38ba_5 e = .yes :=
  review_iff check_e0da50bc38ba_5 e
example : tests check_e0da50bc38ba_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
