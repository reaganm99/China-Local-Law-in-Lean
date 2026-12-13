import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二十条（节选）　环卫作业人员作业时，发现直接危及人身安全的紧急情况，有权停止作业或者采取可能的应急措施后撤离作业场所。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9f4c47e96ee3_20 : Rule :=
  ⟨"环卫作业人员作业时，发现直接危及人身安全的紧急情况，", "本分句依上下文确定的适用主体", "", "停止作业或者采取可能的应急措施后撤离作业场所", .right⟩
theorem rule_9f4c47e96ee3_20 (e : Evidence) :
    review check_9f4c47e96ee3_20 e = outcome check_9f4c47e96ee3_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f4c47e96ee3_20.context = .yes ∧ e.party check_9f4c47e96ee3_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f4c47e96ee3_20.action = .yes ∧ qualification check_9f4c47e96ee3_20 e = .yes :=
  review_iff check_9f4c47e96ee3_20 e
example : tests check_9f4c47e96ee3_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
原文节选
第十一条（节选）　市公安交通管理部门向社会公告限制交通的内容，应当包括限制交通的原因、时限、区域、车型，车辆绕行引导，公交线路走向临时调整规定，便民措施等。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1f4e67c5cacd_11 : Rule :=
  ⟨"市公安交通管理部门向社会公告限制交通的内容，", "本分句依上下文确定的适用主体", "", "包括限制交通的原因、时限、区域、车型，车辆绕行引导，公交线路走向临时调整规定，便民措施等", .duty⟩
theorem rule_1f4e67c5cacd_11 (e : Evidence) :
    review check_1f4e67c5cacd_11 e = outcome check_1f4e67c5cacd_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f4e67c5cacd_11.context = .yes ∧ e.party check_1f4e67c5cacd_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f4e67c5cacd_11.action = .yes ∧ qualification check_1f4e67c5cacd_11 e = .yes :=
  review_iff check_1f4e67c5cacd_11 e
example : tests check_1f4e67c5cacd_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第二十六条（节选）　在输水管线设施安全保护区周边，实施上述行为的，应当确保输水管线设施安全。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_11efe21df3fe_26 : Rule :=
  ⟨"在输水管线设施安全保护区周边，实施上述行为的，", "本分句依上下文确定的适用主体", "", "确保输水管线设施安全", .duty⟩
theorem rule_11efe21df3fe_26 (e : Evidence) :
    review check_11efe21df3fe_26 e = outcome check_11efe21df3fe_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_11efe21df3fe_26.context = .yes ∧ e.party check_11efe21df3fe_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11efe21df3fe_26.action = .yes ∧ qualification check_11efe21df3fe_26 e = .yes :=
  review_iff check_11efe21df3fe_26 e
example : tests check_11efe21df3fe_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
