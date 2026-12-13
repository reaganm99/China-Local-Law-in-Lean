import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四十四条（节选）　违反本条例第十二条第二款规定，新建、改建、扩建的建设项目，未按照建设项目停车位配建标准配建、增建停车场的，由综合行政执法部门依法查处。
同版引款前件
-/
def check_59751a7ced43_44 : Rule :=
  ⟨⟨"59751a7ced43", 12, 2, 0⟩, "新建、改建、扩建的建设项目，未按照建设项目停车位配建标准配建、增建停车场的，由综合行政执法部门依法查处"⟩
theorem rule_59751a7ced43_44 (e : Evidence) :
    review check_59751a7ced43_44 e = .triggerMatched ↔
      e.basis = check_59751a7ced43_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_59751a7ced43_44.remainder = .yes :=
  trigger_iff check_59751a7ced43_44 e
example : tests check_59751a7ced43_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
