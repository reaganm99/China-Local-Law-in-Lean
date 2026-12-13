import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二十一条（节选）　禁止在水库水质保护区范围内新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他排放含磷、氮、重金属等严重污染水环境的项目，
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_63b72d68c5c6_21 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在水库水质保护区范围内新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他排放含磷、氮、重金属等严重污染水环境的项目", .ban⟩
theorem rule_63b72d68c5c6_21 (e : Evidence) :
    review check_63b72d68c5c6_21 e = outcome check_63b72d68c5c6_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_63b72d68c5c6_21.context = .yes ∧ e.party check_63b72d68c5c6_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_63b72d68c5c6_21.action = .yes ∧ qualification check_63b72d68c5c6_21 e = .yes :=
  review_iff check_63b72d68c5c6_21 e
example : tests check_63b72d68c5c6_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
