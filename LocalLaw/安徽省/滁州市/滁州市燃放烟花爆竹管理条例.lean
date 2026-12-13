import Std

/- 《滁州市燃放烟花爆竹管理条例》
滁州市人民代表大会常务委员会 · 索引公布日 2020-12-02，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc4955c84473
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市燃放烟花爆竹管理条例»

/- 原文
第一条　为加强对燃放烟花爆竹的管理，保障公共安全和人身、财产安全，减少环境污染，倡导健康文明生活方式，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。核对管理、安全、污染减量和生活方式四项目的。 -/
def pollutionPurposeRequiredRule (management safety pollution healthyLiving : Bool) : Bool :=
  management && safety && pollution && healthyLiving

theorem pollutionPurposeRequired (a b c : Bool) :
    pollutionPurposeRequiredRule a b false c = false := by
  simp [pollutionPurposeRequiredRule]

example : pollutionPurposeRequiredRule true true true true = true := by decide
example : pollutionPurposeRequiredRule false true true true = false := by decide

/- 原文
第三条　燃放烟花爆竹遵循禁限结合、教育引导和安全文明的原则。
-/

/- 管理原则。同时体现禁限结合、教育引导和安全文明。 -/
def civilSafetyPrincipleRequiredRule (combined education civilSafety : Bool) : Bool :=
  combined && education && civilSafety

theorem civilSafetyPrincipleRequired (a b : Bool) :
    civilSafetyPrincipleRequiredRule a b false = false := by
  simp [civilSafetyPrincipleRequiredRule]

example : civilSafetyPrincipleRequiredRule true true true = true := by decide
example : civilSafetyPrincipleRequiredRule true false true = false := by decide

/- 原文
第四条　市、县（市、区）城市建成区内禁止燃放烟花爆竹，具体范围由市、县（市、区）人民政府根据实际确定并向社会公布。
市、县（市、区）人民政府根据需要可以划定其他禁止燃放烟花爆竹的区域，并向社会公布。
-/

/- 划定和公布。建成区具体范围由市、县级人民政府依实际确定并公布，其他区域也须公布。 -/
def areaPublicationRequiredRule (competentGovernment determined published : Bool) : Bool :=
  competentGovernment && determined && published

theorem areaPublicationRequired (a b : Bool) :
    areaPublicationRequiredRule a b false = false := by
  simp [areaPublicationRequiredRule]

example : areaPublicationRequiredRule true true true = true := by decide
example : areaPublicationRequiredRule true true false = false := by decide

/- 原文
第五条　禁止在下列地点燃放烟花爆竹：
（一）文物保护单位、国家机关、幼儿园、学校、医疗机构、养老机构；
（二）车站、码头、机场等交通枢纽，高速公路、隧道、高架路、立交桥等交通设施以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存、销售场所及其周边安全范围内；
（四）输变电设施安全保护区内；
（五）展览馆、博物馆、图书馆、档案馆等公共文化场所；
（六）风景名胜区、山林、草场、苗圃等重点防火区以及工厂、矿山内严禁烟火的场所；
（七）重要军事设施保护区；
（八）监狱、看守所、拘留所等监管场所及其周边；
（九）商场、集贸市场、体育场馆、公共娱乐场所等人员密集的场所；
（十）法律、法规规定的其他禁止燃放烟花爆竹的地点。
禁止燃放烟花爆竹的地点，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。
-/

/- 警示标识管理。禁放地点的所有权人、使用权人或者管理单位负有标识设置、管理及维护义务。 -/
def signMaintenanceRequiredRule (coveredActor installed managed maintained : Bool) : Bool :=
  !coveredActor || (installed && managed && maintained)

theorem signMaintenanceRequired (a b : Bool) :
    signMaintenanceRequiredRule true a b false = false := by
  simp [signMaintenanceRequiredRule]

example : signMaintenanceRequiredRule true true true true = true := by decide
example : signMaintenanceRequiredRule true true false true = false := by decide

/- 原文
第六条　禁止燃放烟花爆竹区域以外的乡镇人民政府所在地建成区内限制燃放烟花爆竹，具体范围由县（市、区）人民政府根据实际确定，并向社会公布。
在限制燃放烟花爆竹的区域内，除农历除夕至正月初三以及正月十五全天允许燃放烟花爆竹以外，其他时间每日二十二时至次日五时禁止燃放烟花爆竹。
-/

/- 限放范围公告。禁放区域外的乡镇驻地建成区限放范围由县级人民政府根据实际确定并公布。 -/
def townshipRangePublishedRule (countyGovernment actualConditions published : Bool) : Bool :=
  countyGovernment && actualConditions && published

theorem townshipRangePublished (a : Bool) :
    townshipRangePublishedRule true a false = false := by
  simp [townshipRangePublishedRule]

example : townshipRangePublishedRule true true true = true := by decide
example : townshipRangePublishedRule false true true = false := by decide

/- 原文
第七条　黄色及以上等级重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。重污染天气预警信息由市人民政府按照规定程序向社会公布。
-/

/- 预警信息公告。市人民政府按照规定程序向社会公布预警信息。 -/
def alertProcedureRequiredRule (municipalGovernment prescribedProcedure published : Bool) : Bool :=
  municipalGovernment && prescribedProcedure && published

theorem alertProcedureRequired (a : Bool) :
    alertProcedureRequiredRule true false a = false := by
  simp [alertProcedureRequiredRule]

example : alertProcedureRequiredRule true true true = true := by decide
example : alertProcedureRequiredRule true true false = false := by decide

