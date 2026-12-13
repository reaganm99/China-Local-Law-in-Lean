import Std

/- 《聊城市禁止燃放烟花爆竹条例》
聊城市人民代表大会常务委员会 · 索引公布日 2018-12-04，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市禁止燃放烟花爆竹条例»

/- 原文
第一条　为了保障公共安全和人身、财产安全，改善大气环境质量，控制噪声污染，推进现代城市文明建设，根据《中华人民共和国环境保护法》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 环境立法目的。改善大气环境质量与控制噪声污染均属立法目的 -/
def airNoisePurposes (airQuality noiseControl : Bool) : Bool := airQuality && noiseControl

theorem airNoisePurposesApplies : airNoisePurposes true true = true := by decide

example : airNoisePurposes true true = true := by decide
example : airNoisePurposes false true = false := by decide

/- 原文
第三条　市、县（市、区）人民政府负责对禁止燃放烟花爆竹工作的组织领导，建立禁止燃放烟花爆竹工作联席会议制度，综合协调相关重大事项。
乡镇人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理工作范围，负责宣传引导和督促本辖区单位和个人遵守本条例，做好禁止燃放烟花爆竹的有关工作。
社区居民委员会、村民委员会应当配合做好禁止燃放烟花爆竹的有关工作。
-/

/- 联席会议机制。市县级政府建立工作联席会议机制并协调重大事项 -/
def jointMeetingResponsibilities (jointMeeting majorMatterCoordination : Bool) : Bool := jointMeeting && majorMatterCoordination

theorem jointMeetingResponsibilitiesApplies : jointMeetingResponsibilities true true = true := by decide

example : jointMeetingResponsibilities true true = true := by decide
example : jointMeetingResponsibilities true false = false := by decide

/- 原文
第五条　市、县（市、区）城市建成区禁止燃放烟花爆竹。城市建成区的范围由市、县（市）人民政府划定并公布。
-/

/- 区域划定公布。城市建成区范围由市、县或县级市政府划定并公布 -/
def builtAreaPublication (authorizedGovernment delimited published : Bool) : Bool := authorizedGovernment && delimited && published

theorem builtAreaPublicationApplies : builtAreaPublication true true true = true := by decide

example : builtAreaPublication true true true = true := by decide
example : builtAreaPublication true true false = false := by decide

/- 原文
第六条　本条例第五条规定区域之外的下列场所，禁止燃放烟花爆竹：
（一）机关办公场所；
（二）文物保护单位；
（三）车站、机场、码头等交通枢纽，高速公路、高架路、立交桥以及铁路线路安全保护区；
（四）易燃易爆危险物品生产、经营、储存场所；
（五）输变电设施安全保护区；
（六）医疗机构、幼儿园、学校、福利院、敬老院；
（七）重点防火区，大中型水库管理区，重要农业生产设施；
（八）商场、集贸市场、风景名胜区、公园、室内公共娱乐场所、公共文化设施、宗教活动场所；
（九）高层建筑物、地下建筑物、在建高层建筑物施工现场。
前款所列场所，市、县（市、区）人民政府应当组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。
-/

/- 统一警示标识。市县级政府对第五条区域外的第六条所列场所组织设置统一警示标识 -/
def listedSiteSigns (outsideBuiltArea listedSite : Bool) : Bool := outsideBuiltArea && listedSite

theorem listedSiteSignsApplies : listedSiteSigns true true = true := by decide

example : listedSiteSigns true true = true := by decide
example : listedSiteSigns true false = false := by decide

/- 原文
第七条　市、县（市、区）人民政府根据需要可以划定其他禁止燃放烟花爆竹的区域和场所，并向社会公布。
-/

/- 扩展区域划定程序。市县级政府可按需要划定其他禁放区域或场所，并向社会公布 -/
def additionalAreaPublication (competentGovernment needed delimited published : Bool) : Bool := competentGovernment && needed && delimited && published

theorem additionalAreaPublicationApplies : additionalAreaPublication true true true true = true := by decide

example : additionalAreaPublication true true true true = true := by decide
example : additionalAreaPublication true true true false = false := by decide

/- 原文
第九条　本条例第五条、第六条、第七条所列的区域、场所，不得销售（储存）烟花爆竹。
-/

