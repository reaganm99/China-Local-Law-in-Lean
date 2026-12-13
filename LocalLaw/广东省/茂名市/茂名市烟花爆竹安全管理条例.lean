import Std

/- 《茂名市烟花爆竹安全管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市烟花爆竹安全管理条例»

/- 原文
第一条　为了加强烟花爆竹安全管理，保障公共安全和人身、财产安全，保护和改善环境，根据《中华人民共和国生态环境法典》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例旨在加强管理，维护公共安全与人身、财产安全，并保护和改善环境。 -/
def safetyRegulationAims (manage publicSafety personalSafety propertySafety protect improve : Bool) : Bool :=
  manage && publicSafety && personalSafety && propertySafety && protect && improve

theorem environmental_improvement_part_of_aims (manage publicSafety personal property protect : Bool) :
    safetyRegulationAims manage publicSafety personal property protect false = false := by
  simp [safetyRegulationAims]

example : safetyRegulationAims true true true true true true = true := by decide
example : safetyRegulationAims true true false true true true = false := by decide

/- 原文
第五条　国家机关、社会团体、企事业单位和其他组织应当做好本单位烟花爆竹安全管理工作，对违反烟花爆竹安全管理的行为及时劝阻、制止。
居民委员会、村民委员会等单位，应当协助做好本区域内烟花爆竹安全管理工作，加强宣传和教育。
-/

/- 第二款。居民委员会、村民委员会等单位应协助本区域安全管理并加强宣传和教育。 -/
def committeeDuties (assists publicizes educates : Bool) : Bool :=
  assists && publicizes && educates

theorem publicity_requires_education_as_well (assists : Bool) :
    committeeDuties assists true false = false := by
  simp [committeeDuties]

example : committeeDuties true true true = true := by decide
example : committeeDuties false true true = false := by decide

/- 原文
第十九条　市、区（县级市）人民政府可以根据实际情况划定禁止燃放烟花爆竹的区域，并可以根据本行政区域的实际情况予以调整。划定和调整禁止燃放区域应当向社会公布。
-/

/- 第二句。划定和调整禁止燃放区域均应向社会公布。 -/
def publicationCompliance (designates adjusts published : Bool) : Bool :=
  !(designates || adjusts) || published

theorem adjustment_alone_requires_publication (published : Bool) :
    publicationCompliance false true published = published := by
  simp [publicationCompliance]

example : publicationCompliance true false true = true := by decide
example : publicationCompliance true false false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市烟花爆竹安全管理条例»


/- 《茂名市烟花爆竹安全管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市烟花爆竹安全管理条例».Extra4

/- 原文
第四条　应急管理部门负责烟花爆竹的安全生产监督管理，依法查处非法生产、经营、储存烟花爆竹的行为，承担烟花爆竹安全管理联席会议的日常工作。
公安部门负责烟花爆竹的公共安全管理，依法查处非法运输和违法燃放烟花爆竹的行为。
城管执法、交通运输、市场监管、生态环境、住房城乡建设、民政、教育等部门按照职责分工，共同做好烟花爆竹安全管理相关工作。
-/

/- 第一、二款的分工。应急管理部门负责安全生产监督、查处非法生产经营储存并承担联席会议日常工作；公安部门负责公共安全及查处非法运输和违法燃放 -/
inductive ManagementMatter where
  | productionSafety
  | unlawfulProduction
  | unlawfulTrade
  | unlawfulStorage
  | jointMeetingDailyWork
  | publicSafety
  | unlawfulTransport
  | unlawfulDischarge
  deriving DecidableEq

inductive CompetentOffice where
  | emergencyManagement
  | police
  deriving DecidableEq

def responsibleOffice : ManagementMatter → CompetentOffice
  | .productionSafety | .unlawfulProduction | .unlawfulTrade | .unlawfulStorage |
    .jointMeetingDailyWork => .emergencyManagement
  | .publicSafety | .unlawfulTransport | .unlawfulDischarge => .police

theorem unlawfulUsePolice : responsibleOffice .unlawfulDischarge = .police := rfl

example : responsibleOffice .jointMeetingDailyWork = .emergencyManagement := by decide
example : responsibleOffice .unlawfulStorage ≠ .police := by decide

