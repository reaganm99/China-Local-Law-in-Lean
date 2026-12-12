import Std

/- 《江苏省未成年人保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2009-01-18，施行日 2009-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
-/

namespace LocalLaw.«江苏省».«本级».«江苏省未成年人保护条例»

/- 原文
第十一条　父母或者其他监护人应当妥善管理和保护未成年人的财产，除为未成年人的利益外，不得处理未成年人的财产。在依法处理涉及限制民事行为能力未成年人的财产时，应当听取其意见。
-/

/- 监护人处理未成年人财产。财产处理以未成年人利益为前提。涉及限制民事行为能力未成年人时须听取其意见。 -/
def propertyDisposalConditions (benefitsMinor limitedCapacity heardMinor : Bool) : Bool :=
  benefitsMinor && (!limitedCapacity || heardMinor)

theorem propertyDisposalRequiresHearing (benefitsMinor : Bool) :
    propertyDisposalConditions benefitsMinor true false = false := by
  cases benefitsMinor <;> decide

example : propertyDisposalConditions true true true = true := by decide
example : propertyDisposalConditions false false true = false := by decide

/- 原文
第十四条　父母或者其他监护人不履行监护职责和抚养义务或者侵害未成年人人身、财产以及其他合法权益，经教育不改的，未成年人的近亲属、未成年人父母所在单位、未成年人住所地的居民委员会、村民委员会或者民政部门等有关人员或者有关单位，可以向人民法院申请撤销其监护人的资格。
人民法院撤销监护人资格的，依法另行指定监护人。被撤销监护资格的父母应当依法继续负担未成年人的抚养费用。
父母或者其他监护人被撤销监护人资格的，载入个人户籍信息。
-/

/- 申请撤销监护资格。有关人员或者单位申请撤销监护资格，须有不履行监护职责和抚养义务或者侵害未成年人合法权益的情形，并且经教育不改。 -/
def guardianshipApplicationConditions
    (eligibleApplicant failedDuties infringedRights failedToReform : Bool) : Bool :=
  eligibleApplicant && (failedDuties || infringedRights) && failedToReform

theorem guardianshipApplicationRequiresFailureToReform
    (eligibleApplicant failedDuties infringedRights : Bool) :
    guardianshipApplicationConditions eligibleApplicant failedDuties infringedRights false =
      false := by
  cases eligibleApplicant <;> cases failedDuties <;> cases infringedRights <;> decide

example : guardianshipApplicationConditions true false true true = true := by decide
example : guardianshipApplicationConditions true false false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省未成年人保护条例»
