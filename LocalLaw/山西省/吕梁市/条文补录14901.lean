import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第九条（节选）　国家机关、企业事业单位、社会团体及其他组织应当对本单位人员开展电动自行车交通安全和消防安全教育。
明示主体的整句履行义务
-/
def check_a5576143d476_9 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体及其他组织", "国家机关、企业事业单位、社会团体及其他组织", "", "对本单位人员开展电动自行车交通安全和消防安全教育", .duty⟩
theorem rule_a5576143d476_9 (e : Evidence) :
    review check_a5576143d476_9 e = outcome check_a5576143d476_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5576143d476_9.context = .yes ∧ e.party check_a5576143d476_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5576143d476_9.action = .yes ∧ qualification check_a5576143d476_9 e = .yes :=
  review_iff check_a5576143d476_9 e
example : tests check_a5576143d476_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
