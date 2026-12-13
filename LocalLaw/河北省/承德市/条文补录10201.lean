import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十九条（节选）　违反本条例第十七条的规定，工业遗产保护责任人无正当理由拒不履行日常维护管理义务的，由文物主管部门责令其限期改正。
同版引条前件
-/
def check_0e2179c0ff4c_29 : Rule :=
  ⟨⟨"0e2179c0ff4c", 17, 0, 0⟩, "工业遗产保护责任人无正当理由拒不履行日常维护管理义务的，由文物主管部门责令其限期改正"⟩
theorem rule_0e2179c0ff4c_29 (e : Evidence) :
    review check_0e2179c0ff4c_29 e = .triggerMatched ↔
      e.basis = check_0e2179c0ff4c_29.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0e2179c0ff4c_29.remainder = .yes :=
  trigger_iff check_0e2179c0ff4c_29 e
example : tests check_0e2179c0ff4c_29 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