/- 原文
第九条　在禁止燃放烟花爆竹的区域外，燃放烟花爆竹应当遵守下列安全要求：
（一）不得在建筑物走廊、楼梯、屋顶、阳台、窗口燃放烟花爆竹；
（二）不得向行人、车辆、建（构）筑物、公共绿地、地下管网等投掷烟花爆竹；
（三）不得妨碍行人、车辆安全通行和影响交通秩序；
（四）不得采用其他危害公共安全和人身、财产安全的方式。
-/

/- 交通秩序。对禁放区外情形核对行人和车辆通行及交通秩序。 -/
def vehiclePassageRequiredRule (pedestrianBlocked vehicleBlocked trafficDisrupted : Bool) : Bool :=
  !pedestrianBlocked && !vehicleBlocked && !trafficDisrupted

theorem vehiclePassageRequired (a b : Bool) :
    vehiclePassageRequiredRule a true b = false := by
  simp [vehiclePassageRequiredRule]

example : vehiclePassageRequiredRule false false false = true := by decide
example : vehiclePassageRequiredRule false false true = false := by decide

/- 原文
第十四条　鼓励单位和个人对违反本条例规定的行为进行劝阻、举报；公安机关、应急管理等部门接到举报后应当及时查处，并对举报人信息予以保密；经查证属实的，给予举报人奖励。举报和奖励办法由县级以上人民政府另行制定。
-/

/- 举报处理。收到举报时核对及时查处、保密和查证属实后的奖励。 -/
def verifiedReportRewardRequiredRule (received timely confidential verified rewarded : Bool) : Bool :=
  !received || (timely && confidential && (!verified || rewarded))

theorem verifiedReportRewardRequired (a b : Bool) :
    verifiedReportRewardRequiredRule true a b true false = false := by
  simp [verifiedReportRewardRequiredRule]

example : verifiedReportRewardRequiredRule true true true false false = true := by decide
example : verifiedReportRewardRequiredRule true true false true true = false := by decide

/- 原文
第十五条　在禁止燃放烟花爆竹的区域、时间内，从事物业服务、婚丧喜庆服务以及酒店、宾馆等的经营者，应当提前告知服务对象禁止燃放烟花爆竹的规定；对违法燃放烟花爆竹的行为予以劝阻，劝阻无效的应当及时向公安机关报告。
-/

/- 服务经营者义务。适用时核对事前告知，发生违法时劝阻，劝阻无效时及时报告。 -/
def failedDiscouragementRequiresReportRule (covered notified violation discouraged failed reported : Bool) : Bool :=
  !covered || (notified && (!violation || (discouraged && (!failed || reported))))

theorem failedDiscouragementRequiresReport (a b : Bool) :
    failedDiscouragementRequiresReportRule true a true b true false = false := by
  simp [failedDiscouragementRequiresReportRule]

example : failedDiscouragementRequiresReportRule true true true true true true = true := by decide
example : failedDiscouragementRequiresReportRule true false false false false false = false := by decide

/- 原文
第十六条　市、县（市、区）人民政府确定的重大公共活动，确需在禁止燃放烟花爆竹区域、地点、时间内举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照分级管理的规定向公安机关提出申请。
-/

/- 申请程序。对政府确定的重大公共活动，在禁放范围内确有举办大型活动需要时产生主办单位申请义务。 -/
def applicationRequiresNecessityRule (governmentDesignated restricted largeEvent necessary : Bool) : Bool :=
  governmentDesignated && restricted && largeEvent && necessary

theorem applicationRequiresNecessity (a b c : Bool) :
    applicationRequiresNecessityRule a b c false = false := by
  simp [applicationRequiresNecessityRule]

example : applicationRequiresNecessityRule true true true true = true := by decide
example : applicationRequiresNecessityRule true false true true = false := by decide

/- 原文
第十九条　有关主管部门及其工作人员违反本条例规定，在燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，由有关机关按照管理权限对直接负责的主管人员和其他直接责任人员，依法给予处分。
-/

/- 依法处分。符合失职等违规条件的直接负责人员由有管理权限的机关依法处分。 -/
def disciplinaryAuthorityRequiredRule (misconduct directlyResponsible competent lawful : Bool) : Bool :=
  misconduct && directlyResponsible && competent && lawful

theorem disciplinaryAuthorityRequired (a b c : Bool) :
    disciplinaryAuthorityRequiredRule a b false c = false := by
  simp [disciplinaryAuthorityRequiredRule]

example : disciplinaryAuthorityRequiredRule true true true true = true := by decide
example : disciplinaryAuthorityRequiredRule true false true true = false := by decide

/- 原文
第二十条　在禁止燃放烟花爆竹的区域、地点、时间内，施放电子礼炮等烟花爆竹替代物品，造成环境污染的，依照有关法律、法规的规定处罚。
-/

/- 替代品污染处罚转介。禁放范围内施放替代品造成污染时，依有关法律、法规处理。 -/
def pollutionRequiredForReferralRule (restricted substitute pollution : Bool) : Bool :=
  restricted && substitute && pollution

theorem pollutionRequiredForReferral (a b : Bool) :
    pollutionRequiredForReferralRule a b false = false := by
  simp [pollutionRequiredForReferralRule]

example : pollutionRequiredForReferralRule true true true = true := by decide
example : pollutionRequiredForReferralRule false true true = false := by decide

/- 原文
第二十二条　本条例自2021年1月1日起施行。
PAGE
— 2 —
-/

/- 施行日。用年月日整数比较原文施行起点与给定日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveStartIncludedRule (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem effectiveStartIncluded  :
    effectiveStartIncludedRule 20210101 = true := by
  simp [effectiveStartIncludedRule]

example : effectiveStartIncludedRule 20210101 = true := by decide
example : effectiveStartIncludedRule 20201231 = false := by decide

end LocalLaw.«安徽省».«滁州市».«滁州市燃放烟花爆竹管理条例»
