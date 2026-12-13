import Std

/- 《青岛市劳动保障监察条例》
青岛市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-01-21
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市劳动保障监察条例»

/- 原文
第十四条　人力资源和社会保障行政部门对劳务派遣单位和接受以劳务派遣形式用工的单位（以下称用工单位）遵守劳务派遣规定的情况实施监察，依法纠正和查处下列行为：
（一）劳务派遣单位未与用工单位订立劳务派遣协议的；
（二）劳务派遣单位和用工单位向被派遣劳动者收取费用的；
（三）其他违反法律、法规、规章关于劳务派遣规定的行为。
-/

/- 劳务派遣列举违法行为。未签派遣协议、向派遣劳动者收费或存在其他派遣违法时，触发纠正查处。 -/
def DispatchViolation (agreement agencyFee recipientFee otherViolation : Bool) : Prop :=
  agreement = false ∨ agencyFee = true ∨ recipientFee = true ∨ otherViolation = true

theorem receiving_unit_fee (agreement agencyFee otherViolation : Bool) :
    DispatchViolation agreement agencyFee true otherViolation :=
  Or.inr (Or.inr (Or.inl rfl))

example : DispatchViolation false false false false := Or.inl rfl
example : ¬ DispatchViolation true false false false := by unfold DispatchViolation; decide

/- 原文
第三十条　对事实清楚、证据确凿、可以当场处理的劳动保障违法行为，劳动保障监察人员有权当场予以制止和纠正。
-/

/- 现场制止和纠正。违法且事实清楚、证据确凿并可当场处理时，监察员有权当场制止和纠正。 -/
def MayCorrectOnsite (violation clearFacts solidEvidence onsite : Bool) : Prop :=
  violation = true ∧ clearFacts = true ∧ solidEvidence = true ∧ onsite = true

theorem onsite_handling_needed (violation clearFacts solidEvidence : Bool) :
    ¬ MayCorrectOnsite violation clearFacts solidEvidence false :=
  fun h => Bool.noConfusion h.2.2.2

example : MayCorrectOnsite true true true true := ⟨rfl, rfl, rfl, rfl⟩
example : ¬ MayCorrectOnsite true true false true := by unfold MayCorrectOnsite; decide

/- 原文
第四十一条　劳动者与用人单位就克扣或者无故拖欠工资报酬的具体数额、实际支付工资低于本市最低工资标准的差额或者经济补偿金的具体标准存在争议的，用人单位负有提供工资支付凭证等证据的义务。用人单位拒绝提供或者逾期不能提供证据的，人力资源和社会保障行政部门可以根据投诉材料及调查情况认定事实，并责令用人单位限期支付。
-/

/- 工资和补偿争议举证。三类数额或标准争议触发用人单位举证义务。拒绝或逾期不能提供的，行政部门可以依投诉材料和调查认定事实并责令限期支付。 -/
def EmployerEvidenceDue (withheld minimumGap compensation : Bool) : Prop :=
  withheld = true ∨ minimumGap = true ∨ compensation = true

def MayDetermineAndOrder (withheld minimumGap compensation refused overdue : Bool) : Prop :=
  EmployerEvidenceDue withheld minimumGap compensation ∧ (refused = true ∨ overdue = true)

theorem overdue_minimum_wage_evidence (withheld compensation : Bool) :
    MayDetermineAndOrder withheld true compensation false true :=
  ⟨Or.inr (Or.inl rfl), Or.inr rfl⟩

example : MayDetermineAndOrder false false true true false := ⟨Or.inr (Or.inr rfl), Or.inl rfl⟩
example : ¬ MayDetermineAndOrder true false false false false := by
  unfold MayDetermineAndOrder EmployerEvidenceDue; decide

end LocalLaw.«山东省».«青岛市».«青岛市劳动保障监察条例»
