import Std

/- 《大同市物业管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2017-10-09，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
-/

namespace LocalLaw.«山西省».«大同市».«大同市物业管理条例»

/- 原文
第十九条　业主委员会应当自选举产生三十日内，持下列资料向所在地县、区物业管理主管部门和街道办事处、乡镇人民政府备案：
（一）业主大会成立的情况；
（二）业主大会议事规则；
（三）管理规约；
（四）业主委员会成员的基本情况。
-/

/- 业主委员会备案期限、接收机关及材料。自选举产生起三十日内完成备案，向县区物业主管部门及街道办事处或乡镇政府提交列明的四项材料 -/
def filingComplete (elapsedDays : Nat) (countyOffice localOffice formation rules covenant members : Bool) : Prop :=
  elapsedDays ≤ 30 ∧ countyOffice = true ∧ localOffice = true ∧
    formation = true ∧ rules = true ∧ covenant = true ∧ members = true

theorem lateFilingFails (elapsedDays : Nat) (countyOffice localOffice formation rules covenant members : Bool)
    (late : 30 < elapsedDays) :
    ¬ filingComplete elapsedDays countyOffice localOffice formation rules covenant members :=
  fun filing => Nat.not_le_of_lt late filing.1

example : filingComplete 30 true true true true true true := by unfold filingComplete; decide
example : ¬ filingComplete 29 true false true true true true := by unfold filingComplete; decide

/- 原文
第二十条　业主委员会召开会议应当有超过半数成员出席，作出的决定应当经全体成员过半数以上同意。
-/

/- 业主委员会会议的出席和表决门槛。分别以全体成员人数计算出席及同意的过半数门槛 -/
def committeeDecision (members present assent : Nat) : Prop :=
  members < 2 * present ∧ members < 2 * assent

theorem halfVotesFail (members present assent : Nat) (half : members = 2 * assent) :
    ¬ committeeDecision members present assent := by
  intro decision
  exact (Nat.ne_of_lt decision.2) half

example : committeeDecision 6 5 4 := by unfold committeeDecision; decide
example : ¬ committeeDecision 6 5 3 := by unfold committeeDecision; decide

end LocalLaw.«山西省».«大同市».«大同市物业管理条例»
