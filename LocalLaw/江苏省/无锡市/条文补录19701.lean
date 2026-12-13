import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第八条（节选）　养犬重点管理区内禁止个人养烈性犬和大型犬，禁养的具体品种，由公安部门会同农林部门确定，并向社会公布。
分句前提与独立禁止事项核查
-/
def check_5109e43796b2_8 : Rule :=
  ⟨"养犬重点管理区内", "本分句依上下文确定的适用主体", "", "个人养烈性犬和大型犬", .ban⟩
theorem rule_5109e43796b2_8 (e : Evidence) :
    review check_5109e43796b2_8 e = outcome check_5109e43796b2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_5109e43796b2_8.context = .yes ∧ e.party check_5109e43796b2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5109e43796b2_8.action = .yes ∧ qualification check_5109e43796b2_8 e = .yes :=
  review_iff check_5109e43796b2_8 e
example : tests check_5109e43796b2_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第十四条（节选）　公安机关可以依法对吸毒成瘾人员作出责令接受社区戒毒的决定，并出具责令社区戒毒决定书；
分句前提与独立选择许可核查
-/
def check_53e35a4c877b_14 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "依法", "对吸毒成瘾人员作出责令接受社区戒毒的决定", .choice⟩
theorem rule_53e35a4c877b_14 (e : Evidence) :
    review check_53e35a4c877b_14 e = outcome check_53e35a4c877b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_53e35a4c877b_14.context = .yes ∧ e.party check_53e35a4c877b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53e35a4c877b_14.action = .yes ∧ qualification check_53e35a4c877b_14 e = .yes :=
  review_iff check_53e35a4c877b_14 e
example : tests check_53e35a4c877b_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

end LocalLaw.Supplement
