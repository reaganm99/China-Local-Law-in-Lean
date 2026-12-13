import Std

/- 《淄博市禁止燃放烟花爆竹规定》
淄博市人民代表大会常务委员会 · 索引公布日 2021-01-29，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市禁止燃放烟花爆竹规定»

/- 原文
第三条　市、区县人民政府应当加强禁止燃放烟花爆竹工作的组织领导，建立工作协调机制，统筹协调禁止燃放烟花爆竹的重大事项。
镇人民政府和街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治理，加强组织协调和指导监督。
居民委员会、村民委员会应当配合有关部门做好禁止燃放烟花爆竹的相关工作。
-/

/- 区县和市政府的工作职责。市、区县政府应加强组织领导、建立协调机制并统筹重大事项。 -/
def meetsFireworksCoordinationDuties (leadership coordinationMechanism majorIssueCoordination : Bool) : Bool := leadership && coordinationMechanism && majorIssueCoordination
theorem meetsFireworksCoordinationDutiesConditions (leadership coordinationMechanism majorIssueCoordination : Bool) :
    meetsFireworksCoordinationDuties leadership coordinationMechanism majorIssueCoordination = (leadership && coordinationMechanism && majorIssueCoordination) := rfl
example : meetsFireworksCoordinationDuties true true true = true := by decide
example : meetsFireworksCoordinationDuties true false true = false := by decide

/- 原文
第六条　有关部门在办理市场主体登记、婚姻登记、户籍登记、不动产登记等业务时，应当通过设立宣传牌或者发放宣传材料等形式，宣传禁止燃放烟花爆竹的规定。
-/

/- 有关部门登记宣传义务。有关部门办理市场主体、婚姻、户籍、不动产登记等业务时，应宣传禁放规定。 -/
def registrationPublicityRequired (relevantAgency registrationBusiness : Bool) : Bool := relevantAgency && registrationBusiness
theorem registrationPublicityRequiredConditions (relevantAgency registrationBusiness : Bool) :
    registrationPublicityRequired relevantAgency registrationBusiness = (relevantAgency && registrationBusiness) := rfl
example : registrationPublicityRequired true true = true := by decide
example : registrationPublicityRequired false true = false := by decide

/- 原文
第七条　鼓励志愿者组织和志愿者开展禁止燃放烟花爆竹志愿服务活动。
-/

/- 志愿服务鼓励。鼓励志愿者组织和志愿者开展禁放志愿服务活动。 -/
def encouragedNoFireworksVolunteerWork (volunteerOrganizationOrPerson noFireworksVolunteerService : Bool) : Bool := volunteerOrganizationOrPerson && noFireworksVolunteerService
theorem encouragedNoFireworksVolunteerWorkConditions (volunteerOrganizationOrPerson noFireworksVolunteerService : Bool) :
    encouragedNoFireworksVolunteerWork volunteerOrganizationOrPerson noFireworksVolunteerService = (volunteerOrganizationOrPerson && noFireworksVolunteerService) := rfl
example : encouragedNoFireworksVolunteerWork true true = true := by decide
example : encouragedNoFireworksVolunteerWork true false = false := by decide

/- 原文
第八条　区县城市建成区禁止燃放烟花爆竹，城市建成区范围由区县人民政府划定。区县人民政府可以根据实际需要划定其他禁止燃放烟花爆竹的区域。禁止燃放烟花爆竹的区域，区县人民政府应当向社会公布。
在禁止燃放烟花爆竹的区域外，区县人民政府可以根据实际情况确定限制燃放烟花爆竹的时间、地点和种类，并向社会公布。
-/

/- 区县禁放区域公布。区县政府应公布其划定的城市建成区禁放区域和其他禁放区域。 -/
def mustPublishFireworksBanArea (designatedBuiltUpArea otherDesignatedBanArea : Bool) : Bool := designatedBuiltUpArea || otherDesignatedBanArea
theorem mustPublishFireworksBanAreaConditions (designatedBuiltUpArea otherDesignatedBanArea : Bool) :
    mustPublishFireworksBanArea designatedBuiltUpArea otherDesignatedBanArea = (designatedBuiltUpArea || otherDesignatedBanArea) := rfl
example : mustPublishFireworksBanArea false true = true := by decide
example : mustPublishFireworksBanArea false false = false := by decide

