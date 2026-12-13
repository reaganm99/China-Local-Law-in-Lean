import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《长春市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8231d38b4
原文节选
第二十一条（节选）　市综合性运动会每四年至少举办一次，县（市）、区运动会每两年至少举办一次，街道、乡（镇）单项体育比赛每年至少举办一次。
三类体育活动举办频率
-/
def frequency_a12901c45cbf_21 (cityFourYears countyTwoYears localYear : Nat) : Bool :=
  decide (1 ≤ cityFourYears ∧ 1 ≤ countyTwoYears ∧ 1 ≤ localYear)
theorem rule_a12901c45cbf_21 (a b c : Nat) :
    frequency_a12901c45cbf_21 a b c = true ↔ 1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c := by simp [frequency_a12901c45cbf_21]
example : frequency_a12901c45cbf_21 1 1 1 = true := rfl
example : frequency_a12901c45cbf_21 3 0 1 = false := rfl
example : frequency_a12901c45cbf_21 1 2 0 = false := rfl

end LocalLaw.Supplement
