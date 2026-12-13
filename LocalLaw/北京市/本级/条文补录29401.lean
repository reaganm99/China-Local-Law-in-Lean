import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十六条（节选）　依法办理结婚登记的夫妻，除享受国家规定的婚假外，增加假期七日。
本地婚假增加日数
-/
def localDays_5640cfd8d364_16 (lawfulMarriage : Bool) (baseDays : Nat) : Option Nat :=
  if lawfulMarriage then some (baseDays + 7) else none
theorem rule_5640cfd8d364_16 (ok : Bool) (n : Nat) :
    localDays_5640cfd8d364_16 ok n = some (n+7) ↔ ok = true := by simp [localDays_5640cfd8d364_16]
example : localDays_5640cfd8d364_16 true 4 = some 11 := rfl
example : localDays_5640cfd8d364_16 false 4 = none := rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五条（节选）　每一选民在一次选举中只有一个投票权。
一次选举单一投票权
-/
def limit_ca5e1d356da0_5 (qualifiedInThisElection : Bool) (votingRights : Nat) : Bool :=
  qualifiedInThisElection && decide (votingRights = 1)
theorem rule_ca5e1d356da0_5 (covered : Bool) (n : Nat) :
    limit_ca5e1d356da0_5 covered n = true ↔ covered = true ∧ n = 1 := by simp [limit_ca5e1d356da0_5]
example : limit_ca5e1d356da0_5 true 1 = true := rfl
example : limit_ca5e1d356da0_5 true 2 = false := rfl
example : limit_ca5e1d356da0_5 false 1 = false := rfl

end LocalLaw.Supplement
