import Std

/- 《宁波市经营燃放烟花爆竹安全管理规定》
宁波市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市经营燃放烟花爆竹安全管理规定»

/- 原文
第七条　机关、团体、企事业单位和其他组织，应当开展依法、文明、安全燃放烟花爆竹的宣传教育活动。
中小学校应当对学生进行文明、安全燃放烟花爆竹的教育。
广播、电视、报刊等新闻媒体，应当做好烟花爆竹安全管理的公益性宣传教育工作。
基层群众性自治组织应当协助有关部门做好经营、燃放烟花爆竹的安全管理工作，及时向有关部门报告烟花爆竹安全隐患。
-/

/- 第七条前三款宣传教育。按组织、中小学校、新闻媒体三类主体分别建模一般宣传教育、学生教育和公益宣传教育，主体可以兼具多个身份。 -/
structure PublicityDuties where
  generalEducation : Bool
  studentEducation : Bool
  publicInterestEducation : Bool
  deriving DecidableEq

def publicityDuties (isOrganization isPrimaryOrSecondarySchool isNewsMedia : Bool) :
    PublicityDuties :=
  ⟨isOrganization, isPrimaryOrSecondarySchool, isNewsMedia⟩

theorem mediaOrganizationKeepsBothDuties (isPrimaryOrSecondarySchool : Bool) :
    publicityDuties true isPrimaryOrSecondarySchool true =
      ⟨true, isPrimaryOrSecondarySchool, true⟩ := rfl

example : (publicityDuties true false true).publicInterestEducation = true := by decide
example : (publicityDuties true false true).studentEducation = false := by decide
example : (publicityDuties true true false).studentEducation = true := by decide

/- 原文
第十六条　违反本规定受到行政处罚，依照《浙江省公共信用信息管理条例》规定属于不良信息的，应当记入有关单位、个人信用档案。
-/

/- 第十六条行政处罚信用记录。违反本规定受到行政处罚且依法属于不良信息的，须记入有关单位、个人信用档案。 -/
def mustRecordInCreditFile (violation penalized adverseUnderCreditRules : Bool) : Bool :=
  violation && penalized && adverseUnderCreditRules

theorem creditEntryRequiresPenaltyAndClassification (violation penalized adverseUnderCreditRules : Bool)
    (recordRequired : mustRecordInCreditFile violation penalized adverseUnderCreditRules = true) :
    penalized = true ∧ adverseUnderCreditRules = true := by
  simp [mustRecordInCreditFile, Bool.and_eq_true] at recordRequired
  exact ⟨recordRequired.1.2, recordRequired.2⟩

example : mustRecordInCreditFile true true true = true := by decide
example : mustRecordInCreditFile true true false = false := by decide
example : mustRecordInCreditFile true false true = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市经营燃放烟花爆竹安全管理规定»


/- 《宁波市经营燃放烟花爆竹安全管理规定》
宁波市人民代表大会常务委员会 · 索引公布日 2021-04-08，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9b110a49e4
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市经营燃放烟花爆竹安全管理规定».Extra3

/- 原文
第三条　本市海曙区、江北区、鄞州区内实行城市化管理的区域为禁止经营、燃放烟花爆竹地区，具体范围的确定或者调整由市人民政府依法决定，并向社会公告。
县（市）和镇海区、北仑区、奉化区禁止经营、燃放烟花爆竹的区域或者限制经营、燃放烟花爆竹的区域、期限，由当地人民政府根据本地实际依法决定，并向社会公告。
在春节、重大庆典活动或者重大公共活动期间，需要在禁止或者限制经营、燃放烟花爆竹的地区举行焰火燃放活动的，由市或者区县（市）人民政府依法决定，并向社会公告。
-/

/- 区域决定和公告职责。市政府决定或调整三个区内实行城市化管理的禁区具体范围，其他区县（市）对其管辖区域的禁限区和期限依法决定。节庆等特别活动由市或区县（市）政府依法决定。各类决定向社会公告。 -/
inductive AreaDecision where
  | urbanBoundary | localRestriction | specialEvent
inductive GovernmentLevel where
  | municipal | countyLevel
def HasAuthority : AreaDecision → GovernmentLevel → Bool
  | .urbanBoundary, .municipal | .localRestriction, .countyLevel | .specialEvent, _ => true
  | _, _ => false
def MeetsProcedure (decision : AreaDecision) (level : GovernmentLevel)
    (lawful publiclyAnnounced : Bool) : Bool :=
  HasAuthority decision level && lawful && publiclyAnnounced
theorem announcement_required (decision level lawful) :
    MeetsProcedure decision level lawful false = false := by simp [MeetsProcedure]
example : MeetsProcedure .specialEvent .countyLevel true true = true := rfl
example : MeetsProcedure .urbanBoundary .countyLevel true true = false := rfl

/- 原文
第四条　禁止在下列地点燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位；
（四）输变电设施安全保护区内；
（五）机关、中小学校、幼儿园、医疗机构、养老服务机构；
（六）山林、草原等重点防火区；
（七）商品交易市场；
（八）高层建筑；
（九）市和区县（市）人民政府确定并公布的其他地点。
前款规定的禁止燃放烟花爆竹的具体范围，由公安机关会同有关部门划定，并设置警示标志。禁止燃放烟花爆竹地点的有关单位，应当做好本单位的安全看护工作。
-/

