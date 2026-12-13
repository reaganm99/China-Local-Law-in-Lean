import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第十三条（节选）　县（市、区）华侨历史遗存管理部门应当根据保护名录，采取文字和录音、摄像、测绘、建模等技术手段，全面系统记录华侨历史遗存的历史、权属、利用情况和有关技术资料等。
适用语境与履行义务
-/
def check_498a603c3610_13 : Rule :=
  ⟨"县（市、区）华侨历史遗存管理部门", "县（市、区）华侨历史遗存管理部门", "", "根据保护名录，采取文字和录音、摄像、测绘、建模等技术手段，全面系统记录华侨历史遗存的历史、权属、利用情况和有关技术资料等", .duty⟩
theorem rule_498a603c3610_13 (e : Evidence) :
    review check_498a603c3610_13 e = outcome check_498a603c3610_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_498a603c3610_13.context = .yes ∧ e.party check_498a603c3610_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_498a603c3610_13.action = .yes ∧ qualification check_498a603c3610_13 e = .yes :=
  review_iff check_498a603c3610_13 e
example : tests check_498a603c3610_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
