import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《南阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198
原文节选
第四十一条（节选）　违反本条例第十八条规定，擅自在道路两侧和其他公共区域设置停车泊位或者使用地锁、石墩、栅栏、限行桩等障碍物占用公共停车泊位的，责令限期清除，并处每泊位五百元罚款。
同版引条前件
-/
def check_3e99cd823179_41 : Rule :=
  ⟨⟨"3e99cd823179", 18, 0, 0⟩, "擅自在道路两侧和其他公共区域设置停车泊位或者使用地锁、石墩、栅栏、限行桩等障碍物占用公共停车泊位的，责令限期清除，并处每泊位五百元罚款"⟩
theorem rule_3e99cd823179_41 (e : Evidence) :
    review check_3e99cd823179_41 e = .triggerMatched ↔
      e.basis = check_3e99cd823179_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3e99cd823179_41.remainder = .yes :=
  trigger_iff check_3e99cd823179_41 e
example : tests check_3e99cd823179_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