/- 原文
第九条　禁止燃放烟花爆竹区域以外的下列场所一并禁止燃放烟花爆竹：
（一）重要物资仓库、重要军事设施周围；
（二）加油（气）站，液化气储存库、供应站（点），油库，输油输气管线，以及其他生产、经营、储存易燃易爆物品场所的安全保护区；
（三）高压电线、变电所、变压器等输变电设施的安全保护区；
（四）车站、码头、机场等交通枢纽，高速公路、隧道、立交桥以及铁路线路安全保护区；
（五）机关、学校以及医疗、养老、托幼机构等场所；
（六）公园、商场、超市、专业市场、集贸市场、影剧院、停车场、体育场馆等公共场所；
（七）多（高）层建筑物楼顶、走廊、楼道、阳台、窗口、地下空间以及施工现场；
（八）林地、绿地、苗圃等禁止烟火的区域；
（九）殡仪馆、公墓等殡葬场所；
（十）文物保护单位、宗教活动场所；
（十一）大中型水库的管理范围；
（十二）区县人民政府规定的禁止燃放烟花爆竹的其他场所。
-/

/- 区县确定的其他禁放场所。即使位于禁放区域外，区县政府规定的其他禁放场所也禁止燃放。 -/
def outsideAreaVenueBan (outsideDesignatedBanArea countyDesignatedVenue : Bool) : Bool := outsideDesignatedBanArea && countyDesignatedVenue
theorem outsideAreaVenueBanConditions (outsideDesignatedBanArea countyDesignatedVenue : Bool) :
    outsideAreaVenueBan outsideDesignatedBanArea countyDesignatedVenue = (outsideDesignatedBanArea && countyDesignatedVenue) := rfl
example : outsideAreaVenueBan true true = true := by decide
example : outsideAreaVenueBan true false = false := by decide

/- 原文
第十条　本市行政区域内，下列时间全域禁止燃放烟花爆竹、举办焰火晚会以及其他焰火燃放活动：
（一）市人民政府发布的重污染天气应急响应期间；
（二）中考、高考期间；
（三）国家公祭日、哀悼日、烈士纪念日等；
（四）法律、法规规定的其他时间。
-/

/- 全域禁放时间。重污染天气应急响应、中考高考、法定纪念时间及其他法定时间触发全域禁放。 -/
def citywideFireworksBanTime (pollutionResponse publicEntranceExam memorialTime otherStatutoryTime : Bool) : Bool := pollutionResponse || publicEntranceExam || memorialTime || otherStatutoryTime
theorem citywideFireworksBanTimeConditions (pollutionResponse publicEntranceExam memorialTime otherStatutoryTime : Bool) :
    citywideFireworksBanTime pollutionResponse publicEntranceExam memorialTime otherStatutoryTime = (pollutionResponse || publicEntranceExam || memorialTime || otherStatutoryTime) := rfl
example : citywideFireworksBanTime false true false false = true := by decide
example : citywideFireworksBanTime false false false false = false := by decide

/- 原文
第十二条　本市行政区域内，禁止生产、制作烟花爆竹。
-/

/- 生产制作禁令。本市行政区域内禁止生产、制作烟花爆竹。 -/
def fireworksProductionProhibited (insideMunicipality producesFireworks : Bool) : Bool := insideMunicipality && producesFireworks
theorem fireworksProductionProhibitedConditions (insideMunicipality producesFireworks : Bool) :
    fireworksProductionProhibited insideMunicipality producesFireworks = (insideMunicipality && producesFireworks) := rfl
example : fireworksProductionProhibited true true = true := by decide
example : fireworksProductionProhibited true false = false := by decide

/- 原文
第十三条　在禁止燃放烟花爆竹的区域和场所内，任何单位和个人不得销售烟花爆竹。
-/

/- 禁放区域和场所销售禁令。在禁放区域或禁放场所销售烟花爆竹属于本条禁止行为。 -/
def fireworksSaleProhibited (sellsFireworks insideBanArea insideBanVenue : Bool) : Bool := sellsFireworks && (insideBanArea || insideBanVenue)
theorem fireworksSaleProhibitedConditions (sellsFireworks insideBanArea insideBanVenue : Bool) :
    fireworksSaleProhibited sellsFireworks insideBanArea insideBanVenue = (sellsFireworks && (insideBanArea || insideBanVenue)) := rfl
