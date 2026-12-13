import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第十二条（节选）　市人民政府有关部门、长安镇和黄江镇人民政府应当会同深圳市人民政府有关部门、相关区人民政府开展茅洲河流域水生态环境状况调查与评估，根据评估结果组织实施水生态修复。
适用语境与履行义务
-/
def check_5f2ea196e95c_12 : Rule :=
  ⟨"市人民政府有关部门、长安镇和黄江镇人民政府", "市人民政府有关部门、长安镇和黄江镇人民政府", "", "会同深圳市人民政府有关部门、相关区人民政府开展茅洲河流域水生态环境状况调查与评估，根据评估结果组织实施水生态修复", .duty⟩
theorem rule_5f2ea196e95c_12 (e : Evidence) :
    review check_5f2ea196e95c_12 e = outcome check_5f2ea196e95c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f2ea196e95c_12.context = .yes ∧ e.party check_5f2ea196e95c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f2ea196e95c_12.action = .yes ∧ qualification check_5f2ea196e95c_12 e = .yes :=
  review_iff check_5f2ea196e95c_12 e
example : tests check_5f2ea196e95c_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
