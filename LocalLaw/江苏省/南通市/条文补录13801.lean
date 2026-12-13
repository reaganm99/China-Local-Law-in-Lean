import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十三条（节选）　停车场年度建设计划应当包括停车场类型、责任单位、建设主体、建设时序、投资规模、资金来源和停车泊位数量等内容。
适用语境与履行义务
-/
def check_ce0b4a0c23b1_13 : Rule :=
  ⟨"停车场年度建设计划", "停车场年度建设计划", "", "包括停车场类型、责任单位、建设主体、建设时序、投资规模、资金来源和停车泊位数量等内容", .duty⟩
theorem rule_ce0b4a0c23b1_13 (e : Evidence) :
    review check_ce0b4a0c23b1_13 e = outcome check_ce0b4a0c23b1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_13.context = .yes ∧ e.party check_ce0b4a0c23b1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_13.action = .yes ∧ qualification check_ce0b4a0c23b1_13 e = .yes :=
  review_iff check_ce0b4a0c23b1_13 e
example : tests check_ce0b4a0c23b1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十六条（节选）　建筑物改变功能，停车泊位不足的，可以按照功能改变后的规范要求配建、增建停车场。
适用语境与选择办理
-/
def check_ce0b4a0c23b1_16 : Rule :=
  ⟨"建筑物改变功能，停车泊位不足的", "建筑物改变功能，停车泊位不足的", "", "按照功能改变后的规范要求配建、增建停车场", .choice⟩
theorem rule_ce0b4a0c23b1_16 (e : Evidence) :
    review check_ce0b4a0c23b1_16 e = outcome check_ce0b4a0c23b1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_16.context = .yes ∧ e.party check_ce0b4a0c23b1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_16.action = .yes ∧ qualification check_ce0b4a0c23b1_16 e = .yes :=
  review_iff check_ce0b4a0c23b1_16 e
example : tests check_ce0b4a0c23b1_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十二条（节选）　任何单位和个人不得通过擅自设置地桩、地锁等方式侵占按照本条规定施划的停车泊位。
适用语境与禁止行为
-/
def check_ce0b4a0c23b1_22 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "通过擅自设置地桩、地锁等方式侵占按照本条规定施划的停车泊位", .ban⟩
theorem rule_ce0b4a0c23b1_22 (e : Evidence) :
    review check_ce0b4a0c23b1_22 e = outcome check_ce0b4a0c23b1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_22.context = .yes ∧ e.party check_ce0b4a0c23b1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_22.action = .yes ∧ qualification check_ce0b4a0c23b1_22 e = .yes :=
  review_iff check_ce0b4a0c23b1_22 e
example : tests check_ce0b4a0c23b1_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第二十六条（节选）　短时停车应当实行免费或者收费优惠，鼓励车辆快停快走，提高停车泊位周转率。
适用语境与履行义务
-/
def check_ce0b4a0c23b1_26 : Rule :=
  ⟨"短时停车", "短时停车", "", "实行免费或者收费优惠，鼓励车辆快停快走，提高停车泊位周转率", .duty⟩
theorem rule_ce0b4a0c23b1_26 (e : Evidence) :
    review check_ce0b4a0c23b1_26 e = outcome check_ce0b4a0c23b1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce0b4a0c23b1_26.context = .yes ∧ e.party check_ce0b4a0c23b1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce0b4a0c23b1_26.action = .yes ∧ qualification check_ce0b4a0c23b1_26 e = .yes :=
  review_iff check_ce0b4a0c23b1_26 e
example : tests check_ce0b4a0c23b1_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第四十一条（节选）　广播、电视、报刊、网络等媒体单位应当配合有关部门、轨道交通经营单位开展轨道交通安全教育和宣传。
适用语境与履行义务
-/
def check_512384e65fdf_41 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体单位", "广播、电视、报刊、网络等媒体单位", "", "配合有关部门、轨道交通经营单位开展轨道交通安全教育和宣传", .duty⟩
theorem rule_512384e65fdf_41 (e : Evidence) :
    review check_512384e65fdf_41 e = outcome check_512384e65fdf_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_512384e65fdf_41.context = .yes ∧ e.party check_512384e65fdf_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_512384e65fdf_41.action = .yes ∧ qualification check_512384e65fdf_41 e = .yes :=
  review_iff check_512384e65fdf_41 e
example : tests check_512384e65fdf_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