example : fireworksSaleProhibited true false true = true := by decide
example : fireworksSaleProhibited true false false = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹的区域内，从事庆典、婚庆、殡仪服务的经营者和承接婚庆事宜的酒店、宾馆应当告知服务对象禁止燃放烟花爆竹的相关规定，不得为其提供燃放烟花爆竹相关服务；对服务对象燃放烟花爆竹的行为，应当予以劝阻，对不听劝阻的应当及时向公安机关报告，公安机关应当依法查处。
-/

/- 服务经营者的告知义务。在禁放区域内，从事庆典、婚庆、殡仪服务或承接婚庆的酒店宾馆应向服务对象告知禁放规定。 -/
def mustNotifyCustomersOfFireworksBan (insideBanArea coveredServiceProvider : Bool) : Bool := insideBanArea && coveredServiceProvider
theorem mustNotifyCustomersOfFireworksBanConditions (insideBanArea coveredServiceProvider : Bool) :
    mustNotifyCustomersOfFireworksBan insideBanArea coveredServiceProvider = (insideBanArea && coveredServiceProvider) := rfl
example : mustNotifyCustomersOfFireworksBan true true = true := by decide
example : mustNotifyCustomersOfFireworksBan false true = false := by decide

/- 原文
第十六条　在禁止燃放烟花爆竹的区域内，居民委员会、村民委员会、物业服务人发现违法销售、燃放烟花爆竹的，应当及时采取合理措施制止，向公安机关、应急管理部门或者市场监管部门报告，并协助处理。
-/

/- 有关基层主体报告义务。在禁放区域内，居委会、村委会或物业服务人发现违法销售或燃放，应及时向有关主管机关报告。 -/
def mustReportFireworksViolation (insideBanArea coveredLocalActor illegalSaleOrDischargeFound : Bool) : Bool := insideBanArea && coveredLocalActor && illegalSaleOrDischargeFound
theorem mustReportFireworksViolationConditions (insideBanArea coveredLocalActor illegalSaleOrDischargeFound : Bool) :
    mustReportFireworksViolation insideBanArea coveredLocalActor illegalSaleOrDischargeFound = (insideBanArea && coveredLocalActor && illegalSaleOrDischargeFound) := rfl
example : mustReportFireworksViolation true true true = true := by decide
example : mustReportFireworksViolation true true false = false := by decide

/- 原文
第十八条　鼓励烟花爆竹持有人将尚未燃放的烟花爆竹就近上交公安派出所。
对收交和依法没收的烟花爆竹，公安机关应当依法组织销毁、处置。
-/

/- 鼓励交存未燃放烟花爆竹。鼓励持有人就近向公安派出所上交尚未燃放的烟花爆竹。 -/
def encouragedToSurrenderFireworks (fireworksHolder unusedFireworks : Bool) : Bool := fireworksHolder && unusedFireworks
theorem encouragedToSurrenderFireworksConditions (fireworksHolder unusedFireworks : Bool) :
    encouragedToSurrenderFireworks fireworksHolder unusedFireworks = (fireworksHolder && unusedFireworks) := rfl
example : encouragedToSurrenderFireworks true true = true := by decide
example : encouragedToSurrenderFireworks true false = false := by decide

/- 原文
第二十三条　违反本规定第十三条规定，在禁止燃放烟花爆竹的区域和场所内销售烟花爆竹的，由应急管理部门依据《烟花爆竹安全管理条例》等法律、法规予以处理。
-/

/- 违法销售处理机关。禁放区域或场所内销售烟花爆竹的，由应急管理部门依法处理。 -/
def emergencyManagementHandlesSale (sellsFireworks inBanArea inBanVenue : Bool) : Bool := sellsFireworks && (inBanArea || inBanVenue)
theorem emergencyManagementHandlesSaleConditions (sellsFireworks inBanArea inBanVenue : Bool) :
    emergencyManagementHandlesSale sellsFireworks inBanArea inBanVenue = (sellsFireworks && (inBanArea || inBanVenue)) := rfl
example : emergencyManagementHandlesSale true true false = true := by decide
example : emergencyManagementHandlesSale false true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市禁止燃放烟花爆竹规定»
