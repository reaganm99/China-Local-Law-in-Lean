import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当加强急救能力建设，
首项明确行为的履行义务
-/
def check_e6dcb20bf463_32 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "加强急救能力建设", .duty⟩
theorem rule_e6dcb20bf463_32 (e : Evidence) :
    review check_e6dcb20bf463_32 e = outcome check_e6dcb20bf463_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_32.context = .yes ∧ e.party check_e6dcb20bf463_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_32.action = .yes ∧ qualification check_e6dcb20bf463_32 e = .yes :=
  review_iff check_e6dcb20bf463_32 e
example : tests check_e6dcb20bf463_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当加强应急献血队伍建设，
首项明确行为的履行义务
-/
def check_e6dcb20bf463_35 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）人民政府", "", "加强应急献血队伍建设", .duty⟩
theorem rule_e6dcb20bf463_35 (e : Evidence) :
    review check_e6dcb20bf463_35 e = outcome check_e6dcb20bf463_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6dcb20bf463_35.context = .yes ∧ e.party check_e6dcb20bf463_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6dcb20bf463_35.action = .yes ∧ qualification check_e6dcb20bf463_35 e = .yes :=
  review_iff check_e6dcb20bf463_35 e
example : tests check_e6dcb20bf463_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
