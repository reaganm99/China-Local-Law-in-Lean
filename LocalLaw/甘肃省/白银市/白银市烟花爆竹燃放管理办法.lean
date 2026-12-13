import Std

/- 《白银市烟花爆竹燃放管理办法》
白银市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市烟花爆竹燃放管理办法»

/- 原文
第一条　为了加强烟花爆竹燃放管理，防治大气污染和噪声污染，保障生态环境安全与公共安全，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本办法。
-/

/- 立法目的中的污染防治。污染防治同时涵盖大气污染和噪声污染 -/
def pollutionPurpose (airPollutionAddressed noisePollutionAddressed : Bool) : Bool :=
  airPollutionAddressed && noisePollutionAddressed

theorem pollutionPurposeApplied (noisePollutionAddressed : Bool) :
    pollutionPurpose true noisePollutionAddressed = noisePollutionAddressed := by
  rfl

example : pollutionPurpose true true = true := by decide
example : pollutionPurpose false true = false := by decide

/- 原文
第二条　本市城区规划区范围内烟花爆竹的燃放管理，适用本办法。
-/

/- 地域及事项适用范围。城区规划区内的燃放管理适用本办法 -/
def applies (inUrbanPlanningArea isDischargeManagement : Bool) : Bool :=
  inUrbanPlanningArea && isDischargeManagement

theorem appliesApplied (isDischargeManagement : Bool) :
    applies true isDischargeManagement = isDischargeManagement := by
  rfl

example : applies true true = true := by decide
example : applies false true = false := by decide

/- 原文
第三条　本办法所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
-/

/- 烟花爆竹制品。是烟花爆竹制品即纳入定义，另设生产用品纳入分支 -/
def withinDefinition (isFireworksProduct isCoveredProductionSupply : Bool) : Bool :=
  isFireworksProduct || isCoveredProductionSupply

theorem withinDefinitionApplied (isCoveredProductionSupply : Bool) :
    withinDefinition false isCoveredProductionSupply = isCoveredProductionSupply := by
  rfl

example : withinDefinition true false = true := by decide
example : withinDefinition false false = false := by decide

/- 原文
第四条　烟花爆竹燃放应当遵循政府主导、分级管理、安全环保、移风易俗、文明节俭的原则。
-/

/- 管理组织原则。管理工作同时遵循政府主导和分级管理 -/
def organizationPrinciples (governmentLed managedByLevel : Bool) : Bool :=
  governmentLed && managedByLevel

theorem organizationPrinciplesApplied (managedByLevel : Bool) :
    organizationPrinciples true managedByLevel = managedByLevel := by
  rfl

example : organizationPrinciples true true = true := by decide
example : organizationPrinciples false true = false := by decide

/- 原文
第八条　市、县（区）人民政府可以根据本行政区域的实际情况，依法确定、变更或者调整禁止燃放烟花爆竹的时段和区域，设置禁止燃放标志，并及时向社会公布。
下列区域和场所全时段禁止燃放烟花爆竹：
（一）重要军事设施区、饮用水水源保护区、风景名胜区、文物保护单位；
（二）车站、码头等交通枢纽及铁路、公路线路安全保护区；
（三）加油（气）站、液化气供应站（点）、油库、仓库、输油（气）管道等禁火区或者其他生产、经营、储存易燃易爆危险物品安全保护区；
（四）输变电设施、架空线路安全保护区；
（五）林地、公共绿地、草原、湿地、自然保护地等区域；
（六）图书馆、档案馆、博物馆、美术馆、展览馆、纪念馆、学校、医院及敬（养）老机构所在区；
（七）党政机关、企业事业单位工作区；
（八）城市主次干道、立交桥、人行天桥、地下通道及地下综合管廊；
（九）公园、商场、集贸市场、公共娱乐场所等人群密集场所；
（十）法律、法规规定禁止燃放烟花爆竹的其他区域和场所。
-/

/- 禁燃范围调整的公示。依法调整后应设置标志并及时向社会公布 -/
def publicationDutiesMet (signsPosted promptlyPublished : Bool) : Bool :=
  signsPosted && promptlyPublished

theorem publicationDutiesMetApplied (promptlyPublished : Bool) :
    publicationDutiesMet true promptlyPublished = promptlyPublished := by
  rfl

example : publicationDutiesMet true true = true := by decide
example : publicationDutiesMet false true = false := by decide

/- 原文
第十条　禁止在城市市区布设烟花爆竹批发场所。城市市区的烟花爆竹零售网点，应当按照严格控制的原则合理布设。
-/

/- 城区批发布点。批发场所位于城市市区的布设受禁止 -/
def wholesalePlacementProhibited (inUrbanDistrict isWholesaleSite : Bool) : Bool :=
  inUrbanDistrict && isWholesaleSite

theorem wholesalePlacementProhibitedApplied (isWholesaleSite : Bool) :
    wholesalePlacementProhibited true isWholesaleSite = isWholesaleSite := by
  rfl

example : wholesalePlacementProhibited true true = true := by decide
example : wholesalePlacementProhibited false true = false := by decide

