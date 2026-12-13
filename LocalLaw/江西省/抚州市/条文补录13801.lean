import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立不文明行为投诉、举报受理处理工作机制。
适用语境与履行义务
-/
def check_fa826f46ec5b_24 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "建立不文明行为投诉、举报受理处理工作机制", .duty⟩
theorem rule_fa826f46ec5b_24 (e : Evidence) :
    review check_fa826f46ec5b_24 e = outcome check_fa826f46ec5b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa826f46ec5b_24.context = .yes ∧ e.party check_fa826f46ec5b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa826f46ec5b_24.action = .yes ∧ qualification check_fa826f46ec5b_24 e = .yes :=
  review_iff check_fa826f46ec5b_24 e
example : tests check_fa826f46ec5b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十一条（节选）　（四）不得乱停乱放车辆。
适用语境与禁止行为
-/
def check_8a5e562fd23f_11 : Rule :=
  ⟨"（四）", "（四）", "", "乱停乱放车辆", .ban⟩
theorem rule_8a5e562fd23f_11 (e : Evidence) :
    review check_8a5e562fd23f_11 e = outcome check_8a5e562fd23f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a5e562fd23f_11.context = .yes ∧ e.party check_8a5e562fd23f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a5e562fd23f_11.action = .yes ∧ qualification check_8a5e562fd23f_11 e = .yes :=
  review_iff check_8a5e562fd23f_11 e
example : tests check_8a5e562fd23f_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
