import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第二条（节选）　适龄公民应当积极应征，自觉履行兵役义务。
明示主体的整句履行义务
-/
def check_75da99fbd1ba_2 : Rule :=
  ⟨"适龄公民", "适龄公民", "", "积极应征，自觉履行兵役义务", .duty⟩
theorem rule_75da99fbd1ba_2 (e : Evidence) :
    review check_75da99fbd1ba_2 e = outcome check_75da99fbd1ba_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_75da99fbd1ba_2.context = .yes ∧ e.party check_75da99fbd1ba_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75da99fbd1ba_2.action = .yes ∧ qualification check_75da99fbd1ba_2 e = .yes :=
  review_iff check_75da99fbd1ba_2 e
example : tests check_75da99fbd1ba_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128896e94404f
原文节选
第五条（节选）　县（市、区）人民政府应当于当年兵役登记开始15日前发出兵役登记布告。
明示主体的整句履行义务
-/
def check_75da99fbd1ba_5 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "于当年兵役登记开始15日前发出兵役登记布告", .duty⟩
theorem rule_75da99fbd1ba_5 (e : Evidence) :
    review check_75da99fbd1ba_5 e = outcome check_75da99fbd1ba_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_75da99fbd1ba_5.context = .yes ∧ e.party check_75da99fbd1ba_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_75da99fbd1ba_5.action = .yes ∧ qualification check_75da99fbd1ba_5 e = .yes :=
  review_iff check_75da99fbd1ba_5 e
example : tests check_75da99fbd1ba_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
