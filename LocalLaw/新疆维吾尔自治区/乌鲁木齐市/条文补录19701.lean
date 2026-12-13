import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第四条（节选）　本市公共场所禁止穿戴蒙面罩袍的管理工作实行统一管理，教育引导，依法处罚的原则。
分句前提与独立禁止事项核查
-/
def check_cb2b2b2597cb_4 : Rule :=
  ⟨"本条适用范围与共同条件", "本市公共场所", "", "穿戴蒙面罩袍的管理工作实行统一管理", .ban⟩
theorem rule_cb2b2b2597cb_4 (e : Evidence) :
    review check_cb2b2b2597cb_4 e = outcome check_cb2b2b2597cb_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb2b2b2597cb_4.context = .yes ∧ e.party check_cb2b2b2597cb_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb2b2b2597cb_4.action = .yes ∧ qualification check_cb2b2b2597cb_4 e = .yes :=
  review_iff check_cb2b2b2597cb_4 e
example : tests check_cb2b2b2597cb_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第二十二条（节选）　市公安机关应当会同市交通运输主管部门依法制定城市轨道交通禁止、限制携带物品目录，并向社会公布。
分句前提与独立义务核查
-/
def check_5c8ff840c3c6_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市公安机关", "", "会同市交通运输主管部门依法制定城市轨道交通禁止、限制携带物品目录", .duty⟩
theorem rule_5c8ff840c3c6_22 (e : Evidence) :
    review check_5c8ff840c3c6_22 e = outcome check_5c8ff840c3c6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c8ff840c3c6_22.context = .yes ∧ e.party check_5c8ff840c3c6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c8ff840c3c6_22.action = .yes ∧ qualification check_5c8ff840c3c6_22 e = .yes :=
  review_iff check_5c8ff840c3c6_22 e
example : tests check_5c8ff840c3c6_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
