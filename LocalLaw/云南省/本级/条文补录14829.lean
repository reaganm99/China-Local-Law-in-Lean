import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第七条（节选）　任何单位和个人都有保护农村公路、农村公路用地和农村公路附属设施的义务，有权制止、检举和控告破坏、损坏或者非法占用农村公路、农村公路用地、农村公路附属设施以及其他影响农村公路安全的违法行为。
适用语境与行使权利
-/
def check_d68e3d3cfcfe_7 : Rule :=
  ⟨"任何单位和个人都有保护农村公路、农村公路用地和农村公路附属设施的义务", "任何单位和个人都有保护农村公路、农村公路用地和农村公路附属设施的义务", "", "制止、检举和控告破坏、损坏或者非法占用农村公路、农村公路用地、农村公路附属设施以及其他影响农村公路安全的违法行为", .right⟩
theorem rule_d68e3d3cfcfe_7 (e : Evidence) :
    review check_d68e3d3cfcfe_7 e = outcome check_d68e3d3cfcfe_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d68e3d3cfcfe_7.context = .yes ∧ e.party check_d68e3d3cfcfe_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d68e3d3cfcfe_7.action = .yes ∧ qualification check_d68e3d3cfcfe_7 e = .yes :=
  review_iff check_d68e3d3cfcfe_7 e
example : tests check_d68e3d3cfcfe_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第二十二条（节选）　司法鉴定人不得同时在两个以上司法鉴定机构从事司法鉴定业务。
适用语境与禁止行为
-/
def check_1e78d0a27883_22 : Rule :=
  ⟨"司法鉴定人", "司法鉴定人", "", "同时在两个以上司法鉴定机构从事司法鉴定业务", .ban⟩
theorem rule_1e78d0a27883_22 (e : Evidence) :
    review check_1e78d0a27883_22 e = outcome check_1e78d0a27883_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e78d0a27883_22.context = .yes ∧ e.party check_1e78d0a27883_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e78d0a27883_22.action = .yes ∧ qualification check_1e78d0a27883_22 e = .yes :=
  review_iff check_1e78d0a27883_22 e
example : tests check_1e78d0a27883_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第八条（节选）　在校期间免收学费、享受专业奖学金的师范毕业生，必须从事教育教学工作，实行任教服务期制度，期限为五年。
适用语境与履行义务
-/
def check_de55a09ceed6_8 : Rule :=
  ⟨"在校期间免收学费、享受专业奖学金的师范毕业生", "在校期间免收学费、享受专业奖学金的师范毕业生", "", "从事教育教学工作，实行任教服务期制度，期限为五年", .duty⟩
theorem rule_de55a09ceed6_8 (e : Evidence) :
    review check_de55a09ceed6_8 e = outcome check_de55a09ceed6_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_de55a09ceed6_8.context = .yes ∧ e.party check_de55a09ceed6_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de55a09ceed6_8.action = .yes ∧ qualification check_de55a09ceed6_8 e = .yes :=
  review_iff check_de55a09ceed6_8 e
example : tests check_de55a09ceed6_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三十四条（节选）　评标委员会推荐的中标候选人应当不超过3个，并标明排序。
适用语境与履行义务
-/
def check_9f542fa7761f_34 : Rule :=
  ⟨"评标委员会推荐的中标候选人", "评标委员会推荐的中标候选人", "", "不超过3个，并标明排序", .duty⟩
theorem rule_9f542fa7761f_34 (e : Evidence) :
    review check_9f542fa7761f_34 e = outcome check_9f542fa7761f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f542fa7761f_34.context = .yes ∧ e.party check_9f542fa7761f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f542fa7761f_34.action = .yes ∧ qualification check_9f542fa7761f_34 e = .yes :=
  review_iff check_9f542fa7761f_34 e
example : tests check_9f542fa7761f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
