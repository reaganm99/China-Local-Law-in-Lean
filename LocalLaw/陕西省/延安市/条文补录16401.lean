import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第五十六条（节选）　干燥少雨季节，应当洒水，防止和减少扬尘。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_acb4bdf41d93_56 : Rule :=
  ⟨"干燥少雨季节，", "本分句依上下文确定的适用主体", "", "洒水，防止和减少扬尘", .duty⟩
theorem rule_acb4bdf41d93_56 (e : Evidence) :
    review check_acb4bdf41d93_56 e = outcome check_acb4bdf41d93_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb4bdf41d93_56.context = .yes ∧ e.party check_acb4bdf41d93_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb4bdf41d93_56.action = .yes ∧ qualification check_acb4bdf41d93_56 e = .yes :=
  review_iff check_acb4bdf41d93_56 e
example : tests check_acb4bdf41d93_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第二十二条（节选）　不得迁移、拆除作为历史文化名城（镇、村）、街区和中国传统村落关键节点、地标的革命旧址。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_424ec1f04578_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "迁移、拆除作为历史文化名城（镇、村）、街区和中国传统村落关键节点、地标的革命旧址", .ban⟩
theorem rule_424ec1f04578_22 (e : Evidence) :
    review check_424ec1f04578_22 e = outcome check_424ec1f04578_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_424ec1f04578_22.context = .yes ∧ e.party check_424ec1f04578_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_424ec1f04578_22.action = .yes ∧ qualification check_424ec1f04578_22 e = .yes :=
  review_iff check_424ec1f04578_22 e
example : tests check_424ec1f04578_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
