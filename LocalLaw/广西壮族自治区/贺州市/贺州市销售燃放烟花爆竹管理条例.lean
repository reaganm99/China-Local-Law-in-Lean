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


/- 《贺州市销售燃放烟花爆竹管理条例》
贺州市人民代表大会常务委员会 · 索引公布日 2023-12-07，施行日 2023-12-15
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市销售燃放烟花爆竹管理条例».Extra9

/- 原文
第九条　本条例第八条规定区域以外的下列地点，禁止燃放烟花爆竹：
（一）国家机关办公场所；
（二）文物保护单位、博物馆、档案馆、图书馆、文化馆、纪念馆；
（三）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
（四）加油（气）站、液化石油气站、油库、停车场、粮食储备仓库、物流仓储以及其他生产、经营、储存易燃、易爆物品的单位；
（五）天然气输送管道、输变电设施安全保护区内；
（六）幼儿园、学校、医疗机构、养老机构；
（七）山林、草场等重点防火区；
（八）自然保护区、国家森林公园、饮用水水源一级保护区；
（九）城市广场、集贸市场、地下商业街、步行街等人员密集的公共场所；
（十）隧道、桥梁（含立交桥、过街天桥）、地下管道、地下人行道、防空洞、竖井；
（十一）法律、法规、规章以及市、县（区）人民政府规定禁止燃放烟花爆竹的其他地点。
前款规定禁止燃放烟花爆竹的地点，县（区）人民政府应当组织设置明显的禁止燃放烟花爆竹警示标识。
-/

/- 第二款。条例第九条第一款所列禁放地点由县（区）人民政府组织设置明显警示标识。 -/
def warningDuty (outsideArticleEight listedSite : Bool) : Bool :=
  outsideArticleEight && listedSite

theorem warningDutyAtListedSite (outsideArticleEight listedSite : Bool)
    (outside : outsideArticleEight = true) (listed : listedSite = true) :
    warningDuty outsideArticleEight listedSite = true := by
  simp [warningDuty, outside, listed]

example : warningDuty true true = true := by decide
example : warningDuty false true = false := by decide

/- 原文
第十条　下列区域限制燃放烟花爆竹：
（一）西湾街道、黄田镇所辖区域中除第八条第一项规定的禁止燃放烟花爆竹区域以外的区域。
（二）贺街镇、莲塘镇、鹅塘镇、沙田镇、望高镇、羊头镇所辖区域中除禁止燃放烟花爆竹区域以外的区域。
（三）市、县（区）人民政府确定限制燃放烟花爆竹的其他区域。
-/

/- 第十条。不同街镇分别排除第八条第一项禁放区域或全部禁放区域，政府另行确定的限放区域单独列入。 -/
def restrictedArea (firstLocality secondLocality articleEightFirst prohibited
    separatelyDesignated : Bool) : Bool :=
  (firstLocality && !articleEightFirst) ||
    (secondLocality && !prohibited) || separatelyDesignated

theorem firstLocalityExcludesArticleEightFirst :
    restrictedArea true false true true false = false := by decide

example : restrictedArea true false false false false = true := by decide
example : restrictedArea false true false true false = false := by decide
example : restrictedArea false false false false true = true := by decide

/- 原文
第十一条　在禁止燃放烟花爆竹的区域和地点，任何时段不得燃放烟花爆竹。
限制燃放烟花爆竹区域内，在下列时间准许燃放烟花爆竹，其他时间不得燃放：
（一）农历除夕、正月初一；
（二）农历正月初二至初六以及正月十五每日的上午7时至晚上12时；
（三）壮族“三月三”、清明节和中秋节假日期间。
-/

/- 第十一条。禁放区始终禁止。限放区只有所列节日全天、特定农历日的法定时段或指定节日假期内准许。 -/
def articleElevenAllows (prohibited restricted eveOrFirstDay appliesDailyWindow
    insideDailyWindow designatedHoliday : Bool) : Bool :=
  !prohibited && restricted &&
    (eveOrFirstDay || (appliesDailyWindow && insideDailyWindow) || designatedHoliday)

theorem prohibitedAreaOverridesTime (restricted eveOrFirstDay appliesDailyWindow
    insideDailyWindow designatedHoliday : Bool) :
    articleElevenAllows true restricted eveOrFirstDay appliesDailyWindow
      insideDailyWindow designatedHoliday = false := by
  rfl

example : articleElevenAllows false true false true true false = true := by decide
example : articleElevenAllows false true false true false false = false := by decide

/- 原文
第十五条　在禁止燃放烟花爆竹的区域、地点不得销售烟花爆竹。
在禁止燃放烟花爆竹的区域、地点以外，烟花爆竹的零售经营布点，由县（区）人民政府应急部门按照保障安全、统一规划、合理布局、严格控制的原则确定。
从事烟花爆竹批发的企业、零售经营者不得销售非法生产、经营的烟花爆竹。
-/

