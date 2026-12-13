import Std

/- 《南京市科学技术进步条例》
南京市人民代表大会常务委员会 · 索引公布日 2024-01-23，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
-/

namespace LocalLaw.«江苏省».«南京市».«南京市科学技术进步条例»

/- 原文
第八条　市、区人民政府和江北新区管理机构应当按照国家和省、市有关规定，确保财政用于科学技术经费的增长幅度高于财政经常性收入的增长幅度，确保财政对科技投入的力度只增不减，加大财政科技资金对基础研究的支持力度；改进财政科技投入方式，引导推动全社会科学技术研究开发经费持续稳定增长。
-/

/- 市、区人民政府和江北新区管理机构的两项财政科技投入要求。财政科技经费增幅应严格高于财政经常性收入增幅，财政对科技投入力度应只增不减。 -/
def fiscalScienceFundingMet (scienceGrowth recurringRevenueGrowth previousEffort currentEffort : Int) : Prop :=
  recurringRevenueGrowth < scienceGrowth ∧ previousEffort ≤ currentEffort

theorem equalGrowthFailsFundingRule (growth previousEffort currentEffort : Int) :
    ¬ fiscalScienceFundingMet growth growth previousEffort currentEffort := by
  intro h
  exact (Int.lt_irrefl growth) h.1

example : fiscalScienceFundingMet 5 4 10 10 := by
  unfold fiscalScienceFundingMet
  decide

example : ¬ fiscalScienceFundingMet 5 4 10 9 := by
  unfold fiscalScienceFundingMet
  decide

/- 原文
第四十四条　利用财政性资金设立的科学技术研究开发机构、高等学校以及其他从事科研活动的事业单位，按照国家和省、市有关规定，扩大选人用人、职称评审、薪酬分配、机构设置、科研立项、设备采购、成果处置等方面的自主权；以市场委托方式取得的项目经费，在纳入本单位财务统一管理的前提下，可以按照委托方要求或者合同约定的方式使用。
-/

/- 本条所列科研等单位以市场委托方式取得的项目经费。项目经费须纳入本单位财务统一管理，方可依委托方要求或者合同约定的方式使用。 -/
def marketCommissionUseAllowed (unifiedManagement followsClient followsContract : Bool) : Bool :=
  unifiedManagement && (followsClient || followsContract)

theorem marketCommissionFundsRequireUnifiedManagement (client contract : Bool) :
    marketCommissionUseAllowed false client contract = false := by
  rfl

example : marketCommissionUseAllowed true false true = true := by decide
example : marketCommissionUseAllowed false true false = false := by decide
example : marketCommissionUseAllowed true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市科学技术进步条例»


/- 《南京市科学技术进步条例》
南京市人民代表大会常务委员会 · 索引公布日 2024-01-23，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
-/

namespace LocalLaw.«江苏省».«南京市».«南京市科学技术进步条例».Extra14

/- 原文
第十四条　围绕本市产业发展需要，健全需求导向和问题导向的科技计划项目形成机制，注重从企业和产业实践中提出应用研究任务，聚焦战略性新兴产业培育、高新技术产业发展和传统产业转型升级，引导龙头企业、领军型企业等开展关键核心技术攻关和产业共性技术研发。
-/

/- 项目形成机制。科技项目应回应本市产业需求，结合问题与企业产业实践形成。 -/
def scienceProjectDemand14 (localIndustryDevelopment demandDriven problemDriven enterpriseOrIndustryPractice : Bool) : Bool := localIndustryDevelopment && demandDriven && problemDriven && enterpriseOrIndustryPractice
theorem scienceProjectDemand14Positive : scienceProjectDemand14 true true true true = true := rfl
example : scienceProjectDemand14 true true true true = true := rfl
example : scienceProjectDemand14 true true false true = false := rfl

/- 原文
第二十二条　支持企业通过研发合作、平台共建、成果共享等方式参与实验室、新型研究开发机构、博士后工作站等建设，并按照规定给予资金、政策扶持。
-/

/- 全文。企业以规定方式参与所列科研机构建设，可按规定获取资金政策扶持。 -/
def enterpriseResearchSupport22 (enterprise jointResearch sharedPlatform sharedResults eligibleInstitution prescribedConditions : Bool) : Bool := enterprise && (jointResearch || sharedPlatform || sharedResults) && eligibleInstitution && prescribedConditions
theorem enterpriseResearchSupport22Positive : enterpriseResearchSupport22 true false true false true true = true := rfl
example : enterpriseResearchSupport22 true false true false true true = true := rfl
example : enterpriseResearchSupport22 true false true false true false = false := rfl

/- 原文
第四十一条　支持在本市建设国家实验室、全国重点实验室、省实验室、省重点实验室、市重点实验室，开展战略性、前瞻性、系统性的基础研究、应用基础研究和关键核心技术攻关。
-/

/- 扶持对象。本市支持建设法定类别实验室开展基础研究及关键技术攻关。 -/
def laboratorySupport41 (locatedInCity nationalLab nationalKeyLab provincialLab provincialKeyLab cityKeyLab : Bool) : Bool := locatedInCity && (nationalLab || nationalKeyLab || provincialLab || provincialKeyLab || cityKeyLab)
theorem laboratorySupport41Positive : laboratorySupport41 true false false false false true = true := rfl
example : laboratorySupport41 true false false false false true = true := rfl
example : laboratorySupport41 false false false false false true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市科学技术进步条例».Extra14
