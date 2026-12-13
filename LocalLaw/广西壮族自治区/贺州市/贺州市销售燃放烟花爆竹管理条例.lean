import Std

/- 《贺州市销售燃放烟花爆竹管理条例》
贺州市人民代表大会常务委员会 · 索引公布日 2023-12-07，施行日 2023-12-15
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市销售燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强烟花爆竹销售、燃放管理，保障公共安全和人身、财产安全，减少大气污染，改善环境质量，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。分别记录治理、公共及人身财产安全和环境方面的目的 -/
def fireworksPurposeCoverage (management publicSafety personalSafety propertySafety reduceAirPollution improveEnvironment : Bool) : Bool :=
  management && publicSafety && personalSafety && propertySafety && reduceAirPollution && improveEnvironment

theorem purposeMissingPollutionReduction (a b c d e : Bool) : fireworksPurposeCoverage a b c d false e = false := by
  simp [fireworksPurposeCoverage]

example : fireworksPurposeCoverage true true true true true true = true := by decide
example : fireworksPurposeCoverage true true true true false true = false := by decide

/- 原文
第三条　烟花爆竹的销售、燃放管理，遵循严格管控、综合治理、尊重民俗、合理引导的原则，鼓励不燃放或者少燃放烟花爆竹，倡导使用电子鞭炮、礼花筒等安全、环保的替代性产品，减少环境污染。
-/

/- 管理原则。以严格管控、综合治理、尊重民俗和合理引导共同描述管理原则 -/
def followsFireworksManagementPrinciples
    (strictControl coordinatedGovernance respectsCustoms reasonableGuidance : Bool) : Bool :=
  strictControl && coordinatedGovernance && respectsCustoms && reasonableGuidance

theorem managementPrinciplesRequireRespectForCustoms (strict coordinated guidance : Bool) :
    followsFireworksManagementPrinciples strict coordinated false guidance = false := by
  simp [followsFireworksManagementPrinciples]

example : followsFireworksManagementPrinciples true true true true = true := by decide
example : followsFireworksManagementPrinciples true true false true = false := by decide

/- 原文
第六条　市、县（区）人民政府应急、公安、市场监管等有关行政主管部门以及乡镇人民政府、街道办事处，应当建立健全监督检查制度，加强对烟花爆竹销售、燃放的日常检查。
市、县（区）人民政府应急、公安、市场监管等有关行政主管部门应当建立健全烟花爆竹销售、燃放管理执法信息互通共享机制，及时通报相关行政执法信息和行政管理信息；根据需要可以组织开展烟花爆竹销售、燃放管理重大专项执法行动。
-/

/- 监督检查与执法信息共享。有关主管部门和乡镇政府、街道办事处均负日常检查职责，信息共享义务另由有关主管部门承担 -/
def fireworksAdministrativeDuties (competentDepartment townOrSubdistrict : Bool) : Bool × Bool :=
  (competentDepartment || townOrSubdistrict, competentDepartment)

theorem townHasDailyInspectionDuty (department : Bool) : (fireworksAdministrativeDuties department true).1 = true := by
  simp [fireworksAdministrativeDuties]

example : fireworksAdministrativeDuties true false = (true, true) := by decide
example : fireworksAdministrativeDuties false true = (true, false) := by decide

/- 原文
第十二条　市、县（区）人民政府应当向社会公告禁止燃放烟花爆竹、限制燃放烟花爆竹的区域和时间。
市、县（区）人民政府可以根据国家、自治区有关规定和本地实际情况对禁止燃放烟花爆竹的区域、限制燃放烟花爆竹的区域和时间进行调整，并向社会公布。
-/

/- 公告义务。市级和县区级政府负区域与时间的公告义务，作出调整后也须公布 -/
def fireworksPublicationDuties (cityGovernment districtOrCountyGovernment hasAdjusted : Bool) : Bool × Bool :=
  (cityGovernment || districtOrCountyGovernment, (cityGovernment || districtOrCountyGovernment) && hasAdjusted)

theorem districtAdjustmentMustBePublished (city : Bool) : fireworksPublicationDuties city true true = (true, true) := by
  simp [fireworksPublicationDuties]

example : fireworksPublicationDuties false true true = (true, true) := by decide
example : fireworksPublicationDuties true false false = (true, false) := by decide

/- 原文
第十四条　在重污染天气预警期间，本市行政区域内禁止燃放烟花爆竹。
市人民政府应当及时发布重污染天气预警信息，并提示公众在此期间不得燃放烟花爆竹。
污染天气预警期间需要禁止燃放烟花爆竹的，由市、县（区）人民政府决定，并向社会公告。
-/

/- 预警信息公开。重污染天气预警期间市政府须及时发布预警并提示公众遵守禁放要求，政府决定禁放时向社会公告 -/
def pollutionWarningCommunicationDuties (heavyPollutionWarning governmentBanDecision : Bool) :
    Bool × Bool × Bool :=
  (heavyPollutionWarning, heavyPollutionWarning, governmentBanDecision)

theorem heavyPollutionWarningRequiresPublicationAndReminder (decision : Bool) :
    pollutionWarningCommunicationDuties true decision = (true, true, decision) := by
  rfl

example : pollutionWarningCommunicationDuties true true = (true, true, true) := by decide
example : pollutionWarningCommunicationDuties false true = (false, false, true) := by decide

/- 原文
第二十一条　鼓励村（居）民委员会和业主委员会依法将燃放烟花爆竹的相关内容纳入村规民约、居民公约、管理规约。
在禁止燃放烟花爆竹的区域、地点以外，村（居）民委员会和业主委员会可以召集村民会议、居民会议、业主大会，就本居住区域燃放烟花爆竹有关事项依法制定规约，约定本村（社区）、住宅小区内允许或者禁止燃放烟花爆竹的区域、地点和时间，并组织监督实施。
-/

/- 基层自治规约。鼓励有关委员会依法将相关事项纳入规约，禁放区域地点以外可召集相应会议依法制定居住区域规约 -/
def mayConveneMeetingForLocalFireworksRules
    (listedCommittee outsideProhibitedAreasAndPlaces : Bool) : Bool :=
  listedCommittee && outsideProhibitedAreasAndPlaces

theorem localRuleMeetingAuthorityRequiresOutsideProhibitedArea (listedCommittee : Bool) :
    mayConveneMeetingForLocalFireworksRules listedCommittee false = false := by
  simp [mayConveneMeetingForLocalFireworksRules]

example : mayConveneMeetingForLocalFireworksRules true true = true := by decide
example : mayConveneMeetingForLocalFireworksRules true false = false := by decide

/- 原文
第二十九条　市、县（区）人民政府应急部门、公安部门以及其他有关行政管理部门的工作人员，在烟花爆竹管理工作中有下列行为之一的，责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）不依法发放行政许可证的；
（二）不受理、不及时调查处理举报的；
（三）不依法查处违法销售、燃放烟花爆竹的行为的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 工作人员责任。列举行为触发责令改正，情节严重及构成犯罪时分别依法承担相应责任 -/
def fireworksOfficialAccountability (listedMisconduct serious constitutesCrime : Bool) : Bool × Bool × Bool :=
  (listedMisconduct, listedMisconduct && serious, listedMisconduct && constitutesCrime)

theorem seriousMisconductRequiresCorrectionAndDiscipline (crime : Bool) : fireworksOfficialAccountability true true crime = (true, true, crime) := by
  rfl

example : fireworksOfficialAccountability true true true = (true, true, true) := by decide
example : fireworksOfficialAccountability true false false = (true, false, false) := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市销售燃放烟花爆竹管理条例»
