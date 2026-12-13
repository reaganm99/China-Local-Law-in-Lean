import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘潭市住宅小区电动车充电和停放安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c
原文节选
第四条（节选）　实行物业管理的住宅小区，物业服务企业应当履行电动车充电和停放安全督促责任。
适用语境与履行义务
-/
def check_dbb88ad2360d_4 : Rule :=
  ⟨"实行物业管理的住宅小区", "物业服务企业", "", "履行电动车充电和停放安全督促责任", .duty⟩
theorem rule_dbb88ad2360d_4 (e : Evidence) :
    review check_dbb88ad2360d_4 e = outcome check_dbb88ad2360d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbb88ad2360d_4.context = .yes ∧ e.party check_dbb88ad2360d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbb88ad2360d_4.action = .yes ∧ qualification check_dbb88ad2360d_4 e = .yes :=
  review_iff check_dbb88ad2360d_4 e
example : tests check_dbb88ad2360d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第十六条（节选）　有关单位应当保障养老服务从业人员的劳动权益，畅通职业发展通道。
适用语境与履行义务
-/
def check_1dd55f92e894_16 : Rule :=
  ⟨"有关单位", "有关单位", "", "保障养老服务从业人员的劳动权益，畅通职业发展通道", .duty⟩
theorem rule_1dd55f92e894_16 (e : Evidence) :
    review check_1dd55f92e894_16 e = outcome check_1dd55f92e894_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dd55f92e894_16.context = .yes ∧ e.party check_1dd55f92e894_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dd55f92e894_16.action = .yes ∧ qualification check_1dd55f92e894_16 e = .yes :=
  review_iff check_1dd55f92e894_16 e
example : tests check_1dd55f92e894_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文节选
第三条（节选）　停车设施专项规划应当公布，并将其主要内容纳入控制性详细规划。
适用语境与履行义务
-/
def check_64764830dd78_3 : Rule :=
  ⟨"停车设施专项规划", "停车设施专项规划", "", "公布，并将其主要内容纳入控制性详细规划", .duty⟩
theorem rule_64764830dd78_3 (e : Evidence) :
    review check_64764830dd78_3 e = outcome check_64764830dd78_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_64764830dd78_3.context = .yes ∧ e.party check_64764830dd78_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64764830dd78_3.action = .yes ∧ qualification check_64764830dd78_3 e = .yes :=
  review_iff check_64764830dd78_3 e
example : tests check_64764830dd78_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
