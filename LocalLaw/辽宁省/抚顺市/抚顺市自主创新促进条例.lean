import Std

/- 《抚顺市自主创新促进条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128190ec159dc
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市自主创新促进条例»

/- 原文
第三十一条　建立以政府投入为引导、企业投入为主体、社会资本广泛参与的多层次、多元化科技投入体系。
市、县、区财政用于科学技术经费的增长幅度，应高于本级财政经常性收入的增长幅度。
全市科技研究开发经费应逐年增长，占全市生产总值的比例应高于全省平均水平。
-/

/- 第三十一条第二款。市、县、区财政科学技术经费的增长幅度应严格高于本级财政经常性收入的增长幅度，模型采用同一精度的有符号整数表示增长幅度 -/
def fiscalScienceGrowthAboveRevenue (scienceGrowth revenueGrowth : Int) : Prop :=
  revenueGrowth < scienceGrowth

theorem equalGrowthFailsFundingRequirement (growth : Int) :
    ¬ fiscalScienceGrowthAboveRevenue growth growth :=
  Int.lt_irrefl growth

example : fiscalScienceGrowthAboveRevenue 12 10 := by
  unfold fiscalScienceGrowthAboveRevenue
  decide
example : ¬ fiscalScienceGrowthAboveRevenue 10 10 := by
  unfold fiscalScienceGrowthAboveRevenue
  decide

/- 原文
第三十九条　有下列行为之一的，除依法承担法律责任外，取消直接责任人员或者法人单位申报科学技术项目和科学技术奖励资格；情节严重的，一定期限内不得申请财政科学技术经费资助：
(一)采取欺骗手段获取科学技术项目、财政科学技术经费或者科学技术奖励的；
(二)采用剽窃、篡改、假冒等方式侵害他人专利权、著作权和其他科学技术成果，或者在自主创新活动中弄虚作假的；
(三)阻挠或者故意规避政府有关部门依法对科学技术计划项目的监督、检查和验收，情节严重的；
(四)泄露国家秘密和商业秘密的；
(五)违反法律、法规规定的其他行为。
-/

/- 第三十九条首段及第一项。直接责任人员或法人单位以欺骗手段获取科学技术项目、财政科学技术经费或科学技术奖励时，取消其科技项目和科技奖励申报资格 -/
def fraudDisqualification (directlyResponsible fraudulentProject
    fraudulentFunding fraudulentAward : Bool) : Prop :=
  directlyResponsible = true ∧
    (fraudulentProject = true ∨ fraudulentFunding = true ∨ fraudulentAward = true)

theorem fraudulentFundingTriggersDisqualification (project award : Bool) :
    fraudDisqualification true project true award :=
  ⟨rfl, Or.inr (Or.inl rfl)⟩

example : fraudDisqualification true false true false :=
  fraudulentFundingTriggersDisqualification false false
example : ¬ fraudDisqualification true false false false := by
  unfold fraudDisqualification
  decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市自主创新促进条例»


/- 《抚顺市自主创新促进条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128190ec159dc
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市自主创新促进条例».Extra9

/- 原文
第九条　鼓励企业独立或者联合其他企业、科研机构、高等学校建立技术研究中心、重点实验室等各类研究开发机构和技术创新组织，增加研究开发投入，开展技术创新活动。对新获批的国家、省、市级工程技术研究中心、重点实验室给予相应的资金资助。
-/

/- 第二句。新获批的国家、省、市级工程技术研究中心和重点实验室可获资金资助。 -/
def innovationFunding9 (newApproval national provincial municipal engineeringCenter keyLaboratory : Bool) : Bool := newApproval && (national || provincial || municipal) && (engineeringCenter || keyLaboratory)
theorem innovationFunding9Positive : innovationFunding9 true false true false false true = true := rfl
example : innovationFunding9 true false true false false true = true := rfl
example : innovationFunding9 false true true true true true = false := rfl

/- 原文
第十七条　建立和完善创新、创业的政策支持体系，创造有利的环境和条件，充分发挥自主创新人才作用。
-/

/- 全文。创新政策体系须支持创新创业、创造有利条件及发挥人才作用。 -/
def innovationPolicy17 (supportsInnovation supportsEntrepreneurship enablingConditions developsTalentRole : Bool) : Bool := supportsInnovation && supportsEntrepreneurship && enablingConditions && developsTalentRole
theorem innovationPolicy17Positive : innovationPolicy17 true true true true = true := rfl
example : innovationPolicy17 true true true true = true := rfl
example : innovationPolicy17 true false true true = false := rfl

/- 原文
第二十三条　制定扶持高新技术开发区、产业园区、大学科技园、战略性新兴产业集群等各类园区发展的优惠政策，提高基础设施配套水平和管理服务水平，发挥园区的引领、示范、聚集和辐射作用。
-/

/- 全文。针对列举园区制定扶持政策并提升基础设施配套及管理服务。 -/
def parkPolicy23 (highTechZone industrialPark universitySciencePark emergingIndustryCluster preferentialPolicy infrastructure managementService : Bool) : Bool := (highTechZone || industrialPark || universitySciencePark || emergingIndustryCluster) && preferentialPolicy && infrastructure && managementService
theorem parkPolicy23Positive : parkPolicy23 false false true false true true true = true := rfl
example : parkPolicy23 false false true false true true true = true := rfl
example : parkPolicy23 true false false false true false true = false := rfl

/- 原文
第二十八条　培育、发展技术市场，建立和完善技术经纪人制度、技术市场管理制度，构建公平竞争、规范有序的技术市场发展环境。
-/

/- 全文。技术市场制度须包含技术经纪人和市场管理制度并构建公平竞争秩序。 -/
def technologyMarketGovernance28 (cultivatesMarket brokerSystem marketManagement fairCompetition orderlyDevelopment : Bool) : Bool := cultivatesMarket && brokerSystem && marketManagement && fairCompetition && orderlyDevelopment
theorem technologyMarketGovernance28Positive : technologyMarketGovernance28 true true true true true = true := rfl
example : technologyMarketGovernance28 true true true true true = true := rfl
example : technologyMarketGovernance28 true false true true true = false := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市自主创新促进条例».Extra9
