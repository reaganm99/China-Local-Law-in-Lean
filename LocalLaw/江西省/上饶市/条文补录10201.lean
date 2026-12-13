import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第八十条（节选）　违反本条例第三十八条规定，挪用、侵占物业共有部分经营收益的，由住房和城乡建设主管部门追回挪用、侵占的共有部分经营收益，归还业主，没收违法所得。
同版引条前件
-/
def check_59faf37ad97a_80 : Rule :=
  ⟨⟨"59faf37ad97a", 38, 0, 0⟩, "挪用、侵占物业共有部分经营收益的，由住房和城乡建设主管部门追回挪用、侵占的共有部分经营收益，归还业主，没收违法所得"⟩
theorem rule_59faf37ad97a_80 (e : Evidence) :
    review check_59faf37ad97a_80 e = .triggerMatched ↔
      e.basis = check_59faf37ad97a_80.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_59faf37ad97a_80.remainder = .yes :=
  trigger_iff check_59faf37ad97a_80 e
example : tests check_59faf37ad97a_80 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
