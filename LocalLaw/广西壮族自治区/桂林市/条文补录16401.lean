import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十八条（节选）　钟乳石资源属于国家所有，禁止任何组织或者个人侵占、破坏，擅自开采或者非法经营。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1b515a7a18f3_18 : Rule :=
  ⟨"钟乳石资源属于国家所有，", "本分句依上下文确定的适用主体", "", "任何组织或者个人侵占、破坏，擅自开采或者非法经营", .ban⟩
theorem rule_1b515a7a18f3_18 (e : Evidence) :
    review check_1b515a7a18f3_18 e = outcome check_1b515a7a18f3_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b515a7a18f3_18.context = .yes ∧ e.party check_1b515a7a18f3_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b515a7a18f3_18.action = .yes ∧ qualification check_1b515a7a18f3_18 e = .yes :=
  review_iff check_1b515a7a18f3_18 e
example : tests check_1b515a7a18f3_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第十四条（节选）　灵渠保护范围及建设控制地带内的建设项目工程设计方案应当包括相应的文物保护措施，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7d08e748f54f_14 : Rule :=
  ⟨"本条适用范围与共同条件", "灵渠保护范围及建设控制地带内的建设项目工程设计方案", "", "包括相应的文物保护措施", .duty⟩
theorem rule_7d08e748f54f_14 (e : Evidence) :
    review check_7d08e748f54f_14 e = outcome check_7d08e748f54f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d08e748f54f_14.context = .yes ∧ e.party check_7d08e748f54f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d08e748f54f_14.action = .yes ∧ qualification check_7d08e748f54f_14 e = .yes :=
  review_iff check_7d08e748f54f_14 e
example : tests check_7d08e748f54f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
