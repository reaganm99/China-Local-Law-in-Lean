import Std

/- 《安康市烟花爆竹燃放管理条例》
安康市人民代表大会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
-/

namespace LocalLaw.«陕西省».«安康市».«安康市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，减少污染，保护环境，保障公共安全、人身安全、财产安全和公众健康，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》和有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。按管理、环境保护、三类安全和公众健康核查目的表述 -/
def fireworkPurposesCheck (manage reducePollution protectEnvironment publicSafety personalSafety propertySafety publicHealth : Bool) : Bool :=
  manage && reducePollution && protectEnvironment && publicSafety && personalSafety && propertySafety && publicHealth

theorem fireworkPurposes : fireworkPurposesCheck true true true true true true true = true ∧
    fireworkPurposesCheck true true true true true true false = false := by decide

example : fireworkPurposesCheck true true true true true true true = true := by decide
example : fireworkPurposesCheck true true true true true true false = false := by decide

/- 原文
第三条　烟花爆竹燃放应当坚持安全环保、文明节俭的原则。
-/

/- 管理原则。按安全、环保、文明、节俭四项核查原则 -/
def fireworkPrinciplesCheck (safe environmental civil frugal : Bool) : Bool :=
  safe && environmental && civil && frugal

theorem fireworkPrinciples : fireworkPrinciplesCheck true true true true = true ∧
    fireworkPrinciplesCheck true true true false = false := by decide

example : fireworkPrinciplesCheck true true true true = true := by decide
example : fireworkPrinciplesCheck true true true false = false := by decide

/- 原文
第五条　安康高新技术产业开发区管理委员会、安康市恒口示范区管理委员会，镇人民政府、街道办事处应当履行其管理区域的烟花爆竹燃放管理职责。
居民委员会、村民委员会和机关、社会团体、企业事业单位以及其他组织应当协助做好其管理服务区域的烟花爆竹燃放管理工作。
-/

/- 属地管理和协助。两个园区管委会及镇政府和街道办履行管理职责，相关组织履行协助职责 -/
def localFireworkRolesCheck (developmentZone demonstrationZone township subdistrict localOrganizationAssistance : Bool) : Bool :=
  developmentZone && demonstrationZone && township && subdistrict && localOrganizationAssistance

theorem localFireworkRoles : localFireworkRolesCheck true true true true true = true ∧
    localFireworkRolesCheck true true true true false = false := by decide

example : localFireworkRolesCheck true true true true true = true := by decide
example : localFireworkRolesCheck true true true true false = false := by decide

/- 原文
第十条　重污染天气期间，本市行政区域内一律禁止燃放烟花爆竹。
市人民政府应当及时发布重污染天气预报信息，并提示市民在此期间禁止燃放烟花爆竹。
-/

/- 第二款的公共信息发布。重污染天气触发市政府及时发布预报并向市民作禁放提示 -/
def pollutionNoticeCheck (heavyPollution timelyForecast residentNotice : Bool) : Bool :=
  !(heavyPollution) || (timelyForecast && residentNotice)

theorem pollutionNotice : pollutionNoticeCheck true true false = false := by decide

example : pollutionNoticeCheck true true true = true := by decide
example : pollutionNoticeCheck true true false = false := by decide

/- 原文
第十一条　本市范围内允许燃放的烟花爆竹产品品种、规格，由市人民政府公安机关会同同级应急管理、生态环境、市场监督管理等部门确定并公告。
-/

/- 行政确定与公告程序。由市政府公安机关会同同级所列部门确定事项并公告 -/
def fireworkPublicationCheck (municipalPolice emergencyConsulted environmentConsulted marketConsulted published : Bool) : Bool :=
  municipalPolice && emergencyConsulted && environmentConsulted && marketConsulted && published

theorem fireworkPublication : fireworkPublicationCheck true true true true true = true ∧
    fireworkPublicationCheck true true true true false = false := by decide

example : fireworkPublicationCheck true true true true true = true := by decide
example : fireworkPublicationCheck true true true true false = false := by decide

/- 原文
第十三条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，向公安机关提出申请，依法取得《焰火燃放许可证》后，按照许可要求燃放。
公安机关应当严格审查燃放作业单位资质、作业人员资格，监督指导并协助主办单位做好安全保卫、消防救援和警戒工作。
-/

/- 第一款的许可申请程序。主办单位按分级规定向公安机关申请并依法取得许可证 -/
def fireworkApplicationCheck (organizerApplied properPoliceLevel permitObtained : Bool) : Bool :=
  organizerApplied && properPoliceLevel && permitObtained

theorem fireworkApplication : fireworkApplicationCheck true true true = true ∧
    fireworkApplicationCheck true true false = false := by decide

example : fireworkApplicationCheck true true true = true := by decide
example : fireworkApplicationCheck true true false = false := by decide

