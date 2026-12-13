import Std

/- 《临沂市烟花爆竹燃放管理条例》
临沂市人民代表大会常务委员会 · 索引公布日 2020-01-15，施行日 2020-01-15
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，减少环境污染，保障公共安全和人身财产安全，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的环境与安全。目的包括降低污染与保障公共及人身财产安全。 -/
def addressesCorePurposes (pollution publicSafety personalPropertySafety : Bool) : Bool :=
  pollution && publicSafety && personalPropertySafety

theorem addressesCorePurposesExamples : addressesCorePurposes true true true = true ∧
    addressesCorePurposes true false true = false := by decide

example : addressesCorePurposes true true true = true := by decide
example : addressesCorePurposes true false true = false := by decide

/- 原文
第三条　市、县（区）人民政府应当加强对烟花爆竹燃放管理工作的组织领导，统筹协调烟花爆竹燃放管理工作，并将烟花爆竹燃放管理相关经费列入财政预算。
乡镇人民政府、街道办事处应当宣传引导和督促本辖区单位和个人遵守本条例，配合有关部门做好烟花爆竹燃放的监督管理工作。
-/

/- 市县级政府组织与经费。市县级政府须组织领导、统筹协调并列入预算。 -/
def governmentManagementDutiesMet (leadership coordination budgeted : Bool) : Bool :=
  leadership && coordination && budgeted

theorem governmentManagementDutiesMetExamples : governmentManagementDutiesMet true true true = true ∧
    governmentManagementDutiesMet true true false = false := by decide

example : governmentManagementDutiesMet true true true = true := by decide
example : governmentManagementDutiesMet true true false = false := by decide

/- 原文
第五条　本市主城区长春路以南，烟汕线---温泉路---沃尔沃路一线以西，华夏路---罗程路---龙潭路---火炬路---湖北路向西延伸至京沪高速公路一线以北，京沪高速公路以东形成的闭合区域为禁止燃放烟花爆竹区域。禁止燃放烟花爆竹区域内全年禁止燃放烟花爆竹。
兰山区、罗庄区、河东区禁止燃放烟花爆竹区域以外的其他区域为限制燃放烟花爆竹区域。限制燃放烟花爆竹区域内，农历除夕、正月初一、正月十五全天允许燃放烟花爆竹，其他时间禁止燃放。
市、区人民政府可以根据实际需要，依法合理扩大禁止燃放烟花爆竹的区域，延长限制燃放烟花爆竹区域的禁止燃放时间，并向社会公布。
-/

/- 调整后的公告。市区级政府扩大区域或者延长禁止时间时须公告。 -/
def adjustmentAnnouncementRequired (cityOrDistrict areaExpanded periodExtended : Bool) : Bool :=
  cityOrDistrict && (areaExpanded || periodExtended)

theorem adjustmentAnnouncementRequiredExamples : adjustmentAnnouncementRequired true false true = true ∧
    adjustmentAnnouncementRequired true false false = false := by decide

example : adjustmentAnnouncementRequired true false true = true := by decide
example : adjustmentAnnouncementRequired true false false = false := by decide

/- 原文
第六条　各县人民政府可以根据大气污染防治的需要和当地特点，划定并公布本行政区域禁止或者限制燃放烟花爆竹的区域、时段。
-/

/- 县政府依法划定及公布。县政府根据防治需要和当地特点作出本行政区域的划定并公布。 -/
def countyDesignationConditionsMet (sameCounty pollutionNeed localConditions published : Bool) : Bool :=
  sameCounty && pollutionNeed && localConditions && published

theorem countyDesignationConditionsMetExamples : countyDesignationConditionsMet true true true true = true ∧
    countyDesignationConditionsMet true true true false = false := by decide

example : countyDesignationConditionsMet true true true true = true := by decide
example : countyDesignationConditionsMet true true true false = false := by decide

/- 原文
第七条　禁止在下列地点燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）高架路、过街天桥、立交桥、隧道、地下空间；
（四）易燃易爆物品生产、经营、储存单位；
（五）输变电、燃气、燃油等设施安全保护区内；
（六）机关办公区域、医疗机构、教育机构、养老机构、公共文化场所、宗教活动场所；
（七）山林、景区、湿地、烈士陵园等重点防火区；
（八）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
除禁止燃放烟花爆竹区域外，县（区）人民政府应当在前款规定的地点组织设置统一的禁止燃放警示标志。
-/

/- 警示标志设置。对禁燃区域外的条文所列地点，县区政府须组织设置统一标志。 -/
def warningSignRequired (listedSite withinProhibitedZone : Bool) : Bool :=
  listedSite && !withinProhibitedZone

theorem warningSignRequiredExamples : warningSignRequired true false = true ∧
    warningSignRequired true true = false := by decide

example : warningSignRequired true false = true := by decide
example : warningSignRequired true true = false := by decide

/- 原文
第十一条　在允许燃放烟花爆竹的区域、时间内，提倡下列行为：
（一）少放或者不放烟花爆竹；
（二）使用无污染、噪声小的烟花爆竹替代品；
（三）定点燃放烟花爆竹。
-/

/- 少放或者不放的倡导。在允许区域和时间内倡导节制或不燃放。 -/
def restraintAdvocacyApplies (allowedArea allowedTime : Bool) : Bool :=
  allowedArea && allowedTime

theorem restraintAdvocacyAppliesExamples : restraintAdvocacyApplies true true = true ∧
    restraintAdvocacyApplies true false = false := by decide

example : restraintAdvocacyApplies true true = true := by decide
example : restraintAdvocacyApplies true false = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹的区域、地点和限制燃放烟花爆竹区域的禁止燃放时间内，从事庆典、婚庆、殡仪、宴席等服务的单位或者个人，不得为服务对象提供燃放烟花爆竹相关服务，并应当对违法燃放烟花爆竹的行为进行劝阻。
-/

/- 服务从业者禁止提供相关服务。在法定禁放区域、地点或者禁放时段内，从事所列服务的单位或个人不得提供相关服务。 -/
def providerRestrictionApplies (coveredProvider prohibitedArea prohibitedSite prohibitedPeriod : Bool) : Bool :=
  coveredProvider && (prohibitedArea || prohibitedSite || prohibitedPeriod)

theorem providerRestrictionAppliesExamples : providerRestrictionApplies true false false true = true ∧
    providerRestrictionApplies true false false false = false := by decide

example : providerRestrictionApplies true false false true = true := by decide
example : providerRestrictionApplies true false false false = false := by decide

/- 原文
第十五条　单位和个人发现有违反本条例违法行为的，有权向公安机关举报。经查证属实的，对举报人给予奖励。
举报奖励办法由市人民政府公安机关制定并向社会公布。
-/

/- 举报奖励。向公安机关报告的违法行为经查证属实后，对举报人给予奖励。 -/
def reportRewardDue (reportedToPolice confirmed : Bool) : Bool :=
  reportedToPolice && confirmed

theorem reportRewardDueExamples : reportRewardDue true true = true ∧
    reportRewardDue true false = false := by decide

example : reportRewardDue true true = true := by decide
example : reportRewardDue true false = false := by decide

/- 原文
第二十条　本条例自公布之日起施行。
-/

/- 施行日。采用年月日整数编码，核对施行日与其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworksCommencement (day : Nat) : Bool :=
  decide (20200115 ≤ day)

theorem fireworksCommencementExamples : fireworksCommencement 20200115 = true ∧
    fireworksCommencement 20200114 = false := by decide

example : fireworksCommencement 20200115 = true := by decide
example : fireworksCommencement 20200114 = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市烟花爆竹燃放管理条例»
