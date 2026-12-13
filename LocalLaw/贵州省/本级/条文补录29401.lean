import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五条（节选）　每一选民或者代表在一次选举中只有一个投票权。
一次选举单一投票权
-/
def limit_e5d95655f0a8_5 (qualifiedInThisElection : Bool) (votingRights : Nat) : Bool :=
  qualifiedInThisElection && decide (votingRights = 1)
theorem rule_e5d95655f0a8_5 (covered : Bool) (n : Nat) :
    limit_e5d95655f0a8_5 covered n = true ↔ covered = true ∧ n = 1 := by simp [limit_e5d95655f0a8_5]
example : limit_e5d95655f0a8_5 true 1 = true := rfl
example : limit_e5d95655f0a8_5 true 2 = false := rfl
example : limit_e5d95655f0a8_5 false 1 = false := rfl

end LocalLaw.Supplement
