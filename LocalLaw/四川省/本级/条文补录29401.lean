import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五条（节选）　每一选民或者代表在一次选举中只有一个投票权。
一次选举单一投票权
-/
def limit_9dd5f7b353fc_5 (qualifiedInThisElection : Bool) (votingRights : Nat) : Bool :=
  qualifiedInThisElection && decide (votingRights = 1)
theorem rule_9dd5f7b353fc_5 (covered : Bool) (n : Nat) :
    limit_9dd5f7b353fc_5 covered n = true ↔ covered = true ∧ n = 1 := by simp [limit_9dd5f7b353fc_5]
example : limit_9dd5f7b353fc_5 true 1 = true := rfl
example : limit_9dd5f7b353fc_5 true 2 = false := rfl
example : limit_9dd5f7b353fc_5 false 1 = false := rfl

end LocalLaw.Supplement
