import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第十五条（节选）　补选县级和乡级人民代表大会代表，一个选区在补选代表后，代表不应超过三名。
补选后选区名额上限
-/
def limit_9fd599223f74_15 (coveredByElection : Bool) (totalRepresentativesAfter : Nat) : Bool :=
  coveredByElection && decide (totalRepresentativesAfter ≤ 3)
theorem rule_9fd599223f74_15 (covered : Bool) (n : Nat) :
    limit_9fd599223f74_15 covered n = true ↔ covered = true ∧ n ≤ 3 := by simp [limit_9fd599223f74_15]
example : limit_9fd599223f74_15 true 3 = true := rfl
example : limit_9fd599223f74_15 true 4 = false := rfl
example : limit_9fd599223f74_15 false 3 = false := rfl

end LocalLaw.Supplement
