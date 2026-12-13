import Std

/- 《德州市烟花爆竹燃放管理条例》
德州市人民代表大会常务委员会 · 索引公布日 2020-10-26，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d
-/

namespace LocalLaw.«山东省».«德州市».«德州市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，保障公共安全和公民人身、财产安全，减少环境污染，倡导文明的社会风尚，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列入公共及个人安全和减轻污染等目标 -/
def fireworksPurpose (goal : Nat) : Bool := goal == 1 || goal == 2 || goal == 3 || goal == 4
theorem fireworksPurposeCase : fireworksPurpose 3 = true := by rfl
example : fireworksPurpose 4 = true := by decide
example : fireworksPurpose 5 = false := by decide

/- 原文
第五条　本市行政区域内，下列区域禁止燃放烟花爆竹：
（一）德城区所辖各街道办事处和二屯镇德滨高速路以南区域；
（二）经济技术开发区所辖区域；
（三）运河经济开发区除赵虎镇、抬头寺镇南外环以南之外所辖区域；
（四）陵城区和各县（市）城区，城区范围由陵城区和各县（市）人民政府划定并公布。
-/

/- 城区划定公布。陵城区及各县市城区范围由各该政府划定公布 -/
def urbanDesignation (designated published : Bool) : Bool := designated && published
theorem urbanDesignationCase : urbanDesignation true false = false := by rfl
example : urbanDesignation true true = true := by decide
example : urbanDesignation true false = false := by decide

/- 原文
第六条　本市行政区域内，除本条例第五条规定区域之外的下列地点，禁止燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位；
（三）车站等交通枢纽以及铁路线路安全保护区内；
（四）易燃易爆物品生产、储存、经营单位；
（五）广播电视、通讯线路和输变电设施安全保护区内；
（六）医疗机构、养老机构、教育机构、体育馆、博物馆、公园、广场、旅游景区、宗教活动场所、商场、集贸市场等人员密集场所；
（七）林地、苗圃、城市绿地等重点防火区域内；
（八）高层建筑物及其周围、地下建筑物、在建高层建筑物施工现场；
（九）重要军事设施；
（十）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
市、县（市、区）人民政府应当在前款规定的地点组织设置统一的禁止燃放警示标志。
-/

/- 统一警示标志。市县级政府组织在条文列举地点设置统一警示标志 -/
def warningSignDuty (listed outsideZone : Bool) : Bool := listed && outsideZone
theorem warningSignDutyCase : warningSignDuty true true = true := by rfl
example : warningSignDuty true true = true := by decide
example : warningSignDuty false true = false := by decide

/- 原文
第七条　在禁止燃放烟花爆竹的区域和地点外，市、县（市、区）人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点、区域，并向社会公布。
-/

/- 补充决定公布。在既有禁止区点之外确定限制或禁止事项并公布 -/
def publishAdditionalRestriction (outsideZone decided : Bool) : Bool := outsideZone && decided
theorem publishAdditionalRestrictionCase : publishAdditionalRestriction true true = true := by rfl
example : publishAdditionalRestriction true true = true := by decide
example : publishAdditionalRestriction true false = false := by decide

/- 原文
第八条　重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹。
重污染天气预警由市人民政府根据生态环境、气象部门的预测预报信息确定并向社会公布，提示社会公众禁止燃放烟花爆竹。
-/

/- 预警公布。市政府依据有关部门预测预报确定预警并向社会公布 -/
def publishPollutionAlert (municipalAlert publication : Bool) : Bool := !municipalAlert || publication
theorem publishPollutionAlertCase : publishPollutionAlert true false = false := by rfl
example : publishPollutionAlert true true = true := by decide
example : publishPollutionAlert true false = false := by decide

/- 原文
第十一条　在禁止燃放烟花爆竹的区域和地点内，不得销售烟花爆竹。
-/

/- 销售禁令。禁止在禁放区点销售烟花爆竹 -/
def saleViolatesLocationRule (prohibitedArea sale : Bool) : Bool := prohibitedArea && sale
theorem saleViolatesLocationRuleCase : saleViolatesLocationRule true true = true := by rfl
example : saleViolatesLocationRule true true = true := by decide
example : saleViolatesLocationRule false true = false := by decide

/- 原文
第十三条　居民委员会、村民委员会、业主委员会可以召集居民会议、村民会议、业主会议，就本居住地区有关依法燃放烟花爆竹的事项制定公约（规约），并组织监督实施。
-/

/- 社区公约。居民、村民和业主委员会可召集相应会议制定公约 -/
def mayConveneMeeting (committee : Nat) : Bool := committee == 1 || committee == 2 || committee == 3
theorem mayConveneMeetingCase : mayConveneMeeting 3 = true := by rfl
example : mayConveneMeeting 1 = true := by decide
example : mayConveneMeeting 4 = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹的区域和地点，酒店、宾馆以及从事庆典、婚庆、殡仪服务的单位和个人，不得向服务对象提供燃放烟花爆竹的相关服务。
-/

/- 服务禁令。在禁放区点向服务对象提供相关服务受禁 -/
def prohibitedCustomerService (coveredProvider prohibitedArea relatedService : Bool) : Bool := coveredProvider && prohibitedArea && relatedService
theorem prohibitedCustomerServiceCase : prohibitedCustomerService true true true = true := by rfl
example : prohibitedCustomerService true true true = true := by decide
example : prohibitedCustomerService true false true = false := by decide

/- 原文
第十五条　在禁止燃放烟花爆竹的区域和地点，酒店、宾馆等服务单位应当告知服务对象禁止燃放烟花爆竹，对责任范围内违法燃放烟花爆竹的行为进行劝阻，劝阻无效的，及时向公安机关报告。
物业服务企业应当督促业主遵守本条例的有关规定，对物业管理区域内违法燃放烟花爆竹的行为进行劝阻，劝阻无效的，及时向公安机关报告。
-/

/- 物业劝阻及报告。物业管理区域内违法燃放经劝阻无效须及时报告 -/
def propertyReportDuty (inManagedArea unlawful deterrenceFailed : Bool) : Bool := inManagedArea && unlawful && deterrenceFailed
theorem propertyReportDutyCase : propertyReportDuty true true false = false := by rfl
example : propertyReportDuty true true true = true := by decide
example : propertyReportDuty true true false = false := by decide

/- 原文
第十六条　在允许燃放烟花爆竹的区域和时间内，倡导单位和个人少放或者不放烟花爆竹。
国家工作人员应当模范遵守烟花爆竹燃放管理的法律法规和有关规定。
鼓励开展依法燃放烟花爆竹志愿服务活动。
-/

/- 节制燃放倡导。在允许的区域且属于允许时段倡导少放或不放 -/
def moderationEncouraged (allowedArea allowedTime : Bool) : Bool := allowedArea && allowedTime
theorem moderationEncouragedCase : moderationEncouraged false true = false := by rfl
example : moderationEncouraged true true = true := by decide
example : moderationEncouraged false true = false := by decide

end LocalLaw.«山东省».«德州市».«德州市烟花爆竹燃放管理条例»
