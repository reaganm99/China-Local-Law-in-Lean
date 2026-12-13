import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第十六条（节选）　市生态环境部门及其派出机构、委托的生态环境执法机构和其他负有农业面源污染防治监督管理职责的单位，有权对从事可能造成农业面源污染活动的农业生产经营者进行现场检查，要求被检查者提供有关资料、就有关问题作出说明。
适用语境与行使权利
-/
def check_ac4e1145cbad_16 : Rule :=
  ⟨"市生态环境部门及其派出机构、委托的生态环境执法机构和其他负有农业面源污染防治监督管理职责的单位", "市生态环境部门及其派出机构、委托的生态环境执法机构和其他负有农业面源污染防治监督管理职责的单位", "", "对从事可能造成农业面源污染活动的农业生产经营者进行现场检查，要求被检查者提供有关资料、就有关问题作出说明", .right⟩
theorem rule_ac4e1145cbad_16 (e : Evidence) :
    review check_ac4e1145cbad_16 e = outcome check_ac4e1145cbad_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac4e1145cbad_16.context = .yes ∧ e.party check_ac4e1145cbad_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac4e1145cbad_16.action = .yes ∧ qualification check_ac4e1145cbad_16 e = .yes :=
  review_iff check_ac4e1145cbad_16 e
example : tests check_ac4e1145cbad_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三十五条（节选）　设施管理、维护单位应当加强日常检查，保证设施完好可用、整洁有序和安全可靠，并设置显著的文明提示。
适用语境与履行义务
-/
def check_9d27e3a0d5f8_35 : Rule :=
  ⟨"设施管理、维护单位", "设施管理、维护单位", "", "加强日常检查，保证设施完好可用、整洁有序和安全可靠，并设置显著的文明提示", .duty⟩
theorem rule_9d27e3a0d5f8_35 (e : Evidence) :
    review check_9d27e3a0d5f8_35 e = outcome check_9d27e3a0d5f8_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d27e3a0d5f8_35.context = .yes ∧ e.party check_9d27e3a0d5f8_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d27e3a0d5f8_35.action = .yes ∧ qualification check_9d27e3a0d5f8_35 e = .yes :=
  review_iff check_9d27e3a0d5f8_35 e
example : tests check_9d27e3a0d5f8_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第三十七条（节选）　（四）民政主管部门应当提升基层群众性自治组织自治能力，引导节俭操办婚丧事宜，推行绿色殡葬、绿色祭祀。
适用语境与履行义务
-/
def check_9d27e3a0d5f8_37 : Rule :=
  ⟨"（四）民政主管部门", "（四）民政主管部门", "", "提升基层群众性自治组织自治能力，引导节俭操办婚丧事宜，推行绿色殡葬、绿色祭祀", .duty⟩
theorem rule_9d27e3a0d5f8_37 (e : Evidence) :
    review check_9d27e3a0d5f8_37 e = outcome check_9d27e3a0d5f8_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_9d27e3a0d5f8_37.context = .yes ∧ e.party check_9d27e3a0d5f8_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9d27e3a0d5f8_37.action = .yes ∧ qualification check_9d27e3a0d5f8_37 e = .yes :=
  review_iff check_9d27e3a0d5f8_37 e
example : tests check_9d27e3a0d5f8_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
