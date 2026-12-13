import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第三十三条（节选）　物业服务人应当按照物业服务合同提供物业服务，
首项明确行为的履行义务
-/
def check_e2d60c21cc54_33 : Rule :=
  ⟨"物业服务人", "本分句依上下文确定的适用主体", "", "按照物业服务合同提供物业服务", .duty⟩
theorem rule_e2d60c21cc54_33 (e : Evidence) :
    review check_e2d60c21cc54_33 e = outcome check_e2d60c21cc54_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d60c21cc54_33.context = .yes ∧ e.party check_e2d60c21cc54_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d60c21cc54_33.action = .yes ∧ qualification check_e2d60c21cc54_33 e = .yes :=
  review_iff check_e2d60c21cc54_33 e
example : tests check_e2d60c21cc54_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第十八条（节选）　养犬人饲养犬只应当遵守有关法律、法规，
首项明确行为的履行义务
-/
def check_6274aa828133_18 : Rule :=
  ⟨"养犬人饲养犬只", "本分句依上下文确定的适用主体", "", "遵守有关法律、法规", .duty⟩
theorem rule_6274aa828133_18 (e : Evidence) :
    review check_6274aa828133_18 e = outcome check_6274aa828133_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6274aa828133_18.context = .yes ∧ e.party check_6274aa828133_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6274aa828133_18.action = .yes ∧ qualification check_6274aa828133_18 e = .yes :=
  review_iff check_6274aa828133_18 e
example : tests check_6274aa828133_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