/- 法定禁放地点和范围划定职责。枚举本条明确列示的地点类别，其他地点须经有权政府确定并公布。公安机关会同有关部门划定具体范围并设置警示标志，有关单位承担本单位安全看护。 -/
inductive SiteKind where
  | heritage | transportHubOrRailZone | flammableOrExplosiveFacility
  | powerProtectionZone | publicServiceInstitution | firePreventionZone
  | commodityMarket | highRise | other
def ListedSite : SiteKind → Bool → Bool → Bool
  | .other, designated, published => designated && published
  | _, _, _ => true
def BoundaryDutiesMet (policeDelineated consultedDepartments warningSigns : Bool) : Bool :=
  policeDelineated && consultedDepartments && warningSigns
def SiteDutyMet (covered safetyCare : Bool) : Bool := !covered || safetyCare
theorem other_requires_publication (designated : Bool) :
    ListedSite .other designated false = false := by simp [ListedSite]
example : ListedSite .commodityMarket false false = true := rfl
example : BoundaryDutiesMet true false true = false := rfl
example : SiteDutyMet true false = false := rfl

/- 原文
第五条　市人民政府发布重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹。
-/

/- 重污染天气预警期间的禁放条件。市政府发布的重污染天气预警生效期间，禁放规则适用于宁波全市行政区域。 -/
def WarningProhibition (inCity municipalAlertActive : Bool) : Bool :=
  inCity && municipalAlertActive
theorem warning_and_location_required (inCity alert : Bool) :
    WarningProhibition inCity alert = true ↔ inCity = true ∧ alert = true := by
  cases inCity <;> cases alert <;> decide
example : WarningProhibition true true = true := rfl
example : WarningProhibition true false = false := rfl

/- 原文
第八条　烟花爆竹的批发、零售经营业务，由应急管理部门依法予以许可。
应急管理部门应当按照总量控制、保障安全、合理布局的原则设置烟花爆竹零售网点。
烟花爆竹批发经营企业应当在经营许可证规定的区域范围内从事经营活动。
烟花爆竹零售经营者应当在规定的经营时间或者许可的经营期限届满后停止经营，其未销售的烟花爆竹应当由批发企业回购或者代为保管，不得自行存放。
-/

/- 经营许可和经营期限等行政条件。应急管理部门依法许可并按总量控制、保障安全和合理布局设置零售网点。批发须在许可区域内，零售经营时间或许可期限届满后应停止。剩余库存须由批发企业回购或代管，零售经营者不得自行存放。 -/
def PermitCondition (emergencyDepartment lawfulPermit : Bool) : Bool :=
  emergencyDepartment && lawfulPermit
def OutletPlacement (quantityControlled safetyEnsured reasonablyLocated : Bool) : Bool :=
  quantityControlled && safetyEnsured && reasonablyLocated
def WholesaleCondition (permitted withinPermittedArea : Bool) : Bool :=
  permitted && withinPermittedArea
def RetailMustStop (operatingTimeEnded permitPeriodEnded : Bool) : Bool :=
  operatingTimeEnded || permitPeriodEnded
def StockDisposition (hasRemaining wholesalerRepurchased wholesalerHolds selfStored : Bool) : Bool :=
  !hasRemaining || ((wholesalerRepurchased || wholesalerHolds) && !selfStored)
theorem either_expiry_requires_stop (timeTerm permitTerm : Bool)
    (expired : timeTerm = true ∨ permitTerm = true) :
    RetailMustStop timeTerm permitTerm = true := by
  rcases expired with h | h <;> simp [RetailMustStop, h]
example : WholesaleCondition true true = true := rfl
example : RetailMustStop false true = true := rfl
example : StockDisposition true true false true = false := rfl

/- 原文
第十条　应急管理、公安、市场监督管理等部门应当根据烟花爆竹安全质量的国家标准和实际情况，确定禁止在本市经营、燃放的烟花爆竹的种类，经市人民政府批准后予以公布。
-/

/- 禁止种类的确定、批准和公布程序。有关部门按照国家安全质量标准及实际情况确定禁止种类，报市人民政府批准后公布。 -/
def PublicationPrerequisites (departmentsDetermined nationalStandards
    actualCircumstances municipalApproval : Bool) : Bool :=
  departmentsDetermined && nationalStandards && actualCircumstances && municipalApproval
theorem approval_required_for_publication (determined standards circumstances) :
    PublicationPrerequisites determined standards circumstances false = false := by
  simp [PublicationPrerequisites]
example : PublicationPrerequisites true true true true = true := rfl
example : PublicationPrerequisites true true true false = false := rfl

/- 原文
第十五条　单位和个人违法生产、运输、储存烟花爆竹的，由应急管理、公安、市场监督管理、交通运输等部门根据各自职责依照有关法律、法规的规定处理。
-/

/- 违法行为处理的部门职责。对单位或个人被认定的违法生产、运输或储存，由相关部门在职责范围内依法处理。 -/
def AdministrativeHandling (unlawfulProduction unlawfulTransport unlawfulStorage
    withinDepartmentRemit legalBasis : Bool) : Bool :=
  (unlawfulProduction || unlawfulTransport || unlawfulStorage) &&
    withinDepartmentRemit && legalBasis
theorem no_handling_outside_remit (production transport storage basis : Bool) :
    AdministrativeHandling production transport storage false basis = false := by
  simp [AdministrativeHandling]
example : AdministrativeHandling false true false true true = true := rfl
example : AdministrativeHandling true false false false true = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市经营燃放烟花爆竹安全管理规定».Extra3
