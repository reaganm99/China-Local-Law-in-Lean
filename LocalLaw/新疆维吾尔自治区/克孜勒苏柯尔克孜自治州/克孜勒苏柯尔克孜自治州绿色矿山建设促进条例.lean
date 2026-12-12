import Std

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
克孜勒苏柯尔克孜自治州人民代表大会常务委员会 · 索引公布日 2024-08-13，施行日 2024-08-13
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州绿色矿山建设促进条例»

/- 原文
第八条　新建矿山在采矿权出让时应当将相关绿色矿山建设要求和违约责任纳入出让合同，生产矿山在办理采矿权延续、变更手续时，应当明确绿色矿山建设达标时限和要求。
-/

/- 生产矿山采矿权的延续与变更。生产矿山办理采矿权延续或变更时，应明确绿色矿山建设达标时限和要求。 -/
def productionMineMustSpecifyDeadlineAndRequirements
    (producingMine renewal change : Bool) : Bool :=
  producingMine && (renewal || change)

theorem changeAloneTriggersProductionMineDuty (producingMine : Bool) :
    productionMineMustSpecifyDeadlineAndRequirements producingMine false true = producingMine := by
  cases producingMine <;> rfl

example : productionMineMustSpecifyDeadlineAndRequirements true true false = true := by decide
example : productionMineMustSpecifyDeadlineAndRequirements true false false = false := by decide

/- 原文
第十三条　矿山企业应当落实矿山环境生态修复及边开采、边修复等相关要求，执行矿山开发利用、生态修复、环境保护等方案，按照国家、自治区有关规定，足额计提和规范使用矿山地质环境治理恢复基金。
矿山企业应当定期向矿山所在地县级以上自然资源主管部门报告上一年度矿山地质环境治理恢复基金的设立、提取、使用及《矿山地质环境保护与土地复垦方案》执行等情况，并录入全国矿业权人勘查开采信息管理系统。
-/

/- 上一年度情况的报告和录入。矿山企业应定期向矿山所在地县级以上自然资源主管部门报告上一年度基金设立、提取、使用和保护与土地复垦方案执行等情况，并录入全国矿业权人勘查开采信息管理系统。 -/
def annualReportingComplies
    (periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered fundUseCovered
      planImplementationCovered enteredInNationalSystem : Bool) : Bool :=
  periodicReportToCompetentDepartment && fundEstablishmentCovered && fundWithdrawalsCovered && fundUseCovered &&
    planImplementationCovered && enteredInNationalSystem

theorem missingSystemEntryFails
    (periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered fundUseCovered
      planImplementationCovered : Bool) :
    annualReportingComplies periodicReportToCompetentDepartment fundEstablishmentCovered fundWithdrawalsCovered
      fundUseCovered planImplementationCovered false = false := by
  simp [annualReportingComplies]

example : annualReportingComplies true true true true true true = true := by decide
example : annualReportingComplies true true false true true true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«克孜勒苏柯尔克孜自治州绿色矿山建设促进条例»
