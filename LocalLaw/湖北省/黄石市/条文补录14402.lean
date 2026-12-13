import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十二条（节选）　新建、改建、扩建公共建筑、商业街区、住宅小区、大（中）型建筑，建设单位应当按照建设项目停车位配建指标和相关设计方案配建、增建停车场。
适用语境与履行义务
-/
def check_526414e6e088_12 : Rule :=
  ⟨"新建、改建、扩建公共建筑、商业街区、住宅小区、大（中）型建筑", "建设单位", "", "按照建设项目停车位配建指标和相关设计方案配建、增建停车场", .duty⟩
theorem rule_526414e6e088_12 (e : Evidence) :
    review check_526414e6e088_12 e = outcome check_526414e6e088_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_526414e6e088_12.context = .yes ∧ e.party check_526414e6e088_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_526414e6e088_12.action = .yes ∧ qualification check_526414e6e088_12 e = .yes :=
  review_iff check_526414e6e088_12 e
example : tests check_526414e6e088_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第二十三条（节选）　停车场经营者应当科学、合理确定收费标准。
适用语境与履行义务
-/
def check_526414e6e088_23 : Rule :=
  ⟨"停车场经营者", "停车场经营者", "", "科学、合理确定收费标准", .duty⟩
theorem rule_526414e6e088_23 (e : Evidence) :
    review check_526414e6e088_23 e = outcome check_526414e6e088_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_526414e6e088_23.context = .yes ∧ e.party check_526414e6e088_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_526414e6e088_23.action = .yes ∧ qualification check_526414e6e088_23 e = .yes :=
  review_iff check_526414e6e088_23 e
example : tests check_526414e6e088_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
