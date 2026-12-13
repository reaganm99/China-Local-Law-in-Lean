import Std

/- 《贵阳市健康医疗大数据应用发展条例》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市健康医疗大数据应用发展条例»

/- 原文
第一条　为了满足人民群众健康医疗需求，加强和规范健康医疗大数据应用发展，整合、扩大健康医疗资源供给，提升健康医疗服务质量和效率，培育健康医疗大数据应用发展新业态，根据有关法律、法规规定，制定本条例。
-/

/- 立法目的。满足健康医疗需求，规范应用发展，整合和扩大供给，提高质量和效率，培育新业态 -/
def healthDataPurpose (meetNeeds governApplications resourceSupply serviceQualityEfficiency newBusinessForms : Bool) : Bool :=
  meetNeeds && governApplications && resourceSupply && serviceQualityEfficiency && newBusinessForms
theorem healthDataPurposeComplete : healthDataPurpose true true true true true = true := by decide
example : healthDataPurpose true true true true true = true := by decide
example : healthDataPurpose false true true true true = false := by decide

/- 原文
第二条　本市行政区域内信息系统接入市级全民健康信息平台（以下简称"市级平台"）的卫生健康机构、健康医疗服务企业等，从事健康医疗大数据应用发展活动，适用本条例。
-/

/- 适用范围。本市内系统接入市级平台的相关机构企业开展应用发展活动适用 -/
def healthDataApplies (inCity connected dataApplicationDevelopment : Bool) : Bool :=
  inCity && connected && dataApplicationDevelopment
theorem healthDataAppliesTrue (inCity connected dataApplicationDevelopment : Bool) :
    healthDataApplies inCity connected dataApplicationDevelopment = true ↔ inCity = true ∧ connected = true ∧ dataApplicationDevelopment = true := by
  simp [healthDataApplies, and_assoc]
example : healthDataApplies true true true = true := by decide
example : healthDataApplies true false true = false := by decide

/- 原文
第九条　市级及市级以下公办卫生健康机构、国有健康医疗服务企业应当按照国家和地方相关目录、标准，采集公共卫生、计划生育、健康服务、医疗服务、医疗保障、药品供应、医疗器械、应急指挥、健康管理和综合管理等健康医疗数据，建设、改造、管理和维护自身信息系统，并与市级平台互联互通。
鼓励前款以外的卫生健康机构和健康医疗服务企业等按照国家和地方标准采集健康医疗数据，建设、改造自身信息系统，接入市级平台。
-/

/- 平台互联义务的主体。市级及以下公办卫生健康机构、国有健康医疗服务企业应与市级平台互联互通 -/
def mandatorySystemLink (publicHealthInstitution stateOwnedHealthEnterprise atOrBelowCityLevel : Bool) : Bool :=
  (publicHealthInstitution || stateOwnedHealthEnterprise) && atOrBelowCityLevel
theorem mandatorySystemLinkTrue (publicHealthInstitution stateOwnedHealthEnterprise atOrBelowCityLevel : Bool) :
    mandatorySystemLink publicHealthInstitution stateOwnedHealthEnterprise atOrBelowCityLevel = true ↔ (publicHealthInstitution = true ∨ stateOwnedHealthEnterprise = true) ∧ atOrBelowCityLevel = true := by
  simp [mandatorySystemLink]
example : mandatorySystemLink false true true = true := by decide
example : mandatorySystemLink true false false = false := by decide

/- 原文
第二十六条　卫生健康等有关主管部门、卫生健康机构和健康医疗服务企业应当根据《中华人民共和国网络安全法》《贵阳市大数据安全管理条例》等法律、法规的规定，建立、完善安全管理制度，落实安全责任、操作规程和技术规范，保障数据安全，保护个人隐私。
-/

/- 制度责任和保护要求。建立完善管理制度并落实责任、规程和规范，保障数据安全和个人隐私 -/
def governanceMeasures (managementSystem securityResponsibility operatingRules technicalStandards dataSecurity privacy : Bool) : Bool :=
  managementSystem && securityResponsibility && operatingRules && technicalStandards && dataSecurity && privacy
theorem governanceMeasuresTrue (managementSystem securityResponsibility operatingRules technicalStandards dataSecurity privacy : Bool) :
    governanceMeasures managementSystem securityResponsibility operatingRules technicalStandards dataSecurity privacy = true ↔ managementSystem = true ∧ securityResponsibility = true ∧ operatingRules = true ∧ technicalStandards = true ∧ dataSecurity = true ∧ privacy = true := by
  simp [governanceMeasures, and_assoc]
example : governanceMeasures true true true true true true = true := by decide
example : governanceMeasures true true true true true false = false := by decide

/- 原文
第二十七条　公办卫生健康机构、国有健康医疗服务企业及其从业人员违反本条例规定，有下列情形之一的，由卫生健康主管部门责令限期整改；拒不改正的，由其主管部门或者有关机关对直接负责的主管人员和其他直接责任人员依法予以处理：
（一）未履行信息系统建设、改造、管理和维护义务，或者未将信息系统与市级平台互联互通的；
（二）未按照国家和地方相关标准采集数据的；
（三）未按照规定采集居民身份证号或者其他有效身份证明作为电子病历、电子处方等健康医疗数据标识的；
（四）未将业务活动产生的健康医疗数据汇聚、存储到市级平台的；
（五）未对健康医疗数据进行更新，实行动态管理的。
其他卫生健康机构、健康医疗服务企业及其从业人员违反前款第三项、第四项、第五项规定的，由卫生健康主管部门责令限期改正。
本条规定的行为，本市无管理权限的，报请有管理权限的省级有关部门依法处理。
-/

