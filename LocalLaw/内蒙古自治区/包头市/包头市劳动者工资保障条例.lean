import Std

/- 《包头市劳动者工资保障条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f46947347f
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市劳动者工资保障条例»

/- 原文
第九条　用人单位支付劳动者的工资不得低于当地最低工资标准。
-/

/- 当地最低工资标准。实付工资不得低于当地最低工资标准。 -/
def wageAtLeastLocalMinimum (paid minimum : Nat) : Bool :=
  decide (minimum ≤ paid)

theorem wageAtLocalMinimum (minimum : Nat) :
    wageAtLeastLocalMinimum minimum minimum = true := by
  simp [wageAtLeastLocalMinimum]

example : wageAtLeastLocalMinimum 2300 2200 = true := by decide
example : wageAtLeastLocalMinimum 2199 2200 = false := by decide

/- 原文
第十五条　除下列情形外，用人单位不得以任何理由扣减劳动者工资：
（一）代扣、代缴的劳动者本人工资的个人所得税；
（二）应当由劳动者个人担负的各项社会保险费；
（三）人民法院要求协助执行判决、裁定由劳动者负担的抚养费、赡养费、扶养费和其他债务；
（四）依法签订的集体合同、劳动合同明确约定的；
（五）法律、法规规定应当由用人单位从劳动者工资中代扣或者代缴的其他费用。
-/

/- 工资扣减禁止的列举例外。分别记录代扣代缴个税、个人负担社保费、法院要求协助执行、依法订立合同的明确约定及法定其他扣缴费用。 -/
structure WageDeductionGrounds where
  individualIncomeTaxWithholding : Bool
  workerSocialInsuranceShare : Bool
  courtRequestedExecutionAssistance : Bool
  expressLawfulContractClause : Bool
  otherStatutoryWithholding : Bool

def hasListedDeductionGround (grounds : WageDeductionGrounds) : Bool :=
  grounds.individualIncomeTaxWithholding || grounds.workerSocialInsuranceShare ||
  grounds.courtRequestedExecutionAssistance || grounds.expressLawfulContractClause ||
  grounds.otherStatutoryWithholding

theorem deductionWithoutListedGround :
    hasListedDeductionGround ⟨false, false, false, false, false⟩ = false := rfl

example : hasListedDeductionGround ⟨false, false, true, false, false⟩ = true := by decide
example : hasListedDeductionGround ⟨false, false, false, false, false⟩ = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市劳动者工资保障条例»


/- 《包头市劳动者工资保障条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f46947347f
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市劳动者工资保障条例».Extra45

/- 原文
第四十五条　本条例所称社会活动包括：依法参加选举；出席乡（镇）以上党委、人大、政府、政协、人民团体和各党派召开的会议；出庭作证；《中华人民共和国工会法》规定的有关活动。
-/

/- 全文。社会活动包括依法参选、乡镇以上所列组织会议、出庭作证及工会法有关活动。 -/
def coveredSocialActivity45 (lawfulElection townshipOrHigherListedMeeting courtWitness tradeUnionLawActivity : Bool) : Bool := lawfulElection || townshipOrHigherListedMeeting || courtWitness || tradeUnionLawActivity
theorem coveredSocialActivity45Positive : coveredSocialActivity45 false false true false = true := rfl
example : coveredSocialActivity45 false false true false = true := rfl
example : coveredSocialActivity45 false false false false = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市劳动者工资保障条例».Extra45
