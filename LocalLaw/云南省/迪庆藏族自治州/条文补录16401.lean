import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十三条（节选）　物业服务企业应当规范物业管理区域内的装饰装修等行为，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d9ccb0f1607_23 : Rule :=
  ⟨"本条适用范围与共同条件", "物业服务企业", "", "规范物业管理区域内的装饰装修等行为", .duty⟩
theorem rule_1d9ccb0f1607_23 (e : Evidence) :
    review check_1d9ccb0f1607_23 e = outcome check_1d9ccb0f1607_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_23.context = .yes ∧ e.party check_1d9ccb0f1607_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_23.action = .yes ∧ qualification check_1d9ccb0f1607_23 e = .yes :=
  review_iff check_1d9ccb0f1607_23 e
example : tests check_1d9ccb0f1607_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十七条（节选）　禁止生产、销售、提供和使用不可降解的塑料餐具、塑料袋，鼓励使用环保替代产品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1d9ccb0f1607_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "生产、销售、提供和使用不可降解的塑料餐具、塑料袋，鼓励使用环保替代产品", .ban⟩
theorem rule_1d9ccb0f1607_27 (e : Evidence) :
    review check_1d9ccb0f1607_27 e = outcome check_1d9ccb0f1607_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d9ccb0f1607_27.context = .yes ∧ e.party check_1d9ccb0f1607_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d9ccb0f1607_27.action = .yes ∧ qualification check_1d9ccb0f1607_27 e = .yes :=
  review_iff check_1d9ccb0f1607_27 e
example : tests check_1d9ccb0f1607_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
