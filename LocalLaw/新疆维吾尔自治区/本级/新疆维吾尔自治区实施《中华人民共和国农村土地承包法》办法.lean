import Std

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法»

/- 原文
第五条　农村土地承包经营合同管理工作经费由同级人民政府财政给予保障，不得向农民收取。
-/

/- 合同管理工作经费。同级人民政府财政保障工作经费，禁止向农民收取。 -/
def managementFundingComplies (sameLevelFiscalSupport chargesFarmers : Bool) : Bool :=
  sameLevelFiscalSupport && !chargesFarmers

theorem managementFundingCannotChargeFarmers (support : Bool)
    (h : managementFundingComplies support true = true) : False := by
  cases support <;> contradiction

example : managementFundingComplies true false = true := by decide
example : managementFundingComplies true true = false := by decide
example : managementFundingComplies false false = false := by decide

/- 原文
第十三条　土地承包经营权证或者林权证等证书污损、破损，承包方申请换发的，不动产登记机构应当按照规定予以换发，并收回原证书。
土地承包经营权证或者林权证等证书灭失、遗失，承包方申请补发的，由不动产登记机构在其门户网站上刊发灭失、遗失声明，十五个工作日后，予以补发，补发事项应当记载于不动产登记簿。
-/

/- 第二款证书补发。证书灭失、遗失且承包方申请补发的，由登记机构在其门户网站刊发声明，十五个工作日后补发并记载于登记簿。 -/
def lostCertificateReissueComplies (holderApplied portalNotice recordedInRegister : Bool)
    (elapsedWorkingDays : Nat) : Prop :=
  holderApplied = true ∧ portalNotice = true ∧
    15 ≤ elapsedWorkingDays ∧ recordedInRegister = true

theorem replacementRequiresFifteenWorkingDays
    (applied notice recorded : Bool) (days : Nat)
    (h : lostCertificateReissueComplies applied notice recorded days) :
    15 ≤ days :=
  h.2.2.1

example : lostCertificateReissueComplies true true true 15 := by
  unfold lostCertificateReissueComplies
  decide

example : ¬ lostCertificateReissueComplies true true true 14 := by
  unfold lostCertificateReissueComplies
  decide

example : ¬ lostCertificateReissueComplies true true false 15 := by
  unfold lostCertificateReissueComplies
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法»
