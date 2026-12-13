import Std

/- 《潮州市生物多样性保护条例》
潮州市人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市生物多样性保护条例»

/- 原文
第一条　为了促进和保护生物多样性，推进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国环境保护法》《中华人民共和国野生动物保护法》《中华人民共和国野生植物保护条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。立法兼顾生物多样性保护、生态文明建设与人与自然和谐共生。 -/
def purposeIncludesCoexistenceCheck (protects advancesEcology coexistence : Bool) : Bool :=
  protects && advancesEcology && coexistence

theorem PurposeIncludesCoexistence (protects advancesEcology coexistence : Bool)
    (h : purposeIncludesCoexistenceCheck protects advancesEcology coexistence = true) : coexistence = true := by
  simp [purposeIncludesCoexistenceCheck] at h
  exact h.2

example : purposeIncludesCoexistenceCheck true true true = true := rfl
example : purposeIncludesCoexistenceCheck true true false = false := rfl

/- 原文
第二条　本条例适用于本市行政区域内生物多样性的保护、利用和管理等活动。
本条例所称生物多样性，是指动物、植物、微生物与环境形成的生态复合体以及与此相关的各种生态过程的总和，包括生态系统多样性、物种多样性和基因多样性。
-/

/- 第一款适用范围。市内开展的保护、利用或管理活动属于第一款范围。 -/
def scopeRequiresCoveredActivityCheck (inCity conservation use management : Bool) : Bool :=
  inCity && (conservation || use || management)

theorem ScopeRequiresCoveredActivity (inCity conservation use management : Bool)
    (h : scopeRequiresCoveredActivityCheck inCity conservation use management = true) : (conservation = true ∨ use = true) ∨ management = true := by
  simp [scopeRequiresCoveredActivityCheck] at h
  exact h.2

example : scopeRequiresCoveredActivityCheck true false false true = true := rfl
example : scopeRequiresCoveredActivityCheck false true false false = false := rfl

/- 原文
第三条　生物多样性保护应当遵循保护优先、持续利用、科学管理、公众参与、惠益分享的原则。
-/

/- 保护原则。同时检验保护优先、持续利用、科学管理、公众参与和惠益分享。 -/
def principlesRequireBenefitSharingCheck (priority sustainable scientific publicParticipation benefitSharing : Bool) : Bool :=
  priority && sustainable && scientific && publicParticipation && benefitSharing

theorem PrinciplesRequireBenefitSharing (priority sustainable scientific publicParticipation benefitSharing : Bool)
    (h : principlesRequireBenefitSharingCheck priority sustainable scientific publicParticipation benefitSharing = true) : benefitSharing = true := by
  simp [principlesRequireBenefitSharingCheck] at h
  exact h.2

example : principlesRequireBenefitSharingCheck true true true true true = true := rfl
example : principlesRequireBenefitSharingCheck true true true true false = false := rfl

/- 原文
第四条　市、县（区）人民政府应当将生物多样性保护内容纳入国民经济和社会发展规划、国土空间规划等相关规划，组织相关部门编制生物多样性保护规划或者行动计划，并公布实施。
-/

/- 地方政府规划义务。纳入相关规划，组织编制保护规划或行动计划，并公布实施。 -/
def planningRequiresPublicationCheck (incorporated conservationPlan actionPlan publishedImplemented : Bool) : Bool :=
  incorporated && (conservationPlan || actionPlan) && publishedImplemented

theorem PlanningRequiresPublication (incorporated conservationPlan actionPlan publishedImplemented : Bool)
    (h : planningRequiresPublicationCheck incorporated conservationPlan actionPlan publishedImplemented = true) : publishedImplemented = true := by
  simp [planningRequiresPublicationCheck] at h
  exact h.2

example : planningRequiresPublicationCheck true false true true = true := rfl
example : planningRequiresPublicationCheck true true false false = false := rfl

end LocalLaw.«广东省».«潮州市».«潮州市生物多样性保护条例»


/- 《潮州市生物多样性保护条例》
潮州市人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45
-/

namespace LocalLaw.«广东省».«潮州市».«潮州市生物多样性保护条例».Extra25

/- 原文
第二十五条　市、县（区）人民政府鼓励和支持公民、法人和其他组织对重要的原产或者特有的具有重大价值潜力的野生生物遗传资源、农业遗传资源和相关传统知识进行开发研究和可持续利用。
-/

/- 市、县（区）人民政府的鼓励和支持对象。对象为公民、法人或其他组织，活动为条文所列重要资源及相关传统知识的开发研究和可持续利用 -/
inductive ActivityActor where
  | citizen | legalPerson | otherOrganization
deriving DecidableEq

def encouragesAndSupports (isCityOrCountyDistrictGov listedActivity : Bool)
    (actor : ActivityActor) : Bool :=
  isCityOrCountyDistrictGov && listedActivity &&
    (actor == .citizen || actor == .legalPerson || actor == .otherOrganization)

theorem listedRecipientsQualify (actor : ActivityActor) :
    encouragesAndSupports true true actor = true := by
  cases actor <;> decide

example : encouragesAndSupports true true .otherOrganization = true := by decide
example : encouragesAndSupports true false .citizen = false := by decide
example : encouragesAndSupports false true .legalPerson = false := by decide

/- 原文
第二十八条　市、县（区）人民政府建立健全本行政区域内生物遗传资源以及相关传统知识获取与惠益分享制度，促进特有经济作物、农作物、林木、花卉、畜、禽、鱼等乡土优良品种及其种质资源开发和可持续利用。
任何单位和个人在获取本行政区域内生物遗传资源以及相关传统知识时，应当遵守法律法规，并事先征得相关单位和生物遗传资源以及相关传统知识持有人同意，鼓励签署惠益分享协议，确保生物遗传资源以及相关传统知识持有人和合作开发方之间能够公平公正地分享利益。
-/

/- 行政区域内的获取与惠益分享制度及第二款的法定要求。市、县（区）人民政府应建立健全制度。单位和个人获取相关资源或知识须遵守法律法规并事先取得相关单位及持有人同意，惠益分享协议属于鼓励事项 -/
def mustEstablishAccessAndBenefitSharingSystem
    (isCityOrCountyDistrictGov inItsAdministrativeArea : Bool) : Bool :=
  isCityOrCountyDistrictGov && inItsAdministrativeArea

def meetsArticle28AccessRequirements
    (compliesWithLaw relatedUnitsConsentInAdvance holdersConsentInAdvance : Bool) : Bool :=
  compliesWithLaw && relatedUnitsConsentInAdvance && holdersConsentInAdvance

theorem accessRequiresAllThree (law units holders : Bool) :
    meetsArticle28AccessRequirements law units holders = true ↔
      law = true ∧ units = true ∧ holders = true := by
  cases law <;> cases units <;> cases holders <;> decide

example : mustEstablishAccessAndBenefitSharingSystem true true = true := by decide
example : mustEstablishAccessAndBenefitSharingSystem true false = false := by decide
example : meetsArticle28AccessRequirements true true true = true := by decide
example : meetsArticle28AccessRequirements true true false = false := by decide

end LocalLaw.«广东省».«潮州市».«潮州市生物多样性保护条例».Extra25