/- 原文
第十条　禁止在下列区域和场所设置烟花爆竹零售点：
（一）禁止燃放烟花爆竹的区域和场所；
（二）消防车辆无法顺畅到达的区域；
（三）居民集中居住小区内，以及桥下与涵洞内；
（四）有居住场所，或者地下、室内、上方有输送石油、天然气等易燃易爆物质管道的建筑物内；
（五）地下及半地下室内；
（六）电压高于1kV的电力线路下方。
-/

/- 第一、二、三、五项的行政区位限制。禁放区域或场所、消防车辆无法顺畅到达的区域、居民集中居住小区内、桥下涵洞及地下或半地下室内不得设零售点 -/
def retailSiteBarred (dischargeBan fireVehicleAccess residentialComplex underBridge
    inCulvert underground semiUnderground : Bool) : Bool :=
  dischargeBan || !fireVehicleAccess || residentialComplex || underBridge ||
    inCulvert || underground || semiUnderground

theorem noRetailInDischargeBanArea (a b c d e f : Bool) :
    retailSiteBarred true a b c d e f = true := rfl

example : retailSiteBarred false true false false false false true = true := by decide
example : retailSiteBarred false true false false false false false = false := by decide

/- 原文
第十一条　符合《烟花爆竹安全管理条例》及其他有关规定条件的，可以向市应急管理部门提出申请，依法取得《烟花爆竹经营（批发）许可证》。
符合《烟花爆竹安全管理条例》及其他有关规定条件的，可以向所在区（县级市）应急管理部门提出申请，依法取得《烟花爆竹经营（零售）许可证》。
-/

/- 两款申请渠道。符合法定条件可申请批发或零售许可证，批发申请向市应急管理部门提出，零售申请向所在区（县级市）应急管理部门提出 -/
inductive TradePermit where
  | wholesale
  | retail

inductive EmergencyOffice where
  | municipal
  | localDistrictOrCountyCity
  deriving DecidableEq

def applicationOffice (legallyEligible : Bool) (permit : TradePermit) : Option EmergencyOffice :=
  if legallyEligible then
    match permit with
    | .wholesale => some .municipal
    | .retail => some .localDistrictOrCountyCity
  else none

theorem retailApplicationGoesToLocalOffice :
    applicationOffice true .retail = some .localDistrictOrCountyCity := rfl

example : applicationOffice true .wholesale = some .municipal := by decide
example : applicationOffice false .retail = none := by decide

/- 原文
第十六条　烟花爆竹批发企业仓库储存的烟花爆竹品种、规格和数量，不得超过国家标准或者行业标准核定的危险等级和核定限量。
禁止在《烟花爆竹经营（零售）许可证》载明的经营场所以外储存烟花爆竹。
烟花爆竹零售点存放的烟花爆竹品种和数量，不得超过《烟花爆竹经营（零售）许可证》载明的范围和限量。
-/

/- 第二、三款的零售许可限制。零售储存只能在许可证载明场所内，且存放品种及数量须分别符合许可证范围和限量 -/
def licensedRetailStorage (atLicensedSite licensedVariety : Bool)
    (storedQuantity licensedLimit : Nat) : Bool :=
  atLicensedSite && licensedVariety && decide (storedQuantity ≤ licensedLimit)

theorem licensedSiteNotSufficient (variety : Bool) (quantity limit : Nat) :
    licensedRetailStorage true variety quantity limit = true ↔
      variety = true ∧ quantity ≤ limit := by
  simp [licensedRetailStorage]

example : licensedRetailStorage true true 10 10 = true := by decide
example : licensedRetailStorage true true 11 10 = false := by decide

/- 原文
第二十条　除法律、法规规定的场所外，还禁止在下列场所燃放烟花爆竹：
（一）党政机关办公区域；
（二）石油化工等易燃易爆物品生产、储存、经营单位及其周边一百米范围内；
（三）军事设施、输油气管道设施、架空电力线路、架空通信线路、环境监测设施安全保护区内；
（四）市、区（县级市）人民政府规定的禁止燃放烟花爆竹的其他场所。
-/

/- 第一、四项的行政场所类别。党政机关办公区域和市、区（县级市）政府另定的禁放场所均属于本条增列的禁放场所 -/
def administrativeDischargeSiteBan (partyGovernmentOffice municipalDesignation
    districtOrCountyCityDesignation : Bool) : Bool :=
  partyGovernmentOffice || municipalDesignation || districtOrCountyCityDesignation

