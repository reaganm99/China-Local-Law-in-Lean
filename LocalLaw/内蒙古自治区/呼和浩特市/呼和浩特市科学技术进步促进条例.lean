import Std

/- 《呼和浩特市科学技术进步促进条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281ffee76185
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市科学技术进步促进条例»

/- 原文
第十七条　本市设立科技型企业创新资金，资助高新技术企业和科技成长型企业开展技术创新，推动科技型企业创新创业。
-/

/- 创新资金资助对象和活动。资助对象为高新技术企业或者科技成长型企业，活动为技术创新 -/
def innovationFundingScope (highTech growing innovation : Bool) : Bool :=
  (highTech || growing) && innovation

theorem innovationFundingRequiresInnovation (highTech growing : Bool) :
    innovationFundingScope highTech growing false = false := by
  cases highTech <;> cases growing <;> decide

example : innovationFundingScope false true true = true := by decide
example : innovationFundingScope false false true = false := by decide

/- 原文
第二十八条　单位和个人在新技术、新产品开发或者科技成果申报中采取欺骗手段获取奖励的，由批准和奖励部门取消其已取得的奖励，追回奖金，依法给予处分，向社会公布其违法行为，并且取消其在五年内申报科技计划项目和获得奖励的资格。
-/

/- 骗取科技奖励的五年资格限制。在列举活动中以欺骗手段获取奖励的，五年内取消申报科技计划项目和获得奖励资格 -/
def rewardDisqualification (coveredActivity fraud awardObtained : Bool)
    (completedYears : Nat) : Bool :=
  coveredActivity && fraud && awardObtained && decide (completedYears < 5)

theorem fiveYearsEndsDisqualification (coveredActivity fraud awardObtained : Bool)
    (completedYears : Nat) (elapsed : 5 ≤ completedYears) :
    rewardDisqualification coveredActivity fraud awardObtained completedYears = false := by
  simp [rewardDisqualification, Nat.not_lt.mpr elapsed]

example : rewardDisqualification true true true 4 = true := by decide
example : rewardDisqualification true true true 5 = false := by decide
example : rewardDisqualification true true false 4 = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市科学技术进步促进条例»


/- 《呼和浩特市科学技术进步促进条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281ffee76185
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市科学技术进步促进条例».Extra9

/- 原文
第九条　本市鼓励和支持电子信息、生物制药、新材料、新能源等战略性新兴产业的研究开发。
-/

/- 战略产业研发政策。本市鼓励和支持所列战略性新兴产业研发。 -/
def emergingIndustryResearchSupported (strategicEmergingIndustry researchAndDevelopment : Bool) : Bool :=
  strategicEmergingIndustry && researchAndDevelopment
theorem emergingIndustryResearchSupportIff (strategicEmergingIndustry researchAndDevelopment : Bool) :
    emergingIndustryResearchSupported strategicEmergingIndustry researchAndDevelopment = true ↔
    strategicEmergingIndustry = true ∧ researchAndDevelopment = true := by
  simp [emergingIndustryResearchSupported, Bool.and_eq_true]
example : emergingIndustryResearchSupported true true = true := by decide
example : emergingIndustryResearchSupported true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市科学技术进步促进条例».Extra9
