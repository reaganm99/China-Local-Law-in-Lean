import Std

/- 《伊犁哈萨克自治州野生果林资源保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2023-11-08，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州野生果林资源保护条例»

/- 原文
第十二条　县（市）人民政府林业和草原主管部门应当会同乡（镇）人民政府、村民委员会，与林地、草原承包经营权人、使用权人协商，在野生果林集中连片分布区域建立野生果林保护点（小区）。
保护点（小区）由县（市）人民政府审核，报自治州人民政府或者地区行署批准后向社会公布。
-/

/- 野生果林保护点（小区）的公布程序。保护点（小区）须经县（市）人民政府审核，再经自治州人民政府或者地区行署批准后向社会公布。以批准已经发生表示公布前的批准条件。 -/
def publicationConditions
    (countyReviewed prefectureApproved prefecturalOfficeApproved : Bool) : Prop :=
  countyReviewed = true ∧ (prefectureApproved = true ∨ prefecturalOfficeApproved = true)

theorem prefecturalOfficeApprovalSatisfiesPublicationCondition
    (prefectureApproved : Bool) :
    publicationConditions true prefectureApproved true :=
  ⟨rfl, Or.inr rfl⟩

example : publicationConditions true true false := by
  unfold publicationConditions
  decide

example : ¬ publicationConditions false true false := by
  unfold publicationConditions
  decide

example : ¬ publicationConditions true false false := by
  unfold publicationConditions
  decide

/- 原文
第十四条　保护点（小区）内原有林地、草原承包经营权人、使用权人应当与野生果林所在地乡（镇）人民政府或者村民委员会签订保护责任书，明确野生果林保护责任；原有的林地、草原承包经营权人、使用权人确有必要迁出的，保护点（小区）所在地县（市）人民政府应当予以妥善安置。
-/

/- 保护点（小区）内原有权利人的安置。保护点（小区）内原有林地、草原承包经营权人或者使用权人确有必要迁出时，所在地县（市）人民政府应当妥善安置。 -/
def resettlementDuty
    (insideProtectionSite existingContractRight existingUseRight relocationNecessary : Bool) : Prop :=
  insideProtectionSite = true ∧
    (existingContractRight = true ∨ existingUseRight = true) ∧ relocationNecessary = true

theorem existingUseRightCanTriggerResettlementDuty :
    resettlementDuty true false true true :=
  ⟨rfl, Or.inr rfl, rfl⟩

example : resettlementDuty true true false true := by
  unfold resettlementDuty
  decide

example : ¬ resettlementDuty true true false false := by
  unfold resettlementDuty
  decide

example : ¬ resettlementDuty false false true true := by
  unfold resettlementDuty
  decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州野生果林资源保护条例»
