import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十二条（节选）　市、县（区）生态环境主管部门会同公安机关根据噪声污染防治的需要，可以划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由市、县（区）公安机关交通管理部门依法设置相关标志、标线。
分句前提与独立选择许可核查
-/
def check_c2cb99ba4d3c_12 : Rule :=
  ⟨"市、县（区）生态环境主管部门会同公安机关根据噪声污染防治的需要，", "本分句依上下文确定的适用主体", "", "划定禁止机动车行驶和使用喇叭等声响装置的路段和时间", .choice⟩
theorem rule_c2cb99ba4d3c_12 (e : Evidence) :
    review check_c2cb99ba4d3c_12 e = outcome check_c2cb99ba4d3c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2cb99ba4d3c_12.context = .yes ∧ e.party check_c2cb99ba4d3c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2cb99ba4d3c_12.action = .yes ∧ qualification check_c2cb99ba4d3c_12 e = .yes :=
  review_iff check_c2cb99ba4d3c_12 e
example : tests check_c2cb99ba4d3c_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第十四条（节选）　任何单位和个人都有权劝阻吸烟者停止在禁止吸烟场所或区域内吸烟，要求场所或区域的经营者或者管理者，履行制止吸烟职责；
分句前提与独立行权核查
-/
def check_6468c4915423_14 : Rule :=
  ⟨"任何单位和个人都", "本分句依上下文确定的适用主体", "", "劝阻吸烟者停止在禁止吸烟场所或区域内吸烟", .right⟩
theorem rule_6468c4915423_14 (e : Evidence) :
    review check_6468c4915423_14 e = outcome check_6468c4915423_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_6468c4915423_14.context = .yes ∧ e.party check_6468c4915423_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6468c4915423_14.action = .yes ∧ qualification check_6468c4915423_14 e = .yes :=
  review_iff check_6468c4915423_14 e
example : tests check_6468c4915423_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
