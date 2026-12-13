import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第二十六条（节选）　每一选民只能在一个选区进行选民登记。
单一选区登记限制
-/
def limit_7af522fa468a_26 (oneVoter : Bool) (registrationDistricts : Nat) : Bool :=
  oneVoter && decide (registrationDistricts ≤ 1)
theorem rule_7af522fa468a_26 (covered : Bool) (n : Nat) :
    limit_7af522fa468a_26 covered n = true ↔ covered = true ∧ n ≤ 1 := by simp [limit_7af522fa468a_26]
example : limit_7af522fa468a_26 true 1 = true := rfl
example : limit_7af522fa468a_26 true 2 = false := rfl
example : limit_7af522fa468a_26 false 1 = false := rfl

end LocalLaw.Supplement
