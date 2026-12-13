import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第四十二条（节选）　违反本条例第二十五条规定，绿地养护管理单位因未履行养护责任或者养护不当造成绿地严重损害的，责令限期改正或者采取其他补救措施。
同版引条前件
-/
def check_64d87ce544c6_42 : Rule :=
  ⟨⟨"64d87ce544c6", 25, 0, 0⟩, "绿地养护管理单位因未履行养护责任或者养护不当造成绿地严重损害的，责令限期改正或者采取其他补救措施"⟩
theorem rule_64d87ce544c6_42 (e : Evidence) :
    review check_64d87ce544c6_42 e = .triggerMatched ↔
      e.basis = check_64d87ce544c6_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_64d87ce544c6_42.remainder = .yes :=
  trigger_iff check_64d87ce544c6_42 e
example : tests check_64d87ce544c6_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
