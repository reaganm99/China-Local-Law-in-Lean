import Std

/- 《浙江省水上交通安全管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-11-25，施行日 2021-11-25
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省水上交通安全管理条例»

/- 原文
第十六条　船舶的所有人或者经营人委托船舶管理业务经营者提供船舶管理服务的，应当在双方订立的合同中明确接受委托的船舶管理业务经营者承担安全管理责任；但是，不免除法律、行政法规规定应当由船舶的所有人或者经营人承担的责任。
-/

/- 船舶管理委托合同及法定责任。合同明确受托经营者承担安全管理责任，同时保留依法应由船舶所有人或经营人承担的责任。 -/
def delegationDutiesSatisfied (delegated contractAssignsSafety statutoryDuty retained : Bool) : Prop :=
  delegated = true → contractAssignsSafety = true ∧ (statutoryDuty = true → retained = true)

theorem delegation_preserves_statutory_duty (assigned retained : Bool)
    (complies : delegationDutiesSatisfied true assigned true retained) :
    retained = true :=
  (complies rfl).2 rfl

example : delegationDutiesSatisfied true true true true := by unfold delegationDutiesSatisfied; decide
example : ¬ delegationDutiesSatisfied true true true false := by unfold delegationDutiesSatisfied; decide

/- 原文
第三十条　内河农（林）自用船舶不得用于客货运输、游乐经营等营业性活动，其乘载人员数量不得超过设区的市或者县（市、区）人民政府规定限额。
-/

/- 内河农林自用船舶用途及载员数量。以当地政府规定的载员限额为参数，检验禁止营业性使用和人数上限。 -/
def selfUseVesselComplies (commercial : Bool) (passengers localLimit : Nat) : Prop :=
  commercial = false ∧ passengers ≤ localLimit

theorem at_capacity_requires_noncommercial_use (commercial : Bool) (limit : Nat) :
    selfUseVesselComplies commercial limit limit ↔ commercial = false :=
  ⟨And.left, fun noncommercial => ⟨noncommercial, Nat.le_refl limit⟩⟩

example : selfUseVesselComplies false 4 4 := by unfold selfUseVesselComplies; decide
example : ¬ selfUseVesselComplies true 3 4 := by unfold selfUseVesselComplies; decide
example : ¬ selfUseVesselComplies false 5 4 := by unfold selfUseVesselComplies; decide

end LocalLaw.«浙江省».«本级».«浙江省水上交通安全管理条例»