/- 第一款、第二款的布点机关、第三款。禁放区域和地点不得销售。县（区）人民政府应急部门确定其外零售布点。批发企业和零售经营者不得销售非法生产或经营的烟花爆竹。 -/
def articleFifteenBarsSale (prohibitedSite wholesalerOrRetailer
    illegallyProduced illegallyMarketed : Bool) : Bool :=
  prohibitedSite || (wholesalerOrRetailer && (illegallyProduced || illegallyMarketed))

def countyEmergencyDeterminesRetailSite (prohibitedSite : Bool) : Bool :=
  !prohibitedSite

theorem saleProhibitedAtRestrictedSite (seller produced marketed : Bool) :
    articleFifteenBarsSale true seller produced marketed = true := by rfl

example : articleFifteenBarsSale false true false true = true := by decide
example : articleFifteenBarsSale false true false false = false := by decide
example : countyEmergencyDeterminesRetailSite false = true := by decide
example : countyEmergencyDeterminesRetailSite true = false := by decide

/- 原文
第十六条　从事烟花爆竹批发的企业应当向市人民政府应急部门提出申请，取得《烟花爆竹经营（批发）许可证》。
从事烟花爆竹批发的企业不得向未取得零售许可证的单位或者个人销售烟花爆竹。
-/

/- 第十六条。批发经营须向市人民政府应急部门提出申请并取得批发许可证，批发企业不得向未取得零售许可证的单位或个人销售。 -/
def wholesaleRequirementsMet (appliedToCityEmergency hasWholesaleLicense : Bool) : Bool :=
  appliedToCityEmergency && hasWholesaleLicense

def wholesaleSaleBarred (wholesaler buyerHasRetailLicense : Bool) : Bool :=
  wholesaler && !buyerHasRetailLicense

theorem unlicensedBuyerBarsWholesaleSale : wholesaleSaleBarred true false = true := by
  decide

example : wholesaleSaleBarred true true = false := by decide
example : wholesaleRequirementsMet true true = true := by decide
example : wholesaleRequirementsMet false true = false := by decide

/- 原文
第十七条　从事烟花爆竹零售的经营者应当具备法定条件，向县（区）人民政府应急部门提出申请，取得《烟花爆竹经营（零售）许可证》，并按照经营许可证许可的范围和地点从事烟花爆竹经营活动。
从事烟花爆竹零售的经营者不得销售按照国家标准规定应当由专业人员燃放的烟花爆竹。
烟花爆竹零售点应当设置明显的禁止烟火和禁止燃放烟花爆竹等安全警示标志。
-/

/- 第一款、第二款。零售经营须符合法定条件并向县（区）人民政府应急部门申请、取得许可证，在许可范围和地点经营。零售经营者不得销售国家标准规定应由专业人员燃放的产品。 -/
def retailRequirementsMet (legalConditions appliedToCountyEmergency licensed
    inLicensedScope inLicensedSite : Bool) : Bool :=
  legalConditions && appliedToCountyEmergency && licensed && inLicensedScope && inLicensedSite

def retailSaleBarred (retailer requiresProfessionalUnderNationalStandard : Bool) : Bool :=
  retailer && requiresProfessionalUnderNationalStandard

theorem retailOutsideLicensedSiteFails (conditions application license scope : Bool) :
    retailRequirementsMet conditions application license scope false = false := by
  simp [retailRequirementsMet]

example : retailRequirementsMet true true true true true = true := by decide
example : retailRequirementsMet true true true false true = false := by decide
example : retailSaleBarred true true = true := by decide
example : retailSaleBarred true false = false := by decide

/- 原文
第二十条　在禁止燃放烟花爆竹的区域、地点、时间之外燃放烟花爆竹的，燃放单位和个人应当在燃放后进行现场检查，及时灭除燃放遗留的火种，并妥善处理燃放的残留物。
-/

/- 现场检查义务。在禁放区域、地点及时间之外燃放后，燃放单位和个人须进行现场检查。 -/
def postEventInspectionRequired (prohibitedArea prohibitedSite prohibitedTime
    eventOccurred : Bool) : Bool :=
  !prohibitedArea && !prohibitedSite && !prohibitedTime && eventOccurred

theorem inspectionRequiredAfterTrigger :
    postEventInspectionRequired false false false true = true := by decide

example : postEventInspectionRequired false false false true = true := by decide
example : postEventInspectionRequired false false true true = false := by decide
example : postEventInspectionRequired false false false false = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市销售燃放烟花爆竹管理条例».Extra9
