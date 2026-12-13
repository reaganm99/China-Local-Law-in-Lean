import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第六条（节选）　停车场的规划建设应当与公共交通设置相衔接，以公共建筑配套建设停车场为主，独立建设停车场为辅，道路停车泊位为补充。
适用语境与履行义务
-/
def check_d8bfaac483b1_6 : Rule :=
  ⟨"停车场的规划建设", "停车场的规划建设", "", "与公共交通设置相衔接，以公共建筑配套建设停车场为主，独立建设停车场为辅，道路停车泊位为补充", .duty⟩
theorem rule_d8bfaac483b1_6 (e : Evidence) :
    review check_d8bfaac483b1_6 e = outcome check_d8bfaac483b1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8bfaac483b1_6.context = .yes ∧ e.party check_d8bfaac483b1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8bfaac483b1_6.action = .yes ∧ qualification check_d8bfaac483b1_6 e = .yes :=
  review_iff check_d8bfaac483b1_6 e
example : tests check_d8bfaac483b1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第八条（节选）　建设项目停车设施配建指标应当每五年组织一次评估，并根据评估结果进行调整。
适用语境与履行义务
-/
def check_d8bfaac483b1_8 : Rule :=
  ⟨"建设项目停车设施配建指标", "建设项目停车设施配建指标", "", "每五年组织一次评估，并根据评估结果进行调整", .duty⟩
theorem rule_d8bfaac483b1_8 (e : Evidence) :
    review check_d8bfaac483b1_8 e = outcome check_d8bfaac483b1_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8bfaac483b1_8.context = .yes ∧ e.party check_d8bfaac483b1_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8bfaac483b1_8.action = .yes ∧ qualification check_d8bfaac483b1_8 e = .yes :=
  review_iff check_d8bfaac483b1_8 e
example : tests check_d8bfaac483b1_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
