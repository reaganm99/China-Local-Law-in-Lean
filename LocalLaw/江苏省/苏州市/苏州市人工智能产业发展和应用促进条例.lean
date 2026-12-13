import Std

/- 《苏州市人工智能产业发展和应用促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市人工智能产业发展和应用促进条例»

/- 原文
第六条　市、县级市（区）人民政府应当设立由企业、高等学校、科研机构和其他组织的专家组成的人工智能专家智库，为人工智能产业发展和创新应用提供研究、论证、咨询等服务。
-/

/- 人工智能专家智库。市、县级市（区）人民政府应设立专家智库，成员来源包括企业、高校、科研机构和其他组织 -/
inductive ThinkTankGovernment where
  | city | countyLevelCityOrDistrict | other

def thinkTankDuty : ThinkTankGovernment → Bool
  | .city | .countyLevelCityOrDistrict => true
  | .other => false

def meetsThinkTankComposition (enterprise university researchInstitute otherOrganization : Bool) : Bool :=
  enterprise && university && researchInstitute && otherOrganization

theorem coveredGovernmentsMustEstablishExpertThinkTank :
    thinkTankDuty .city = true ∧ thinkTankDuty .countyLevelCityOrDistrict = true ∧
    (∀ e u r o, meetsThinkTankComposition e u r o = true ↔
      e = true ∧ u = true ∧ r = true ∧ o = true) := by
  refine ⟨rfl, rfl, ?_⟩
  intro e u r o
  cases e <;> cases u <;> cases r <;> cases o <;> decide

example : meetsThinkTankComposition true true true true = true := rfl
example : meetsThinkTankComposition true true true false = false := rfl

/- 原文
第五十八条　对于公共决策领域以及涉及公共利益的商业领域的算法，提供者应当以适当方式公示算法推荐服务的基本原理、目的意图和主要运行机制等。
-/

/- 算法推荐服务公示。公共决策领域或涉及公共利益的商业领域中的算法提供者应以适当方式公示有关事项 -/
def algorithmDisclosureRequired (publicDecision commercial affectsPublicInterest : Bool) : Bool :=
  publicDecision || (commercial && affectsPublicInterest)

theorem publicDecisionOrPublicInterestCommerceRequiresDisclosure
    (publicDecision commercial affectsPublicInterest : Bool) :
    algorithmDisclosureRequired publicDecision commercial affectsPublicInterest = true ↔
      publicDecision = true ∨ (commercial = true ∧ affectsPublicInterest = true) := by
  cases publicDecision <;> cases commercial <;> cases affectsPublicInterest <;> decide

example : algorithmDisclosureRequired false true true = true := rfl
example : algorithmDisclosureRequired false true false = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市人工智能产业发展和应用促进条例»


/- 《苏州市人工智能产业发展和应用促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1577a47c40
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市人工智能产业发展和应用促进条例».Extra40

/- 原文
第四十条　推进基层诊疗智能辅助、临床专科专病诊疗智能辅助决策和患者就诊智能服务等在医疗卫生机构的应用，拓展人工智能在中医药、公共卫生、科研教学、行业治理、健康产业等医疗健康领域的应用。
-/

/- 中性应用领域。拓展人工智能在医疗健康领域科研教学和行业治理中的应用。 -/
def healthAiApplicationScope40 (healthAi researchTeaching healthIndustryGovernance : Bool) : Bool := healthAi && (researchTeaching || healthIndustryGovernance)
theorem healthAiApplicationScope40Positive : healthAiApplicationScope40 true false true = true := rfl
example : healthAiApplicationScope40 true false true = true := rfl
example : healthAiApplicationScope40 false false true = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市人工智能产业发展和应用促进条例».Extra40
