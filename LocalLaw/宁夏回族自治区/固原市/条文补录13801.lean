import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第十七条（节选）　市、县（区）人民政府应当建立文明行为促进工作信息共享和执法合作机制。
适用语境与履行义务
-/
def check_17f1a77338db_17 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建立文明行为促进工作信息共享和执法合作机制", .duty⟩
theorem rule_17f1a77338db_17 (e : Evidence) :
    review check_17f1a77338db_17 e = outcome check_17f1a77338db_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_17f1a77338db_17.context = .yes ∧ e.party check_17f1a77338db_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17f1a77338db_17.action = .yes ∧ qualification check_17f1a77338db_17 e = .yes :=
  review_iff check_17f1a77338db_17 e
example : tests check_17f1a77338db_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文节选
第十一条（节选）　单位和个人应当遵守公约。
适用语境与履行义务
-/
def check_a9c585dd134f_11 : Rule :=
  ⟨"单位和个人", "单位和个人", "", "遵守公约", .duty⟩
theorem rule_a9c585dd134f_11 (e : Evidence) :
    review check_a9c585dd134f_11 e = outcome check_a9c585dd134f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9c585dd134f_11.context = .yes ∧ e.party check_a9c585dd134f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9c585dd134f_11.action = .yes ∧ qualification check_a9c585dd134f_11 e = .yes :=
  review_iff check_a9c585dd134f_11 e
example : tests check_a9c585dd134f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
