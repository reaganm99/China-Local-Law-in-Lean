import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第五十六条（节选）　违反本条例第十六条第二款规定，新建、改建、扩建建筑物，未按照建筑物机动车停车位配建规范配建、增建停车场的，由自然资源和规划部门依法处罚、责令补建。
同版引款前件
-/
def check_ce0b4a0c23b1_56 : Rule :=
  ⟨⟨"ce0b4a0c23b1", 16, 2, 0⟩, "新建、改建、扩建建筑物，未按照建筑物机动车停车位配建规范配建、增建停车场的，由自然资源和规划部门依法处罚、责令补建"⟩
theorem rule_ce0b4a0c23b1_56 (e : Evidence) :
    review check_ce0b4a0c23b1_56 e = .triggerMatched ↔
      e.basis = check_ce0b4a0c23b1_56.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ce0b4a0c23b1_56.remainder = .yes :=
  trigger_iff check_ce0b4a0c23b1_56 e
example : tests check_ce0b4a0c23b1_56 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
