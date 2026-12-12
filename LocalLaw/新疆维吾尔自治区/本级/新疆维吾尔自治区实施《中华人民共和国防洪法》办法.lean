import Std

/- 《新疆维吾尔自治区实施《中华人民共和国防洪法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d71ddf2992def
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71ddf2992def
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国防洪法》办法»

/- 原文
第三十一条　县级以上人民政府应当将防洪专项经费列入本级财政预算，并逐步加大财政投入力度。
建设和维护城市防洪工程设施的经费，由城市人民政府承担。
-/

/- 兼有县级以上政府预算职责与城市政府经费职责的情形。防洪专项经费应列入本级预算并逐步加大财政投入。城市政府承担城市防洪工程设施建设和维护经费。 -/
def floodFundingComplies
    (budgeted investmentIncreases constructionFunded maintenanceFunded : Bool) : Bool :=
  budgeted && investmentIncreases && constructionFunded && maintenanceFunded

theorem fundingRequiresBudgetInvestmentAndCityCosts
    (budgeted investmentIncreases constructionFunded maintenanceFunded : Bool) :
    floodFundingComplies budgeted investmentIncreases constructionFunded maintenanceFunded =
      true ↔ budgeted = true ∧ investmentIncreases = true ∧
        constructionFunded = true ∧ maintenanceFunded = true := by
  cases budgeted <;> cases investmentIncreases <;> cases constructionFunded <;>
    cases maintenanceFunded <;> decide

example : floodFundingComplies true true true true = true := by decide
example : floodFundingComplies true true true false = false := by decide
example : floodFundingComplies true false true true = false := by decide

/- 原文
第三十三条　自治区在防洪保护区范围内可以征收河道工程修建维护管理费。具体办法由自治区水行政主管部门会同财政、价格主管部门拟定，报自治区人民政府批准。
-/

/- 河道工程修建维护管理费征收的区域和具体办法权限。可征收的区域限于防洪保护区。具体办法由自治区水行政主管部门会同财政和价格主管部门拟定，并报自治区人民政府批准。 -/
def riverWorksFeeConditions
    (inProtectedArea waterDraft financeJoint priceJoint regionalApproval : Bool) : Bool :=
  inProtectedArea && waterDraft && financeJoint && priceJoint && regionalApproval

theorem protectedAreaCollectionRequiresJointDraftAndApproval
    (waterDraft financeJoint priceJoint regionalApproval : Bool) :
    riverWorksFeeConditions true waterDraft financeJoint priceJoint regionalApproval = true ↔
      waterDraft = true ∧ financeJoint = true ∧ priceJoint = true ∧
        regionalApproval = true := by
  cases waterDraft <;> cases financeJoint <;> cases priceJoint <;>
    cases regionalApproval <;> decide

example : riverWorksFeeConditions true true true true true = true := by decide
example : riverWorksFeeConditions false true true true true = false := by decide
example : riverWorksFeeConditions true true true false true = false := by decide
example : riverWorksFeeConditions true true true true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国防洪法》办法»
