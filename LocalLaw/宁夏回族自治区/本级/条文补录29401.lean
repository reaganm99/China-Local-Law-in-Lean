import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第四条（节选）　在一次选举中，每一选民或者代表只有一个投票权，
一次选举单一投票权
-/
def limit_da67b11b6fa3_4 (qualifiedInThisElection : Bool) (votingRights : Nat) : Bool :=
  qualifiedInThisElection && decide (votingRights = 1)
theorem rule_da67b11b6fa3_4 (covered : Bool) (n : Nat) :
    limit_da67b11b6fa3_4 covered n = true ↔ covered = true ∧ n = 1 := by simp [limit_da67b11b6fa3_4]
example : limit_da67b11b6fa3_4 true 1 = true := rfl
example : limit_da67b11b6fa3_4 true 2 = false := rfl
example : limit_da67b11b6fa3_4 false 1 = false := rfl

end LocalLaw.Supplement