/- 原文
第十四条　在禁止燃放烟花爆竹区域和地点、限制燃放烟花爆竹区域提供宴席服务的饭店、酒店、宾馆、农家乐等经营者，应当在提供服务前告知宴席举办者不得违法燃放烟花爆竹的规定，对违法燃放烟花爆竹的行为应当予以劝阻，劝阻无效的应当及时向公安机关报告。
-/

/- 宴席经营者的告知、劝阻和报告义务。指定区域经营者在服务前告知；遇违法行为应劝阻，劝阻无效及时报告公安机关 -/
def banquetDutiesCheck (coveredArea priorNotice violation dissuaded dissuasionFailed promptReport : Bool) : Bool :=
  !(coveredArea) || (priorNotice && (!violation || (dissuaded && (!dissuasionFailed || promptReport))))

theorem banquetDuties : banquetDutiesCheck true true true true true false = false := by decide

example : banquetDutiesCheck true true true true true true = true := by decide
example : banquetDutiesCheck true true true true true false = false := by decide

/- 原文
第十五条　物业服务企业应当督促业主遵守本条例的相关规定，对在物业服务区域内违法燃放烟花爆竹的行为应当予以劝阻，劝阻无效的应当及时向公安机关报告。
-/

/- 物业服务企业的督促、劝阻和报告义务。督促业主守规；服务区域内遇违法行为应劝阻，劝阻无效及时报告公安机关 -/
def propertyDutiesCheck (remindedOwners localViolation dissuaded dissuasionFailed promptReport : Bool) : Bool :=
  !(true) || (remindedOwners && (!localViolation || (dissuaded && (!dissuasionFailed || promptReport))))

theorem propertyDuties : propertyDutiesCheck true true true true false = false := by decide

example : propertyDutiesCheck true true true true true = true := by decide
example : propertyDutiesCheck true true true true false = false := by decide

/- 原文
第十七条　任何单位和个人在燃放烟花爆竹后应当及时清理现场残留物。
-/

/- 场地清理义务。实施燃放的单位或个人应及时清理现场残留物 -/
def siteCleanupCheck (fired timelyCleanup : Bool) : Bool :=
  !(fired) || (timelyCleanup)

theorem siteCleanup : siteCleanupCheck true false = false := by decide

example : siteCleanupCheck true true = true := by decide
example : siteCleanupCheck true false = false := by decide

/- 原文
第二十三条　公安、应急管理、生态环境、住房和城乡建设、城市管理、市场监督管理等有关部门直接负责的主管人员和其他直接责任人员，在烟花爆竹燃放管理工作中有下列行为之一的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：
（一）违法实施行政许可的；
（二）不受理、不及时核查处理举报的；
（三）不依法查处违法销售、燃放烟花爆竹的行为的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 行政处分及刑事责任的触发。直接责任人员存在列举失职行为依法处分，由所在单位或上级主管部门实施；构成犯罪依法追究刑事责任 -/
def departmentLiabilityCheck (directResponsibility illegalPermit ignoredReport ignoredViolation otherMisconduct unitDiscipline superiorDiscipline crime criminalProceedings : Bool) : Bool :=
  !(directResponsibility && (illegalPermit || ignoredReport || ignoredViolation || otherMisconduct)) || ((unitDiscipline || superiorDiscipline) && (!crime || criminalProceedings))

theorem departmentLiability : departmentLiabilityCheck true false true false false true false true false = false := by decide

example : departmentLiabilityCheck true false true false false true false true true = true := by decide
example : departmentLiabilityCheck true false true false false true false true false = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市烟花爆竹燃放管理条例»


/- 《安康市烟花爆竹燃放管理条例》
安康市人民代表大会 · 索引公布日 2026-08-01，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1
-/

namespace LocalLaw.«陕西省».«安康市».«安康市烟花爆竹燃放管理条例».Extra9

/- 原文
第九条　在限制燃放烟花爆竹区域，允许燃放烟花爆竹的时间为农历除夕至次年正月十五，其他时间不得燃放烟花爆竹。
-/

/- 限制燃放区的农历许可时间。限制区允许燃放的日期是除夕至次年正月十五，其他日期禁止 -/
def restrictedZoneFireworksWindow
    (restrictedZone lunarNewYearEve firstLunarMonth : Bool) (lunarDay : Nat) : Bool :=
  restrictedZone && (lunarNewYearEve || (firstLunarMonth && decide (1 ≤ lunarDay ∧ lunarDay ≤ 15)))

theorem ankangLunarFireworksWindow :
    restrictedZoneFireworksWindow true false true 15 = true ∧
    restrictedZoneFireworksWindow true false true 16 = false := by decide

example : restrictedZoneFireworksWindow true true false 29 = true := by decide
example : restrictedZoneFireworksWindow true false false 15 = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市烟花爆竹燃放管理条例».Extra9
