import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第七条（节选）　公民、法人和其他组织均有保护古树名木的权利和义务，
明文权利的行使记录
-/
def check_0b4e1c458090_7 : Rule :=
  ⟨"本条适用范围与共同条件", "公民、法人和其他组织", "", "保护古树名木", .right⟩
theorem rule_0b4e1c458090_7 (e : Evidence) :
    review check_0b4e1c458090_7 e = outcome check_0b4e1c458090_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b4e1c458090_7.context = .yes ∧ e.party check_0b4e1c458090_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b4e1c458090_7.action = .yes ∧ qualification check_0b4e1c458090_7 e = .yes :=
  review_iff check_0b4e1c458090_7 e
example : tests check_0b4e1c458090_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第六条（节选）　一切机关、组织和个人都有依法保护文物的义务，
明文义务的履行记录
-/
def check_b305528cc6c1_6 : Rule :=
  ⟨"本条适用范围与共同条件", "一切机关、组织和个人", "", "依法保护文物", .duty⟩
theorem rule_b305528cc6c1_6 (e : Evidence) :
    review check_b305528cc6c1_6 e = outcome check_b305528cc6c1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_b305528cc6c1_6.context = .yes ∧ e.party check_b305528cc6c1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b305528cc6c1_6.action = .yes ∧ qualification check_b305528cc6c1_6 e = .yes :=
  review_iff check_b305528cc6c1_6 e
example : tests check_b305528cc6c1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十四条（节选）　老年人有依法继承父母、配偶、子女或者其他亲属遗产的权利，
明文权利的行使记录
-/
def check_8a3ff8ccc4bd_14 : Rule :=
  ⟨"老年人", "本分句依上下文确定的适用主体", "", "依法继承父母、配偶、子女或者其他亲属遗产", .right⟩
theorem rule_8a3ff8ccc4bd_14 (e : Evidence) :
    review check_8a3ff8ccc4bd_14 e = outcome check_8a3ff8ccc4bd_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a3ff8ccc4bd_14.context = .yes ∧ e.party check_8a3ff8ccc4bd_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a3ff8ccc4bd_14.action = .yes ∧ qualification check_8a3ff8ccc4bd_14 e = .yes :=
  review_iff check_8a3ff8ccc4bd_14 e
example : tests check_8a3ff8ccc4bd_14 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
