import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十四条（节选）　前款规定的设施，管理单位应当加强日常检查，保证设施完好、运行正常、整洁有序。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fe26c23acc48_34 : Rule :=
  ⟨"前款规定的设施", "管理单位", "", "加强日常检查，保证设施完好、运行正常、整洁有序", .duty⟩
theorem rule_fe26c23acc48_34 (e : Evidence) :
    review check_fe26c23acc48_34 e = outcome check_fe26c23acc48_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe26c23acc48_34.context = .yes ∧ e.party check_fe26c23acc48_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe26c23acc48_34.action = .yes ∧ qualification check_fe26c23acc48_34 e = .yes :=
  review_iff check_fe26c23acc48_34 e
example : tests check_fe26c23acc48_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第四十一条（节选）　出租车临时停车应当按照顺行方向停靠，车身右侧紧靠道路边缘，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c558358b5288_41 : Rule :=
  ⟨"出租车临时停车", "本分句依上下文确定的适用主体", "", "按照顺行方向停靠，车身右侧紧靠道路边缘", .duty⟩
theorem rule_c558358b5288_41 (e : Evidence) :
    review check_c558358b5288_41 e = outcome check_c558358b5288_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c558358b5288_41.context = .yes ∧ e.party check_c558358b5288_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c558358b5288_41.action = .yes ∧ qualification check_c558358b5288_41 e = .yes :=
  review_iff check_c558358b5288_41 e
example : tests check_c558358b5288_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
