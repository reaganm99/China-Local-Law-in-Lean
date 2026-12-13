import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第六条（节选）　乡镇人民代表大会每届第一次会议，在本届人民代表大会代表选举完成后的两个月内举行。
乡镇首会两个月期限
-/
def onTime_c2c6ff74b783_6 (firstMeeting : Bool) (firstDay twoMonthEnd held : Nat) : Prop :=
  firstMeeting = true ∧ firstDay ≤ held ∧ held ≤ twoMonthEnd
theorem rule_c2c6ff74b783_6 (a b : Nat) (h : a ≤ b) : onTime_c2c6ff74b783_6 true a b b :=
  ⟨rfl, h, Nat.le_refl b⟩
example : onTime_c2c6ff74b783_6 true 10 70 10 := ⟨rfl, Nat.le_refl _, by decide⟩
example : ¬ onTime_c2c6ff74b783_6 true 10 70 71 := by simp [onTime_c2c6ff74b783_6]
example : ¬ onTime_c2c6ff74b783_6 true 10 70 9 := by simp [onTime_c2c6ff74b783_6]

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第四条（节选）　每一选民只能参加一个选区的选举，在一次选举中只有一个投票权。
一次选举单一投票权
-/
def limit_8238333422ae_4 (qualifiedInThisElection : Bool) (votingRights : Nat) : Bool :=
  qualifiedInThisElection && decide (votingRights = 1)
theorem rule_8238333422ae_4 (covered : Bool) (n : Nat) :
    limit_8238333422ae_4 covered n = true ↔ covered = true ∧ n = 1 := by simp [limit_8238333422ae_4]
example : limit_8238333422ae_4 true 1 = true := rfl
example : limit_8238333422ae_4 true 2 = false := rfl
example : limit_8238333422ae_4 false 1 = false := rfl

end LocalLaw.Supplement
