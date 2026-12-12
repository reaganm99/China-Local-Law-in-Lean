import Std

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区机动车和非道路移动机械排放污染防治条例»

/- 原文
第八条　县级以上人民政府应当依照国家鼓励政策，在本行政区域内推广使用节能环保型和新能源机动车、非道路移动机械。
国家机关和其他使用财政性资金的公共机构应当优先采购新能源机动车和非道路移动机械。
-/

/- 公共机构采购。国家机关和其他使用财政性资金的公共机构应优先采购新能源机动车及非道路移动机械。 -/
def purchasePriority (stateBody publicBody fiscalFunds motorVehicle mobileMachine : Bool) : Prop :=
  (stateBody = true ∨ (publicBody = true ∧ fiscalFunds = true)) ∧
    (motorVehicle = true ∨ mobileMachine = true)
theorem priorityAppliesIff (stateBody publicBody fiscalFunds motorVehicle mobileMachine : Bool) :
    purchasePriority stateBody publicBody fiscalFunds motorVehicle mobileMachine ↔
      (stateBody = true ∧ (motorVehicle = true ∨ mobileMachine = true)) ∨
      ((publicBody = true ∧ fiscalFunds = true) ∧ (motorVehicle = true ∨ mobileMachine = true)) := by
  constructor
  · rintro ⟨agency | funded, equipment⟩
    · exact Or.inl ⟨agency, equipment⟩
    · exact Or.inr ⟨funded, equipment⟩
  · rintro (⟨agency, equipment⟩ | ⟨funded, equipment⟩)
    · exact ⟨Or.inl agency, equipment⟩
    · exact ⟨Or.inr funded, equipment⟩
example : purchasePriority false true true false true := by unfold purchasePriority; decide
example : ¬ purchasePriority false true false true false := by unfold purchasePriority; decide

/- 原文
第十八条　县级以上人民政府可以根据大气环境质量状况，划定高排放非道路移动机械禁止使用区域；划定时应当公开征求公众意见，并在实施三十日之前向社会公告。
-/

/- 划定禁用区的程序。县级以上人民政府划定高排放非道路移动机械禁用区时公开征求意见，且至少提前三十日向社会公告。 -/
def designationProcedure (publicConsultation : Bool) (noticeDay effectiveDay : Nat) : Prop :=
  publicConsultation = true ∧ noticeDay + 30 ≤ effectiveDay
theorem lateNoticeInsufficient (consulted : Bool) (noticeDay effectiveDay : Nat)
    (late : effectiveDay < noticeDay + 30) :
    ¬ designationProcedure consulted noticeDay effectiveDay :=
  fun compliance => Nat.not_le_of_lt late compliance.2
example : designationProcedure true 10 40 := by unfold designationProcedure; decide
example : ¬ designationProcedure true 10 39 := by unfold designationProcedure; decide
example : ¬ designationProcedure false 10 50 := by unfold designationProcedure; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区机动车和非道路移动机械排放污染防治条例»
