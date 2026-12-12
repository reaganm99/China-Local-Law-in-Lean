import Std

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2026-06-10，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例»

/- 原文
第八条　用人单位应当按照国家和自治区相关法律、法规的规定以及合同约定，按时足额支付农民工工资。
用人单位与农民工依法解除或者终止劳动关系的，应当在解除或者终止劳动关系时一次性付清农民工工资。
-/

/- 依法解除或终止农民工劳动关系时的工资结清。劳动关系依法解除或终止时，用人单位应当一次性付清农民工工资。 -/
inductive EmploymentEnd where
  | lawfulRescission | lawfulTermination
  | other

def finalWageRequirementMet (event : EmploymentEnd)
    (paidAtEnd paidInOnePayment paidInFull : Bool) : Bool :=
  match event with
  | .lawfulRescission | .lawfulTermination =>
    paidAtEnd && paidInOnePayment && paidInFull
  | .other => true

theorem lateSettlementFails :
    finalWageRequirementMet .lawfulTermination false true true = false := rfl

example : finalWageRequirementMet .lawfulRescission true true true = true := rfl
example : finalWageRequirementMet .lawfulRescission true false true = false := rfl
example : finalWageRequirementMet .lawfulTermination true true false = false := rfl

/- 原文
第十二条　自治州、县（市）人民政府应当建立健全农民工工资保障应急周转金制度。
用人单位一时难以支付拖欠的农民工工资或者欠薪逃匿的，自治州、县（市）人民政府及时动用应急周转金，先行垫付部分工资或者基本生活费，帮助解决被拖欠工资农民工的临时生活困难。
对已经垫付的应急周转金，自治州、县（市）人民政府应当依法向拖欠农民工工资的用人单位进行追偿。
-/

/- 农民工欠薪应急周转金的先行垫付和追偿。欠薪暂时难以支付或欠薪逃匿时，政府及时动用周转金先行垫付部分工资或基本生活费。对已垫付的周转金依法向欠薪用人单位追偿。 -/
def wageAdvanceRequired (wagesOverdue temporarilyUnable employerAbsconded : Bool) : Bool :=
  wagesOverdue && (temporarilyUnable || employerAbsconded)

def recoveryRequired (wagesOverdue advancePaid : Bool) : Bool :=
  wagesOverdue && advancePaid

theorem abscondingTriggersAdvance (temporarilyUnable : Bool) :
    wageAdvanceRequired true temporarilyUnable true = true := by
  cases temporarilyUnable <;> rfl

example : wageAdvanceRequired true true false = true := rfl
example : wageAdvanceRequired true false false = false := rfl
example : recoveryRequired true true = true := rfl
example : recoveryRequired true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例»
