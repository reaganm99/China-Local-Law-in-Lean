import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第二十一条（节选）　依法需要办理施工许可的，受理许可的部门应当就安全防护方案书面征求建设单位或者运营单位的意见；
同一主体整组行为的履行义务
-/
def check_1cd8e404c84f_21 : Rule :=
  ⟨"依法需要办理施工许可的", "受理许可的部门", "", "就安全防护方案书面征求建设单位或者运营单位的意见", .duty⟩
theorem rule_1cd8e404c84f_21 (e : Evidence) :
    review check_1cd8e404c84f_21 e = outcome check_1cd8e404c84f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1cd8e404c84f_21.context = .yes ∧ e.party check_1cd8e404c84f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1cd8e404c84f_21.action = .yes ∧ qualification check_1cd8e404c84f_21 e = .yes :=
  review_iff check_1cd8e404c84f_21 e
example : tests check_1cd8e404c84f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
