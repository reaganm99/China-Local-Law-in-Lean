import Std

/- 《黄山市松材线虫病防治条例》
黄山市人民代表大会常务委员会 · 索引公布日 2018-06-26，施行日 2018-08-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市松材线虫病防治条例»

/- 原文
第一条　为了加强松材线虫病防治工作，保护黄山市松林资源，维护自然生态安全，依据《中华人民共和国森林法》、国务院《植物检疫条例》《森林病虫害防治条例》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。同时将加强防治、保护黄山市松林资源、维护自然生态安全列为目标。 -/
def pineOrdinancePurposesCheck (prevention pineResources ecology : Bool) : Bool := prevention && pineResources && ecology

theorem pineOrdinancePurposes : pineOrdinancePurposesCheck true true true = true := rfl

example : pineOrdinancePurposesCheck true true true = true := rfl
example : pineOrdinancePurposesCheck true false true = false := rfl

/- 原文
第三条　本条例所称松材线虫病，是指因松材线虫侵入感染松树而造成的一种毁灭性松树病害。
松材线虫病发生区，是指以县级行政区域为单位，经法定程序确认有松材线虫病疫情，但未经法定程序公布的松材线虫病发生区域。
重点预防区，是指县级以上人民政府根据松材线虫病防控需要，划定并公布的重点防控区域。
松科植物及其制品，是指可感染松材线虫病或被媒介昆虫寄生的树木及其制品，但不含经高温、高压等工艺处理的纤维板、胶合板、刨花板和木炭等。
-/

/- 重点预防区的行政要件。重点预防区由县级以上人民政府根据需要划定并公布。 -/
def keyZoneDesignationCheck (countyOrHigher need designated published : Bool) : Bool := countyOrHigher && need && designated && published

theorem keyZoneDesignation : keyZoneDesignationCheck true true true true = true := rfl

example : keyZoneDesignationCheck true true true true = true := rfl
example : keyZoneDesignationCheck true true true false = false := rfl

/- 原文
第五条　松材线虫病防治工作实行林长制。在松材线虫病防治工作中，林长应当落实防控责任，协调解决工作中的重大问题。
市人民政府负责组织领导全市松材线虫病防治工作，设立松材线虫病防治专项资金，协调跨县级行政区域松材线虫病疫情处置、联防联治，保障松材线虫病防治。
专项资金的使用办法由市人民政府制定。
-/

/- 专项资金职责。市政府设立专项资金，并制定专项资金使用办法。 -/
def municipalFundDutiesCheck (municipal established usageRules : Bool) : Bool := municipal && established && usageRules

theorem municipalFundDuties : municipalFundDutiesCheck true true true = true := rfl

example : municipalFundDutiesCheck true true true = true := rfl
example : municipalFundDutiesCheck true true false = false := rfl

/- 原文
第六条　县级以上人民政府履行下列松材线虫病防治职责：
（一）根据松材线虫病防控需要划定并公布重点预防区；
（二）组织开展疫情监测和春秋专项普查；
（三）发生松材线虫病疫情时，决定启动应急预案，施行紧急除治措施；
（四）适时组织松科植物及其制品检疫检查活动；
（五）将松材线虫病防治所需经费纳入本级财政预算。
县级以上人民政府、黄山风景区管委会、黄山经济开发区管委会设立的松材线虫病防治指挥机构承担具体的组织、指挥、协调、督促工作。
-/

/- 财政预算职责。县级以上人民政府将防治经费纳入本级财政预算。 -/
def preventionBudgetDutyCheck (countyOrHigher inBudget ownLevel : Bool) : Bool := countyOrHigher && inBudget && ownLevel

theorem preventionBudgetDuty : preventionBudgetDutyCheck true true true = true := rfl

example : preventionBudgetDutyCheck true true true = true := rfl
example : preventionBudgetDutyCheck true true false = false := rfl

