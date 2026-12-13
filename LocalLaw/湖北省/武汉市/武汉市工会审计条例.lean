import Std

/- 《武汉市工会审计条例》
武汉市人民代表大会常务委员会 · 索引公布日 2011-12-27
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市工会审计条例»

/- 原文
第十六条　工会经审会对本级工会年度经费收支预算进行审查，对预算执行情况（决算）、资产管理和财务管理状况等进行审计监督。
-/

/- 同级工会预算审查和审计。经审会审查同级工会年度收支预算并监督预算执行、资产及财务管理 -/
def unionOwnBudgetReview (unionAuditCommittee sameLevelUnion annualBudget budgetExecutionOrAccounts assetManagement financialManagement : Bool) : Bool :=
  unionAuditCommittee && sameLevelUnion && (annualBudget || budgetExecutionOrAccounts || assetManagement || financialManagement)

theorem unionOwnBudgetReviewBoundary :
    unionOwnBudgetReview true true true true true true = true ∧ unionOwnBudgetReview true false true true true true = false := by decide

example : unionOwnBudgetReview true true true true true true = true := by decide
example : unionOwnBudgetReview true false true true true true = false := by decide

/- 原文
第十七条　工会经审会对本级工会所属单位的年度财务收支、资产管理和经营活动进行审计监督。
-/

/- 所属单位常规审计监督。本级工会所属单位年度财务收支、资产管理、经营活动由经审会监督 -/
def unionSubsidiaryAudit (unionAuditCommittee ownUnionSubsidiary annualFinancialFlows assetManagement businessActivities : Bool) : Bool :=
  unionAuditCommittee && ownUnionSubsidiary && (annualFinancialFlows || assetManagement || businessActivities)

theorem unionSubsidiaryAuditBoundary :
    unionSubsidiaryAudit true true true true true = true ∧ unionSubsidiaryAudit true false true true true = false := by decide

example : unionSubsidiaryAudit true true true true true = true := by decide
example : unionSubsidiaryAudit true false true true true = false := by decide

/- 原文
第十八条　工会经审会对本级工会及所属单位的基本建设工程（含新建、改建、扩建）和维修改造工程项目进行审计监督。
-/

/- 工程项目审计监督。本级工会及所属单位的基本建设工程或维修改造项目接受经审会监督 -/
def unionConstructionAudit (unionAuditCommittee sameLevelUnion ownedUnit capitalConstruction repairRenovation : Bool) : Bool :=
  unionAuditCommittee && (sameLevelUnion || ownedUnit) && (capitalConstruction || repairRenovation)

theorem unionConstructionAuditBoundary :
    unionConstructionAudit true true true true true = true ∧ unionConstructionAudit false true true true true = false := by decide

example : unionConstructionAudit true true true true true = true := by decide
example : unionConstructionAudit false true true true true = false := by decide

/- 原文
第十九条　工会经审会对下一级工会的财务收支、资产管理和经营活动进行审计监督；必要时，对与下一级工会有投资、拨款补助关系的工会所属单位的财务收支、资产管理情况进行审计监督。
工会经审会对下一级工会一般每三年审计一次。市总工会经审会对区级工会一般每二年审计一次。
-/

/- 下一级工会及区级通常审计周期。下一级一般每三年审计一次，市总工会对区级一般每二年一次 -/
def lowerUnionAuditCycle (auditsNextLevelUnion municipalAuditorOfDistrict twoYears threeYears : Bool) : Bool :=
  auditsNextLevelUnion && ((municipalAuditorOfDistrict && twoYears) || (!municipalAuditorOfDistrict && threeYears))

theorem lowerUnionAuditCycleBoundary :
    lowerUnionAuditCycle true true true true = true ∧ lowerUnionAuditCycle true true false true = false := by decide

example : lowerUnionAuditCycle true true true true = true := by decide
example : lowerUnionAuditCycle true true false true = false := by decide

/- 原文
第二十三条　工会经审会对工会组织及其所属单位合并、分立、撤销、解散时的财务及资产清算进行审计监督。
-/

/- 组织变动时财务及资产清算审计。工会或所属单位合并分立撤销解散时，财务资产清算由经审会监督 -/
def unionLiquidationAudit (union affiliatedUnit merger division cancellation dissolution financialOrAssetLiquidation : Bool) : Bool :=
  (union || affiliatedUnit) && (merger || division || cancellation || dissolution) && financialOrAssetLiquidation

theorem unionLiquidationAuditBoundary :
    unionLiquidationAudit true true true true true true true = true ∧ unionLiquidationAudit true true true true true true false = false := by decide

example : unionLiquidationAudit true true true true true true true = true := by decide
example : unionLiquidationAudit true true true true true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市工会审计条例»