/- 限期整改或改正。本市有管理权限时公办或国有主体适用五项违规，其他主体适用第三至第五项 -/
def localRectification (cityHasAuthority publicOrStateOwned anyListedViolation violationInItemsThreeToFive : Bool) : Bool :=
  cityHasAuthority && ((publicOrStateOwned && anyListedViolation) || violationInItemsThreeToFive)
theorem localRectificationTrue (cityHasAuthority publicOrStateOwned anyListedViolation violationInItemsThreeToFive : Bool) :
    localRectification cityHasAuthority publicOrStateOwned anyListedViolation violationInItemsThreeToFive = true ↔ cityHasAuthority = true ∧ ((publicOrStateOwned = true ∧ anyListedViolation = true) ∨ violationInItemsThreeToFive = true) := by
  simp [localRectification]
example : localRectification true false true true = true := by decide
example : localRectification true false true false = false := by decide

/- 原文
第二十八条　有关部门及其工作人员违反本条例规定，有下列情形之一的，由其上级主管部门或者有关机关责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法予以处理：
（一）未公布投诉举报方式等信息，或者未登记、处理和回复投诉举报的；
（二）未履行市级平台管理、运行和维护义务的；
（三）未对健康医疗数据进行更新，实行动态管理的；
（四）未组织建立覆盖全人口的居民电子健康档案的；
（五）未按照规定组织实施精准健康扶贫的；
（六）未履行实时监测或者全过程监督职责的；
（七）其他未履行健康医疗大数据管理、服务职责的。
-/

/- 拒不改正后的责任处理。部门及其工作人员有列举违规，经责令仍拒不改正，依法处理直接责任人员 -/
def healthDataDiscipline (listedNonperformance refusedCorrection : Bool) : Bool :=
  listedNonperformance && refusedCorrection
theorem healthDataDisciplineTrue (listedNonperformance refusedCorrection : Bool) :
    healthDataDiscipline listedNonperformance refusedCorrection = true ↔ listedNonperformance = true ∧ refusedCorrection = true := by
  simp [healthDataDiscipline]
example : healthDataDiscipline true true = true := by decide
example : healthDataDiscipline true false = false := by decide

/- 原文
第二十九条　违反本条例规定，法律、法规有处罚规定的,从其规定。
-/

/- 处罚规则衔接。违反本条例且法律法规已有处罚规定时从其规定 -/
def externalPenaltyApplies (violatedRegulation penaltyByLawOrRegulation : Bool) : Bool :=
  violatedRegulation && penaltyByLawOrRegulation
theorem externalPenaltyAppliesTrue (violatedRegulation penaltyByLawOrRegulation : Bool) :
    externalPenaltyApplies violatedRegulation penaltyByLawOrRegulation = true ↔ violatedRegulation = true ∧ penaltyByLawOrRegulation = true := by
  simp [externalPenaltyApplies]
example : externalPenaltyApplies true true = true := by decide
example : externalPenaltyApplies true false = false := by decide

/- 原文
第三十条　本条例所称健康医疗数据，主要包括卫生健康等有关主管部门、卫生健康机构、健康医疗服务企业依法履行职责和提供服务过程中产生的医疗服务、公共卫生、健康管理等方面的数据。
本条例所称卫生健康机构，是指依照《医疗机构管理条例》的规定取得《医疗机构执业许可证》的机构和从事疾病预防控制、采供血、卫生监督等活动的机构。
-/

/- 卫生健康机构定义。执业许可机构及从事疾控、采供血、卫生监督等活动的机构 -/
def healthInstitution (licensedMedicalInstitution diseaseControl bloodCollectionSupply healthSupervision : Bool) : Bool :=
  licensedMedicalInstitution || diseaseControl || bloodCollectionSupply || healthSupervision
theorem healthInstitutionTrue (licensedMedicalInstitution diseaseControl bloodCollectionSupply healthSupervision : Bool) :
    healthInstitution licensedMedicalInstitution diseaseControl bloodCollectionSupply healthSupervision = true ↔ licensedMedicalInstitution = true ∨ diseaseControl = true ∨ bloodCollectionSupply = true ∨ healthSupervision = true := by
  simp [healthInstitution, or_assoc]
example : healthInstitution false false false true = true := by decide
example : healthInstitution false false false false = false := by decide

/- 原文
第三十一条　本条例自2019年1月1日起施行。
-/

/- 施行日期。条文载明自2019年1月1日起施行 -/
def healthDataStarts (day : Nat) : Bool := decide (20190101 ≤ day)
theorem healthDataStartsBoundary (day : Nat) : healthDataStarts day = true ↔ 20190101 ≤ day := by
  simp [healthDataStarts]
example : healthDataStarts 20190101 = true := by decide
example : healthDataStarts 20181231 = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市健康医疗大数据应用发展条例»