theorem designatedPremisesCovered (office : Bool) :
    administrativeDischargeSiteBan office true false = true ∧
    administrativeDischargeSiteBan office false true = true := by
  cases office <;> decide

example : administrativeDischargeSiteBan false false true = true := by decide
example : administrativeDischargeSiteBan false false false = false := by decide

/- 原文
第二十一条　禁止单位或个人私自燃放按照国家标准规定应当由专业人员燃放的烟花爆竹。
-/

/- 私自燃放禁令。对国家标准规定须由专业人员燃放的烟花爆竹，单位及个人均不得私自燃放 -/
def privateDischargeBarred (requiresProfessional privateDischarge : Bool) : Bool :=
  requiresProfessional && privateDischarge

theorem privateUseProhibitedWhenProfessionalRequired (p : Bool) :
    privateDischargeBarred true p = p := rfl

example : privateDischargeBarred true true = true := by decide
example : privateDischargeBarred false true = false := by decide

/- 原文
第二十七条　在禁止燃放烟花爆竹的区域和场所，从事餐饮、住宿、婚庆典礼、殡葬等服务的单位和个人，不得提供燃放烟花爆竹有关服务。发现违法燃放烟花爆竹行为的，可以进行劝阻，劝阻无效的，及时报告属地公安部门处理。
-/

/- 服务禁令和劝阻无效的报告。禁放区域内相关服务主体不得提供燃放服务，发现违法燃放可劝阻，劝阻无效应及时报属地公安 -/
inductive DissuasionResult where
  | notAttempted
  | succeeded
  | failed
  deriving DecidableEq

def serviceDuties (inProhibitedArea providesListedService foundUnlawfulDischarge : Bool)
    (outcome : DissuasionResult) : Bool × Bool :=
  let coveredProvider := inProhibitedArea && providesListedService
  (coveredProvider, coveredProvider && foundUnlawfulDischarge && decide (outcome = .failed))

theorem failedDissuasionTriggersReport :
    serviceDuties true true true .failed = (true, true) := rfl

example : serviceDuties true true true .succeeded = (true, false) := by decide
example : serviceDuties false true true .failed = (false, false) := by decide

/- 原文
第二十八条　烟花爆竹替代性产品的使用应当遵循安全、环保的原则，不得造成大气、噪声等污染。
-/

/- 使用产品的原则和污染限制。使用替代性产品应遵循安全、环保原则，不得造成大气、噪声等污染 -/
def substituteUseCompliant (safe environmentallyResponsible airPollution noisePollution
    otherPollution : Bool) : Bool :=
  safe && environmentallyResponsible && !(airPollution || noisePollution || otherPollution)

theorem noisePollutionViolatesUseRule (s e a o : Bool) :
    substituteUseCompliant s e a true o = false := by
  cases s <;> cases e <;> cases a <;> rfl

example : substituteUseCompliant true true false false false = true := by decide
example : substituteUseCompliant true true false true false = false := by decide

/- 原文
第三十条　负有烟花爆竹安全管理工作职责的部门有下列情形之一的，依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：
（一）不履行烟花爆竹安全管理职责的；
（二）对举报人的举报不及时登记、查处和反馈的；
（三）对不符合法定条件的许可申请予以许可的；
（四）违法实施行政处罚的；
（五）其他滥用职权、玩忽职守、徇私舞弊等情形的。
-/

/- 处分和刑事追究触发条件。负有管理职责的部门存在列举违规情形时，依法处分直接负责的主管人员和其他直接责任人员，构成犯罪时依法追究刑事责任 -/
def accountability (competentDepartment nonperformance untimelyComplaintHandling unlawfulPermit
    unlawfulPenalty abuseNeglectFavoritism directlyResponsible criminal : Bool) : Bool × Bool :=
  let predicate := competentDepartment && directlyResponsible &&
    (nonperformance || untimelyComplaintHandling || unlawfulPermit || unlawfulPenalty ||
      abuseNeglectFavoritism)
  (predicate, predicate && criminal)

theorem disciplineSurvivesNoncriminalMisconduct :
    accountability true false false true false false true false = (true, false) := rfl

example : accountability true false true false false false true true = (true, true) := by decide
example : accountability true false true false false false false true = (false, false) := by decide

end LocalLaw.«广东省».«茂名市».«茂名市烟花爆竹安全管理条例».Extra4
