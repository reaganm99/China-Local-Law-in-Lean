import Std

/- 《兰州市公共场所控制吸烟条例》
兰州市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2021-12-02
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市公共场所控制吸烟条例»

/- 原文
第二条　本市行政区域内公共场所控制吸烟工作(以下简称"控烟工作")，适用本条例。
-/

/- 适用范围为本市行政区域内公共场所控烟工作。适用范围为本市行政区域内公共场所控烟工作 -/
def withinSmokingControlScope (inCity publicPlace smokingControl : Bool) : Bool := inCity && publicPlace && smokingControl
theorem withinSmokingControlScopeExamples : withinSmokingControlScope true true true = true ∧ withinSmokingControlScope false true true = false := by decide
example : withinSmokingControlScope true true true = true := by decide
example : withinSmokingControlScope false true true = false := by decide

/- 原文
第三条　本市控烟工作遵循政府主导、部门监管、场所负责、公众参与的原则。
-/

/- 控烟四项原则分别覆盖政府、部门、场所和公众。控烟四项原则分别覆盖政府、部门、场所和公众 -/
def hasAllControlRoles (governmentLed supervised venueResponsible publicParticipation : Bool) : Bool := governmentLed && supervised && venueResponsible && publicParticipation
theorem hasAllControlRolesExamples : hasAllControlRoles true true true true = true ∧ hasAllControlRoles true true false true = false := by decide
example : hasAllControlRoles true true true true = true := by decide
example : hasAllControlRoles true true false true = false := by decide

/- 原文
第九条　禁止吸烟场所包括：
（一）各级各类医疗卫生机构、计划生育技术服务机构、福利院、养老院、疗养院的室内区域；
（二）托幼机构、中小学、中等职业学校、少年宫等供未成年人教育或者活动的室内、外区域；除本项所述场所之外的其他供成年人学习、教育和培训机构的室内区域和室外教学区域；
（三）金融、邮政、通讯企业的室内营业场所和书店、商场（店）、超市的室内区域；
（四）影剧院、音乐厅、档案馆、图书馆、博物馆（院）、美术馆、陈列馆、展览馆、科技馆、互联网上网服务营业场所和老年文体娱乐活动场所的室内区域；
（五）各类体育场馆、运动健身场所的室内区域和室外的观众坐席、比赛赛场区域；
（六）各种公共场所电梯内区域；
（七）客运公共汽车、长途汽车、电瓶车、出租汽车、轨道交通车辆、轮渡船、火车及其等候和售票的室内区域；
（八）国家机关、企事业单位、社会团体的室内区域；
（九）法律、法规、规章规定的其他禁止吸烟的场所。
-/

/- 体育和运动健身场所的室内区域、室外观众席和比赛区禁止吸烟。体育和运动健身场所的室内区域、室外观众席和比赛区禁止吸烟 -/
def sportsAreaSmokingBan (sportsVenue indoors outdoorSpectator outdoorCompetition : Bool) : Bool := sportsVenue && (indoors || outdoorSpectator || outdoorCompetition)
theorem sportsAreaSmokingBanExamples : sportsAreaSmokingBan true false true false = true ∧ sportsAreaSmokingBan true false false false = false := by decide
example : sportsAreaSmokingBan true false true false = true := by decide
example : sportsAreaSmokingBan true false false false = false := by decide

/- 原文
第十三条　鼓励本条例规定以外的公共场所和工作场所禁止吸烟。
-/

/- 鼓励在条例规定以外的公共场所和工作场所禁止吸烟。鼓励在条例规定以外的公共场所和工作场所禁止吸烟 -/
def encouragesAdditionalBan (alreadySpecified publicPlace workplace : Bool) : Bool := !alreadySpecified && (publicPlace || workplace)
theorem encouragesAdditionalBanExamples : encouragesAdditionalBan false false true = true ∧ encouragesAdditionalBan true true false = false := by decide
example : encouragesAdditionalBan false false true = true := by decide
example : encouragesAdditionalBan true true false = false := by decide

/- 原文
第十五条　任何单位和个人有权要求在禁止吸烟场所和限制吸烟场所的非吸烟室或者非划定吸烟区的吸烟者立即停止吸烟，有权要求控制吸烟场所的经营者或者管理者履行禁止吸烟管理职责，对不履行管理职责的，可以举报和投诉。
-/

/- 可要求禁烟场所或限烟场所非吸烟区的吸烟者立即停止。可要求禁烟场所或限烟场所非吸烟区的吸烟者立即停止 -/
def mayRequestSmokingStop (smoking prohibitedPlace restrictedPlace smokingRoomOrArea : Bool) : Bool := smoking && (prohibitedPlace || (restrictedPlace && !smokingRoomOrArea))
theorem mayRequestSmokingStopExamples : mayRequestSmokingStop true false true false = true ∧ mayRequestSmokingStop true false true true = false := by decide
example : mayRequestSmokingStop true false true false = true := by decide
example : mayRequestSmokingStop true false true true = false := by decide

/- 原文
第十六条　烟草制品销售者应当在营业场所显著位置设置吸烟有害健康和禁止向未成年人出售烟草制品的明显标识。禁止向未成年人出售烟草制品，对难以判断购买者年龄的，烟草制品销售者应当要求其出示身份证件。
-/

/- 烟草购买者年龄难以判断时销售者应当索要身份证件。烟草购买者年龄难以判断时销售者应当索要身份证件 -/
def requiresBuyerIdentification (tobaccoSeller ageUnclear : Bool) : Bool := tobaccoSeller && ageUnclear
theorem requiresBuyerIdentificationExamples : requiresBuyerIdentification true true = true ∧ requiresBuyerIdentification true false = false := by decide
example : requiresBuyerIdentification true true = true := by decide
example : requiresBuyerIdentification true false = false := by decide

/- 原文
第二十条　市、县（区）卫生健康行政主管部门应当对禁止吸烟场所的烟草烟雾浓度进行监测，并将监测的结果向社会公布，监测结果作为其文明单位评比的重要依据之一。
-/

/- 市或县区卫健主管部门对禁烟场所负有监测及公开职责。市或县区卫健主管部门对禁烟场所负有监测及公开职责 -/
def hasPublicMonitoringDuty (healthDepartment cityLevel countyDistrictLevel prohibitedPlace : Bool) : Bool := healthDepartment && (cityLevel || countyDistrictLevel) && prohibitedPlace
theorem hasPublicMonitoringDutyExamples : hasPublicMonitoringDuty true false true true = true ∧ hasPublicMonitoringDuty true false true false = false := by decide
example : hasPublicMonitoringDuty true false true true = true := by decide
example : hasPublicMonitoringDuty true false true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市公共场所控制吸烟条例»
