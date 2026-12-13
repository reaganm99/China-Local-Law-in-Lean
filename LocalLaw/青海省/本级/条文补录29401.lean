import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十条（节选）　乡、民族乡、镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内举行。
乡镇首会两个月期限
-/
def onTime_9b97a36c3f65_10 (firstMeeting : Bool) (firstDay twoMonthEnd held : Nat) : Prop :=
  firstMeeting = true ∧ firstDay ≤ held ∧ held ≤ twoMonthEnd
theorem rule_9b97a36c3f65_10 (a b : Nat) (h : a ≤ b) : onTime_9b97a36c3f65_10 true a b b :=
  ⟨rfl, h, Nat.le_refl b⟩
example : onTime_9b97a36c3f65_10 true 10 70 10 := ⟨rfl, Nat.le_refl _, by decide⟩
example : ¬ onTime_9b97a36c3f65_10 true 10 70 71 := by simp [onTime_9b97a36c3f65_10]
example : ¬ onTime_9b97a36c3f65_10 true 10 70 9 := by simp [onTime_9b97a36c3f65_10]

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四条（节选）　每一选民或者代表在一次选举中只有一个投票权。
一次选举单一投票权
-/
def limit_3f133be2ef77_4 (qualifiedInThisElection : Bool) (votingRights : Nat) : Bool :=
  qualifiedInThisElection && decide (votingRights = 1)
theorem rule_3f133be2ef77_4 (covered : Bool) (n : Nat) :
    limit_3f133be2ef77_4 covered n = true ↔ covered = true ∧ n = 1 := by simp [limit_3f133be2ef77_4]
example : limit_3f133be2ef77_4 true 1 = true := rfl
example : limit_3f133be2ef77_4 true 2 = false := rfl
example : limit_3f133be2ef77_4 false 1 = false := rfl

end LocalLaw.Supplement
