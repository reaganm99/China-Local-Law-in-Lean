import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四条（节选）　正常工作时间工资由用人单位和员工按照公平合理、诚实信用的原则在劳动合同中依法约定，约定的正常工作时间工资不得低于市人民政府公布的最低工资标准。
适用语境与禁止行为
-/
def check_6ddc9235b69d_4 : Rule :=
  ⟨"正常工作时间工资由用人单位和员工按照公平合理、诚实信用的原则在劳动合同中依法约定", "约定的正常工作时间工资", "", "低于市人民政府公布的最低工资标准", .ban⟩
theorem rule_6ddc9235b69d_4 (e : Evidence) :
    review check_6ddc9235b69d_4 e = outcome check_6ddc9235b69d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ddc9235b69d_4.context = .yes ∧ e.party check_6ddc9235b69d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ddc9235b69d_4.action = .yes ∧ qualification check_6ddc9235b69d_4 e = .yes :=
  review_iff check_6ddc9235b69d_4 e
example : tests check_6ddc9235b69d_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十条（节选）　员工被判处管制或者被判处拘役、有期徒刑适用缓刑或者被假释、监外执行、取保候审，劳动关系未解除的，用人单位应当按照其提供的劳动支付工资。
适用语境与履行义务
-/
def check_6ddc9235b69d_30 : Rule :=
  ⟨"员工被判处管制或者被判处拘役、有期徒刑适用缓刑或者被假释、监外执行、取保候审，劳动关系未解除的", "用人单位", "", "按照其提供的劳动支付工资", .duty⟩
theorem rule_6ddc9235b69d_30 (e : Evidence) :
    review check_6ddc9235b69d_30 e = outcome check_6ddc9235b69d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ddc9235b69d_30.context = .yes ∧ e.party check_6ddc9235b69d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ddc9235b69d_30.action = .yes ∧ qualification check_6ddc9235b69d_30 e = .yes :=
  review_iff check_6ddc9235b69d_30 e
example : tests check_6ddc9235b69d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