/- 原文
第十二条　燃放单位和个人应当从具有《烟花爆竹经营（零售）许可证》的销售点购买烟花爆竹，燃放烟花爆竹时应当按照燃放说明正确、安全操作，并遵守下列规定：
（一）不得采取可能危害公共安全、人身和财产安全的方式燃放烟花爆竹；
（二）不得妨碍行人、车辆安全通行或影响交通秩序；
（三）不得向行人、人群、车辆、建筑物、窨井、投掷或放置点燃的烟花爆竹；
（四）不得在公共走廊、楼道、屋顶、阳台、窗口燃放或者向外抛掷烟花爆竹；
（五）无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他完全民事行为能力人陪同；
（六）不得采取违反法律、法规规定的其他燃放方式。
-/

/- 零售许可证和购买渠道。燃放单位和个人的购买点应持有零售许可证 -/
def licensedSellerRequirementMet (boughtAtSalesPoint hasRetailLicence : Bool) : Bool :=
  boughtAtSalesPoint && hasRetailLicence

theorem licensedSellerRequirementMetApplied (hasRetailLicence : Bool) :
    licensedSellerRequirementMet true hasRetailLicence = hasRetailLicence := by
  rfl

example : licensedSellerRequirementMet true true = true := by decide
example : licensedSellerRequirementMet false true = false := by decide

/- 原文
第十三条　从事婚庆、殡仪等服务的单位或者个人，不得在禁止燃放烟花爆竹的时段和区域内提供燃放烟花爆竹服务。
-/

/- 婚庆殡仪等服务。处于适用禁燃时空条件的婚庆殡仪等燃放服务受禁止 -/
def serviceProhibited (withinApplicableBan isCoveredDischargeService : Bool) : Bool :=
  withinApplicableBan && isCoveredDischargeService

theorem serviceProhibitedApplied (isCoveredDischargeService : Bool) :
    serviceProhibited true isCoveredDischargeService = isCoveredDischargeService := by
  rfl

example : serviceProhibited true true = true := by decide
example : serviceProhibited false true = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹的时段和区域内，承办宴席服务的饭店、酒店、宾馆或楼盘销售、车辆展销等经营者，应当以书面方式提前告知消费者不得违法燃放烟花爆竹，并对宴席等活动中违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安部门报告。
-/

/- 经营者提前告知。禁燃条件下，条文所列经营者须提前书面告知 -/
def consumerNoticeRequired (withinApplicableBan isCoveredOperator : Bool) : Bool :=
  withinApplicableBan && isCoveredOperator

theorem consumerNoticeRequiredApplied (isCoveredOperator : Bool) :
    consumerNoticeRequired true isCoveredOperator = isCoveredOperator := by
  rfl

example : consumerNoticeRequired true true = true := by decide
example : consumerNoticeRequired false true = false := by decide

/- 原文
第十五条　在禁止燃放烟花爆竹的时段和区域内，宗教活动场所的管理人员应当做好相关人员不得违法燃放烟花爆竹的提醒、劝导和监督工作。
-/

/- 宗教场所管理人员。禁燃条件下，宗教活动场所管理人员承担提醒劝导监督义务 -/
def venueDutiesRequired (withinApplicableBan isReligiousVenueManager : Bool) : Bool :=
  withinApplicableBan && isReligiousVenueManager

theorem venueDutiesRequiredApplied (isReligiousVenueManager : Bool) :
    venueDutiesRequired true isReligiousVenueManager = isReligiousVenueManager := by
  rfl

example : venueDutiesRequired true true = true := by decide
example : venueDutiesRequired false true = false := by decide

/- 原文
第十六条　在禁止燃放烟花爆竹的时段和区域内，物业服务人应当对其物业管理区域内违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安部门报告。
-/

/- 物业服务人报告义务。禁燃条件下，管理区域内违法燃放经劝阻无效须及时报告 -/
def propertyReportRequired (illegalDischargeInManagedAreaDuringBan dissuasionFailed : Bool) : Bool :=
  illegalDischargeInManagedAreaDuringBan && dissuasionFailed

theorem propertyReportRequiredApplied (dissuasionFailed : Bool) :
    propertyReportRequired true dissuasionFailed = dissuasionFailed := by
  rfl

example : propertyReportRequired true true = true := by decide
example : propertyReportRequired false true = false := by decide

/- 原文
第十七条　违反本《办法》规定，在禁止燃放的时段和区域内燃放烟花爆竹的，由市、县（区）公安部门依法予以处罚。
-/

/- 公安处罚条件。违反本办法并在禁止燃放的时空条件下燃放，由市或县区公安部门依法处罚 -/
def policePenaltyApplies (violatesMeasures dischargedWithinBan : Bool) : Bool :=
  violatesMeasures && dischargedWithinBan

theorem policePenaltyAppliesApplied (dischargedWithinBan : Bool) :
    policePenaltyApplies true dischargedWithinBan = dischargedWithinBan := by
  rfl

example : policePenaltyApplies true true = true := by decide
example : policePenaltyApplies false true = false := by decide

/- 原文
第二十条　法律、法规对烟花爆竹燃放管理另有规定的，从其规定。
-/

/- 另有规定时的规则选择。法律或者法规另有规定即适用其规定 -/
def otherRuleControls (lawProvidesOtherwise regulationProvidesOtherwise : Bool) : Bool :=
  lawProvidesOtherwise || regulationProvidesOtherwise

theorem otherRuleControlsApplied (regulationProvidesOtherwise : Bool) :
    otherRuleControls false regulationProvidesOtherwise = regulationProvidesOtherwise := by
  rfl

example : otherRuleControls true false = true := by decide
example : otherRuleControls false false = false := by decide

end LocalLaw.«甘肃省».«白银市».«白银市烟花爆竹燃放管理办法»
