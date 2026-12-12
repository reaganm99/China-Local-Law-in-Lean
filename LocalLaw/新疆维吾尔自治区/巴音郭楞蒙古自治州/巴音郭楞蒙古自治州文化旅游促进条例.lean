import Std

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2025-12-18，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州文化旅游促进条例»

/- 原文
第八条　自治州、县（市）人民政府应当按照国民经济和社会发展规划，依法科学组织编制本行政区域文化旅游发展规划，并与国土空间规划等相衔接；自治州、县（市）人民政府文化和旅游部门可以根据文化旅游发展规划，依法编制康养旅游、冰雪旅游、自驾旅游、特种旅游等专项规划。
自治州、县（市）人民政府应当建立促进文化旅游发展的评估机制，定期开展文化旅游发展政策、规划实施情况的评估，并依据评估结果适时调整完善，评估结果按照有关规定向社会公布。
-/

/- 文化旅游发展规划和评估。规划编制应遵循国民经济和社会发展规划并与国土空间规划等衔接。评估机制包括定期评估、依据结果适时调整和依规公开评估结果。 -/
def meetsPlanningRequirements (followsDevelopmentPlan alignedWithSpatialPlans : Bool) : Prop :=
  followsDevelopmentPlan = true ∧ alignedWithSpatialPlans = true

def meetsEvaluationRequirements (periodicEvaluation timelyAdjustment publicResults : Bool) : Prop :=
  periodicEvaluation = true ∧ timelyAdjustment = true ∧ publicResults = true

theorem evaluationRequiresPublicResults (periodic adjustment publicResults : Bool)
    (compliant : meetsEvaluationRequirements periodic adjustment publicResults) :
    publicResults = true :=
  compliant.2.2

example : meetsPlanningRequirements true true := by unfold meetsPlanningRequirements; decide
example : ¬ meetsPlanningRequirements true false := by unfold meetsPlanningRequirements; decide
example : meetsEvaluationRequirements true true true := by unfold meetsEvaluationRequirements; decide
example : ¬ meetsEvaluationRequirements true true false := by unfold meetsEvaluationRequirements; decide

/- 原文
第十四条　自治州、县（市）人民政府应当根据财政状况合理安排文化旅游发展专项资金，列入年度财政预算，用于文化旅游发展规划编制、资源开发、基础设施建设维护、品牌培育和奖励、宣传推广、人才培养等。
鼓励社会资本通过股权合作、股权融资、发行债券、上市等多种形式和途径，筹集资金投资文化旅游产业项目。
鼓励金融机构开发符合文化旅游产业特点的金融产品，加大金融支持力度。
-/

/- 文化旅游发展专项资金的安排、预算和用途。自治州、县（市）政府应当根据财政状况合理安排专项资金，列入年度财政预算并用于文化旅游发展用途。 -/
def meetsTourismFundingRequirements
    (fitsFiscalSituation includedInAnnualBudget tourismDevelopmentUse : Bool) : Prop :=
  fitsFiscalSituation = true ∧ includedInAnnualBudget = true ∧ tourismDevelopmentUse = true

theorem tourismFundsIncludedInAnnualBudget (fiscal budget relevantUse : Bool)
    (compliant : meetsTourismFundingRequirements fiscal budget relevantUse) :
    budget = true :=
  compliant.2.1

example : meetsTourismFundingRequirements true true true := by
  unfold meetsTourismFundingRequirements
  decide

example : ¬ meetsTourismFundingRequirements true false true := by
  unfold meetsTourismFundingRequirements
  decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州文化旅游促进条例»
