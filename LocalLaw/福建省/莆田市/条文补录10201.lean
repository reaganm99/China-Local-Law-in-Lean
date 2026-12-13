import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第二十八条（节选）　违反本条例第十六条第一款规定，未依法办理相关手续进行项目建设的，由自然资源主管部门或者其他有关部门依照有关法律、法规的规定处理。
同版引款前件
-/
def check_d4e72af1d765_28 : Rule :=
  ⟨⟨"d4e72af1d765", 16, 1, 0⟩, "未依法办理相关手续进行项目建设的，由自然资源主管部门或者其他有关部门依照有关法律、法规的规定处理"⟩
theorem rule_d4e72af1d765_28 (e : Evidence) :
    review check_d4e72af1d765_28 e = .triggerMatched ↔
      e.basis = check_d4e72af1d765_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d4e72af1d765_28.remainder = .yes :=
  trigger_iff check_d4e72af1d765_28 e
example : tests check_d4e72af1d765_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