/- 禁售禁储范围。第五至第七条列明的区域和场所适用销售和储存禁止 -/
def salesStorageProhibition (articleFive articleSix articleSeven : Bool) : Bool := articleFive || articleSix || articleSeven

theorem salesStorageProhibitionApplies : salesStorageProhibition false true false = true := by decide

example : salesStorageProhibition false true false = true := by decide
example : salesStorageProhibition false false false = false := by decide

/- 原文
第十条　重大节日和重要庆祝、庆典活动，确需举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当向市公安机关提出申请，经市公安机关审核，报市人民政府发布通告后，在指定的时间、地点施放。
-/

/- 活动申报程序。主办方申请、市公安机关审核并报市政府发布通告 -/
def eventNotificationProcedure (submitted municipalReview governmentNotice : Bool) : Bool := submitted && municipalReview && governmentNotice

theorem eventNotificationProcedureApplies : eventNotificationProcedure true true true = true := by decide

example : eventNotificationProcedure true true true = true := by decide
example : eventNotificationProcedure true true false = false := by decide

/- 原文
第十一条　在禁止燃放烟花爆竹的区域，从事庆典、婚庆、殡仪服务的单位和承接婚庆事宜的酒店、宾馆不得提供燃放烟花爆竹的相关服务。
-/

/- 服务限制。在禁放区域，庆典婚庆殡仪服务单位及承接婚庆事宜的酒店宾馆不得提供燃放相关服务 -/
def eventServiceRestriction (restrictedArea coveredProvider relatedService : Bool) : Bool := restrictedArea && coveredProvider && relatedService

theorem eventServiceRestrictionApplies : eventServiceRestriction true true true = true := by decide

example : eventServiceRestriction true true true = true := by decide
example : eventServiceRestriction true false true = false := by decide

/- 原文
第十五条　违反本条例第九条规定，在禁止燃放烟花爆竹区域销售（储存）烟花爆竹的，由安全生产监督管理部门依据《烟花爆竹安全管理条例》等法律、法规予以处理。
-/

/- 行政处理机关。禁放区域销售或储存烟花爆竹违反第九条的由安全生产监督管理部门处理 -/
def salesStorageEnforcement (restrictedArea salesOrStorage : Bool) : Bool := restrictedArea && salesOrStorage

theorem salesStorageEnforcementApplies : salesStorageEnforcement true true = true := by decide

example : salesStorageEnforcement true true = true := by decide
example : salesStorageEnforcement false true = false := by decide

/- 原文
第十八条　燃放烟花爆竹引起火灾的，由消防主管部门依照《中华人民共和国消防法》等法律、法规予以处理。
-/

/- 火灾处理机关。燃放烟花爆竹引起火灾的由消防主管部门依法处理 -/
def fireAuthorityReferral (discharge causedFire : Bool) : Bool := discharge && causedFire

theorem fireAuthorityReferralApplies : fireAuthorityReferral true true = true := by decide

example : fireAuthorityReferral true true = true := by decide
example : fireAuthorityReferral true false = false := by decide

/- 原文
第二十一条　市属开发区管理委员会按照市人民政府授权的管理范围，履行本条例规定的禁止燃放烟花爆竹责任。
-/

/- 开发区授权职责。市属开发区管理委员会在市政府授权管理范围内履行条例规定职责 -/
def developmentZoneResponsibility (municipalDevelopmentZone withinDelegation : Bool) : Bool := municipalDevelopmentZone && withinDelegation

theorem developmentZoneResponsibilityApplies : developmentZoneResponsibility true true = true := by decide

example : developmentZoneResponsibility true true = true := by decide
example : developmentZoneResponsibility true false = false := by decide

/- 原文
第二十二条　本条例所涉及部门职责，国家机构改革后有变化的，按改革后确定的部门职责执行。
-/

/- 改革后的职责依据。机构改革导致部门职责变化时按改革后确定的职责执行 -/
def reformedDutyAssignment (nationalReform dutyChanged : Bool) : Bool := nationalReform && dutyChanged

theorem reformedDutyAssignmentApplies : reformedDutyAssignment true true = true := by decide

example : reformedDutyAssignment true true = true := by decide
example : reformedDutyAssignment true false = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市禁止燃放烟花爆竹条例»