/- 原文
第七条　县级以上林业行政主管部门，黄山风景区管委会、黄山经济开发区管委会园林主管部门负责下列松材线虫病防治工作：
（一）负责本行政区域内松材线虫病防治工作；
（二）负责疫情监测和专项普查方案的实施，并向本级人民政府和上一级林业行政主管部门报告监测普查情况；
（三）制订松材线虫病防治应急预案，报本级人民政府批准，按照应急预案的要求，储备防治物资，组建应急队伍，开展防治技能培训和应急演练；
（四）建立健全松材线虫病监测预警体系，加强松材线虫病防治基础设施建设；
（五）根据监测普查结果，编制年度松材线虫病防治方案，并报本级人民政府和上一级防治指挥机构批准后组织实施；
（六）落实防治指挥机构部署，开展松科植物及其制品检疫检查；
（七）负责社会化防治组织的监管和业务指导。
县级以上林业行政主管部门所属的林业有害生物防治检疫机构（以下简称林检机构）负责松材线虫病疫情监测预警、检验检疫以及相关技术服务、业务培训等工作。
-/

/- 年度方案批准。年度方案须报本级政府和上一级防治指挥机构批准后组织实施。 -/
def annualPlanApprovalCheck (ownGovernment priorCommand priorToImplementation : Bool) : Bool := ownGovernment && priorCommand && priorToImplementation

theorem annualPlanApproval : annualPlanApprovalCheck true true true = true := rfl

example : annualPlanApprovalCheck true true true = true := rfl
example : annualPlanApprovalCheck true false true = false := rfl

/- 原文
第十条　鼓励和支持公民、法人以及其他组织参与松材线虫病防治工作。对发现并及时报告疫情或者为松材线虫病防治做出显著贡献的单位和个人，按照国家有关规定给予表彰和奖励。
-/

/- 表彰奖励条件。发现并及时报告或作出显著贡献的单位和个人按国家有关规定获表彰奖励。 -/
def recognitionCriteriaCheck (eligibleEntity discovered timelyReport significantContribution : Bool) : Bool := eligibleEntity && ((discovered && timelyReport) || significantContribution)

theorem recognitionCriteria : recognitionCriteriaCheck true true true false = true := rfl

example : recognitionCriteriaCheck true true true false = true := rfl
example : recognitionCriteriaCheck true true false false = false := rfl

/- 原文
第十三条　松材线虫病疫情信息由国家指定的机关或者单位进行发布，其他任何单位和个人不得伪造或者发布虚假松材线虫病疫情信息。
-/

/- 信息发布主体。疫情信息发布权限归国家指定机关或者单位。 -/
def publicationAuthorityCheck (organOrUnit nationallyDesignated : Bool) : Bool := organOrUnit && nationallyDesignated

theorem publicationAuthority : publicationAuthorityCheck true true = true := rfl

example : publicationAuthorityCheck true true = true := rfl
example : publicationAuthorityCheck true false = false := rfl

/- 原文
第十四条　禁止将松材线虫病疫区、发生区的松科植物及其制品调往未发生松材线虫病疫情的区域。
禁止将松科植物及其制品调入重点预防区。
禁止在每年的4月1日至10月31日期间，将松科植物及其制品运经重点预防区。
禁止任何单位和个人在重点预防区内非法加工、经营松科植物及其制品。
-/

/- 重点预防区调入限制。所列松科植物及其制品不得调入重点预防区。 -/
def restrictedZoneInboundCheck (coveredGoods inbound keyZone : Bool) : Bool := coveredGoods && inbound && keyZone

theorem restrictedZoneInbound : restrictedZoneInboundCheck true true true = true := rfl

example : restrictedZoneInboundCheck true true true = true := rfl
example : restrictedZoneInboundCheck true false true = false := rfl

/- 原文
第十五条　任何单位和个人需要调入松科植物及其制品的，调入单位或者个人应当向县级以上林检机构申报，经审查后，提出检疫管理意见，向调出地森防检疫机构提出《检疫要求书》。
对经复检发现带有松材线虫或者松褐天牛的松科植物及其制品，由县级以上林检机构负责监督除害处理，其损失和费用由调入单位和个人承担。
-/

/- 调入申报程序。调入单位或个人向县级以上林检机构申报，经审查提出检疫管理意见，再向调出地机构提出检疫要求书。 -/
def inboundFilingProcessCheck (filingCountyOrHigher reviewOpinion requestToOrigin : Bool) : Bool := filingCountyOrHigher && reviewOpinion && requestToOrigin

theorem inboundFilingProcess : inboundFilingProcessCheck true true true = true := rfl

example : inboundFilingProcessCheck true true true = true := rfl
example : inboundFilingProcessCheck true false true = false := rfl

end LocalLaw.«安徽省».«黄山市».«黄山市松材线虫病防治条例»
