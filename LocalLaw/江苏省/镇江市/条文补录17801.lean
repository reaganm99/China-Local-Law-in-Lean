import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第二十六条（节选）　辖市（区）交通运输主管部门、镇人民政府、街道办事处可以根据保护乡道、村道的需要，在出入口设置必要的限高、限宽、限载设施，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_55469f52a95f_26 : Rule :=
  ⟨"本条适用范围与共同条件", "辖市（区）交通运输主管部门、镇人民政府、街道办事处", "", "根据保护乡道、村道的需要，在出入口设置必要的限高、限宽、限载设施", .choice⟩
theorem rule_55469f52a95f_26 (e : Evidence) :
    review check_55469f52a95f_26 e = outcome check_55469f52a95f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_55469f52a95f_26.context = .yes ∧ e.party check_55469f52a95f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55469f52a95f_26.action = .yes ∧ qualification check_55469f52a95f_26 e = .yes :=
  review_iff check_55469f52a95f_26 e
example : tests check_55469f52a95f_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十四条（节选）　鼓励和支持对历史文化名城进行保护传承、合理利用，推动旅游和文化产业发展，但不得破坏自然景观、人文景观和历史文化资源。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb9e1d1b3a21_34 : Rule :=
  ⟨"鼓励和支持对历史文化名城进行保护传承、合理利用，推动旅游和文化产业发展，但", "本分句依上下文确定的适用主体", "", "破坏自然景观、人文景观和历史文化资源", .ban⟩
theorem rule_cb9e1d1b3a21_34 (e : Evidence) :
    review check_cb9e1d1b3a21_34 e = outcome check_cb9e1d1b3a21_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb9e1d1b3a21_34.context = .yes ∧ e.party check_cb9e1d1b3a21_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb9e1d1b3a21_34.action = .yes ∧ qualification check_cb9e1d1b3a21_34 e = .yes :=
  review_iff check_cb9e1d1b3a21_34 e
example : tests check_cb9e1d1b3a21_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第三十六条（节选）　消防救援部门统一组织和指挥火灾现场扑救，有权调动单位专职消防队和交通、供水、供电、供气、通信、医疗救护等有关单位进行灭火救援。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5f98bc38da1f_36 : Rule :=
  ⟨"消防救援部门统一组织和指挥火灾现场扑救，", "本分句依上下文确定的适用主体", "", "调动单位专职消防队和交通、供水、供电、供气、通信、医疗救护等有关单位进行灭火救援", .right⟩
theorem rule_5f98bc38da1f_36 (e : Evidence) :
    review check_5f98bc38da1f_36 e = outcome check_5f98bc38da1f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f98bc38da1f_36.context = .yes ∧ e.party check_5f98bc38da1f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f98bc38da1f_36.action = .yes ∧ qualification check_5f98bc38da1f_36 e = .yes :=
  review_iff check_5f98bc38da1f_36 e
example : tests check_5f98bc38da1f_36 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
