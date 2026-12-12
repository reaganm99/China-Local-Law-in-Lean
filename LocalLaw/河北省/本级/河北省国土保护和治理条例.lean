import Std

/- 《河北省国土保护和治理条例》
河北省人民代表大会 · 索引公布日 2015-01-12
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
-/

namespace LocalLaw.«河北省».«本级».«河北省国土保护和治理条例»

/- 原文
第十三条　国土保护和治理规划未经法定程序不得擅自变更。
-/

/- 国土保护和治理规划变更。未经法定程序不得擅自变更规划 -/
def prohibitedPlanChange (changesPlan statutoryProcedureFollowed : Bool) : Bool :=
  changesPlan && !statutoryProcedureFollowed

theorem unauthorizedPlanChangeProhibition (changesPlan statutoryProcedureFollowed : Bool)
    (changed : changesPlan = true) (noProcedure : statutoryProcedureFollowed = false) :
    prohibitedPlanChange changesPlan statutoryProcedureFollowed = true := by
  simp [prohibitedPlanChange, changed, noProcedure]

example : prohibitedPlanChange true false = true := by decide
example : prohibitedPlanChange true true = false := by decide

/- 原文
第二十九条　鼓励和支持企业事业单位和其他生产经营者按照相关技术要求开展治理。
县级以上人民政府及其有关部门应当提供技术指导。
实施国土资源环境治理的企业事业单位和其他生产经营者，按照国家有关规定，享受人民政府提供的政策优惠和资金支持，但是造成国土资源环境破坏的责任人除外。
-/

/- 国土资源环境治理的政策优惠和资金支持。企业事业单位或其他生产经营者实施治理并符合国家有关规定时可享受支持，但造成国土资源环境破坏的责任人除外 -/
def governanceSupportEligible (eligibleOperator conductsGovernance meetsNationalRules responsibleForDamage : Bool) : Bool :=
  eligibleOperator && conductsGovernance && meetsNationalRules && !responsibleForDamage

theorem responsiblePartyExcluded (eligibleOperator conductsGovernance meetsNationalRules : Bool) :
    governanceSupportEligible eligibleOperator conductsGovernance meetsNationalRules true = false := by
  simp [governanceSupportEligible]

example : governanceSupportEligible true true true false = true := by decide
example : governanceSupportEligible true true true true = false := by decide
example : governanceSupportEligible true true false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省国土保护和治理条例»
