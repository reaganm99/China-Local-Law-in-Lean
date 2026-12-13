import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182106ea352275c
原文节选
第十二条（节选）　乡、民族乡、镇人民代表大会每届第一次会议在本届人民代表大会代表选举完成后的两个月内举行。
乡镇首会两个月期限
-/
def onTime_d4a1151fe19d_12 (firstMeeting : Bool) (firstDay twoMonthEnd held : Nat) : Prop :=
  firstMeeting = true ∧ firstDay ≤ held ∧ held ≤ twoMonthEnd
theorem rule_d4a1151fe19d_12 (a b : Nat) (h : a ≤ b) : onTime_d4a1151fe19d_12 true a b b :=
  ⟨rfl, h, Nat.le_refl b⟩
example : onTime_d4a1151fe19d_12 true 10 70 10 := ⟨rfl, Nat.le_refl _, by decide⟩
example : ¬ onTime_d4a1151fe19d_12 true 10 70 71 := by simp [onTime_d4a1151fe19d_12]
example : ¬ onTime_d4a1151fe19d_12 true 10 70 9 := by simp [onTime_d4a1151fe19d_12]

end LocalLaw.Supplement
