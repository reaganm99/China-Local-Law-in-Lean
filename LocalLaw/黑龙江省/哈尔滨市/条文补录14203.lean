import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《哈尔滨市城市道路机动车停车泊位管理规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858515202d123b
原文节选
第九条（节选）　临停快走区域应当在显著位置设置好标志、标识。
适用语境与履行义务
-/
def check_cad4bcf4d01a_9 : Rule :=
  ⟨"临停快走区域", "临停快走区域", "", "在显著位置设置好标志、标识", .duty⟩
theorem rule_cad4bcf4d01a_9 (e : Evidence) :
    review check_cad4bcf4d01a_9 e = outcome check_cad4bcf4d01a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cad4bcf4d01a_9.context = .yes ∧ e.party check_cad4bcf4d01a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cad4bcf4d01a_9.action = .yes ∧ qualification check_cad4bcf4d01a_9 e = .yes :=
  review_iff check_cad4bcf4d01a_9 e
example : tests check_cad4bcf4d01a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第十八条（节选）　学校和家长应当关注并采取有效措施控制学生体重、保护牙齿健康。
适用语境与履行义务
-/
def check_a8eb9c3d8121_18 : Rule :=
  ⟨"学校和家长", "学校和家长", "", "关注并采取有效措施控制学生体重、保护牙齿健康", .duty⟩
theorem rule_a8eb9c3d8121_18 (e : Evidence) :
    review check_a8eb9c3d8121_18 e = outcome check_a8eb9c3d8121_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8eb9c3d8121_18.context = .yes ∧ e.party check_a8eb9c3d8121_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8eb9c3d8121_18.action = .yes ∧ qualification check_a8eb9c3d8121_18 e = .yes :=
  review_iff check_a8eb9c3d8121_18 e
example : tests check_a8eb9c3d8121_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第三十三条（节选）　施划方案应当经专家论证，并向社会公开征求意见。
适用语境与履行义务
-/
def check_5bb1250bb6e6_33 : Rule :=
  ⟨"施划方案", "施划方案", "", "经专家论证，并向社会公开征求意见", .duty⟩
theorem rule_5bb1250bb6e6_33 (e : Evidence) :
    review check_5bb1250bb6e6_33 e = outcome check_5bb1250bb6e6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5bb1250bb6e6_33.context = .yes ∧ e.party check_5bb1250bb6e6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5bb1250bb6e6_33.action = .yes ∧ qualification check_5bb1250bb6e6_33 e = .yes :=
  review_iff check_5bb1250bb6e6_33 e
example : tests check_5bb1250bb6e6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
