import Std

/- 《呼和浩特经济技术开发区条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特经济技术开发区条例»

/- 原文
第十五条　管委会应当根据市本级国民经济和社会发展规划、国土空间总体规划及相关专项规划，严格落实“三区三线”相关管控规则，结合开发区发展需要，组织编制开发区总体发展规划和各类专项规划，科学规划开发区区域布局，明确发展目标、产业方向、生态环境保护、安全生产、保障措施等内容。
-/

/- 管委会组织编制开发区总体发展规划和各类专项规划。编制过程应以三类有关规划为依据，落实三区三线管控并结合开发区发展需要。此处只检查编制依据和约束。 -/
def planningBasisMet
    (cityDevelopmentPlan spatialPlan relevantSpecialPlans controlRules developmentNeeds : Bool) :
    Bool :=
  cityDevelopmentPlan && spatialPlan && relevantSpecialPlans && controlRules && developmentNeeds

theorem planningRequiresAllReferencePlans (city spatial special controls needs : Bool)
    (h : planningBasisMet city spatial special controls needs = true) :
    city = true ∧ spatial = true ∧ special = true := by
  simpa [planningBasisMet, Bool.and_eq_true, and_assoc] using
    (show (city && spatial && special) = true from by
      cases city <;> cases spatial <;> cases special <;> simp_all [planningBasisMet])

example : planningBasisMet true true true true true = true := by decide
example : planningBasisMet true true false true true = false := by decide
example : planningBasisMet true true true false true = false := by decide

/- 原文
第三十二条　开发区应当加快发展众创空间、中试平台等创新创业服务平台，为企业和创新创业者提供研究开发、成果转化等专业服务，助力创新创业。
支持开发区培育建设一批国家级和自治区级重点实验室、技术创新中心、企业技术中心、工业设计中心等创新平台，为产业转型发展提供保障。
-/

/- 创新创业服务平台为企业和创新创业者提供的专业服务。模型检查受益对象是否为企业或创新创业者，以及服务是否属于研究开发、成果转化或其他专业服务。 -/
inductive PlatformService where
  | researchAndDevelopment | resultsTransfer | otherProfessional | nonprofessional

def innovationServiceInScope
    (enterprise entrepreneur : Bool) (service : PlatformService) : Bool :=
  (enterprise || entrepreneur) &&
    match service with
    | .researchAndDevelopment | .resultsTransfer | .otherProfessional => true
    | .nonprofessional => false

theorem researchServiceRequiresEligibleRecipient (enterprise entrepreneur : Bool) :
    innovationServiceInScope enterprise entrepreneur .researchAndDevelopment = true ↔
      enterprise = true ∨ entrepreneur = true := by
  cases enterprise <;> cases entrepreneur <;> decide

example : innovationServiceInScope false true .resultsTransfer = true := by decide
example : innovationServiceInScope false false .researchAndDevelopment = false := by decide
example : innovationServiceInScope true false .nonprofessional = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特经济技术开发区条例»
