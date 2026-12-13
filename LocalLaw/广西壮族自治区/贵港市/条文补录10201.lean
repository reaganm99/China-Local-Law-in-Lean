import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第三十一条（节选）　违反本条例第十四条第一款规定，在生态园内新建、改建、扩建、翻修坟墓的，由园林行政主管部门予以制止，拒不改正的，由当地人民政府和有关部门依法处理。
同版引款前件
-/
def check_75bb43cd6416_31 : Rule :=
  ⟨⟨"75bb43cd6416", 14, 1, 0⟩, "在生态园内新建、改建、扩建、翻修坟墓的，由园林行政主管部门予以制止，拒不改正的，由当地人民政府和有关部门依法处理"⟩
theorem rule_75bb43cd6416_31 (e : Evidence) :
    review check_75bb43cd6416_31 e = .triggerMatched ↔
      e.basis = check_75bb43cd6416_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_75bb43cd6416_31.remainder = .yes :=
  trigger_iff check_75bb43cd6416_31 e
example : tests check_75bb43cd6416_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
