import Std

/- 《杭州市全民健康促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2025-12-04，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市全民健康促进条例»

/- 原文
第四十二条　健康影响评估应当在相关规划编制过程中、重大公共政策起草阶段、政府投资的重大工程项目开工建设前进行。需要进行环境影响评价或者风险评估的，健康影响评估可以同步进行。
-/

/- 相关规划、重大公共政策及政府投资重大工程项目的健康影响评估。分别在编制、起草和开工前进行；如有环境影响评价或风险评估要求，可以同步进行。 -/
inductive AssessmentSubject where
  | plan
  | majorPolicy
  | majorGovernmentProject

inductive AssessmentStage where
  | planPreparation
  | policyDrafting
  | beforeConstruction
  | afterConstruction

def healthAssessmentTimely : AssessmentSubject → AssessmentStage → Bool
  | .plan, .planPreparation => true
  | .majorPolicy, .policyDrafting => true
  | .majorGovernmentProject, .beforeConstruction => true
  | _, _ => false

def healthAssessmentCanRunInParallel (environmentalRequired riskRequired : Bool) : Bool :=
  environmentalRequired || riskRequired

theorem preconstruction_risk_assessment (environmentalRequired : Bool) :
    healthAssessmentTimely .majorGovernmentProject .beforeConstruction = true ∧
    healthAssessmentCanRunInParallel environmentalRequired true = true := by
  cases environmentalRequired <;> decide

example : healthAssessmentTimely .plan .planPreparation = true := by decide
example : healthAssessmentTimely .majorGovernmentProject .afterConstruction = false := by decide
example : healthAssessmentCanRunInParallel false false = false := by decide

/- 原文
第四十六条　支持医疗卫生机构、高等院校、科研院所、企业等协同开展健康科技攻关，营造有利于科技成果转化的良好环境。
医疗卫生机构应当建立本单位职务科技成果转化收益分配制度，按照有关规定积极参与知识产权归属和权益分配制度改革，可以将职务科技成果所有权或者长期使用权赋予完成人，并就权属份额、收益分配方式、转化决策机制等作出约定。法律、法规另有规定的，从其规定。
-/

/- 医疗卫生机构赋予职务科技成果完成人权利。可以赋予成果所有权或长期使用权；法律、法规另有规定时适用其规定。 -/
inductive AchievementRight where
  | ownership
  | longTermUse
  | shortTermUse

def grantCoveredByDefaultRule (otherLegalProvision : Bool) : AchievementRight → Bool
  | .ownership | .longTermUse => !otherLegalProvision
  | .shortTermUse => false

theorem long_term_use_under_default_rule :
    grantCoveredByDefaultRule false .longTermUse = true := by decide

example : grantCoveredByDefaultRule false .ownership = true := by decide
example : grantCoveredByDefaultRule true .ownership = false := by decide
example : grantCoveredByDefaultRule false .shortTermUse = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市全民健康促进条例»
