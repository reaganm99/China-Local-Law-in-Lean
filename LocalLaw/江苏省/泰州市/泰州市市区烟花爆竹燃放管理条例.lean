import Std

/- 《泰州市市区烟花爆竹燃放管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例»

/- 原文
第十四条　在禁止燃放烟花爆竹区域内的宾馆、酒店经营者应当承担下列烟花爆竹燃放管理责任：
（一）在醒目位置明示禁止燃放烟花爆竹。
（二）事先向消费者告知禁止燃放烟花爆竹的有关规定。
（三）对在其市容环境卫生责任区内燃放烟花爆竹的行为予以劝阻；对不听劝阻的，及时向公安机关报告。
-/

/- 第十四条第一、二项经营者的告示和事先告知义务。位于禁放区域内的宾馆和酒店经营者须在醒目位置明示禁放，并事先向消费者告知有关规定 -/
def lodgingNoticeRequirementsMet (coveredLodging : Bool)
    (prominentSign advanceNotice : Bool) : Prop :=
  coveredLodging = true → prominentSign = true ∧ advanceNotice = true

theorem coveredLodgingNeedsBothNotices (sign notice : Bool) :
    lodgingNoticeRequirementsMet true sign notice ↔
      sign = true ∧ notice = true := by
  simp [lodgingNoticeRequirementsMet]

example : lodgingNoticeRequirementsMet true true true := by
  simp [lodgingNoticeRequirementsMet]
example : ¬ lodgingNoticeRequirementsMet true true false := by
  simp [lodgingNoticeRequirementsMet]
example : ¬ lodgingNoticeRequirementsMet true false true := by
  simp [lodgingNoticeRequirementsMet]

/- 原文
第十六条　任何单位和个人发现违反本条例规定销售、燃放烟花爆竹，有权进行劝阻，或者向公安机关、应急管理等部门举报。
公安机关、应急管理等部门接到举报后，应当及时查处，查证属实的，可以给予举报人奖励。
-/

/- 第十六条第二款受理机关查处及举报奖励。有关部门接到举报后应及时查处，查证属实的可以给予奖励 -/
def reportResponse (received verified : Bool) : Bool × Bool :=
  (received, received && verified)

theorem receivedReportsRequireTimelyHandling (verified : Bool) :
    (reportResponse true verified).1 = true := by
  rfl

example : reportResponse true true = (true, true) := by decide
example : reportResponse true false = (true, false) := by decide
example : reportResponse false false = (false, false) := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例»


/- 《泰州市市区烟花爆竹燃放管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例».Extra8

/- 原文
第八条　禁止在下列地点燃放烟花爆竹：
（一）文物保护单位、展览馆、纪念馆、图书馆、博物馆、档案馆等公共文化场所；
（二）党政机关、事业单位驻地；
（三）幼儿园、学校、医疗机构、敬老院、儿童福利院；
（四）商品交易市场，住宅小区；
（五）城市机动车道、非机动车道、人行道以及城市快速路沿线；
（六）车站、码头等交通枢纽以及铁路线路安全保护区内；
（七）城市绿地、河道，饮用水水源保护区；
（八）易燃易爆物品生产、储存单位和销售场所，输气（油）设施，架空电力线和通讯线路、有线广播线下方以及输变电设施安全保护区内；
（九）法律、法规规定的禁止燃放烟花爆竹的其他地点。
前款规定禁止燃放烟花爆竹的地点，由公安机关设置明显的警示标志。
-/

/- 禁放场所及公示责任。所列场所及其他依法禁放地点由公安机关设置醒目警示标志 -/
inductive Venue where
  | publicCulture | publicAgency | educationMedicalCare | marketOrHousing
  | roadOrWalkway | transportOrRailProtection | greenSpaceRiverOrSource
  | regulatedHazardOrUtilitySite | otherwise

def venueRestricted (venue : Venue) (otherLawProhibits : Bool) : Bool :=
  match venue with
  | .otherwise => otherLawProhibits
  | _ => true

def policeSignsDutyMet (venue : Venue) (otherLawProhibits visibleSign : Bool) : Bool :=
  !venueRestricted venue otherLawProhibits || visibleSign

theorem publicCultureSiteRequiresSign (otherLawProhibits visibleSign : Bool) :
    policeSignsDutyMet .publicCulture otherLawProhibits visibleSign = visibleSign := rfl

example : policeSignsDutyMet .marketOrHousing false false = false := by decide
example : policeSignsDutyMet .otherwise false false = true := by decide

/- 原文
第九条　禁止在下列时段内燃放烟花爆竹：
（一）中考、高考期间；
（二）市人民政府发布的重污染天气预警期间；
（三）市、区人民政府发布的重大活动保障期间。
-/

/- 禁放时段。中高考、依法发布的市级重污染预警和市区政府重大活动保障期间分别触发禁放 -/
def periodProhibited (entranceExam cityPollutionAlert cityOrDistrictEventProtection : Bool) : Bool :=
  entranceExam || cityPollutionAlert || cityOrDistrictEventProtection

theorem examPeriodProhibits (alert event : Bool) :
    periodProhibited true alert event = true := rfl

example : periodProhibited false true false = true := by decide
example : periodProhibited false false false = false := by decide

/- 原文
第十条　在禁止燃放烟花爆竹的区域、地点和时段外，每日六时至二十二时可以燃放烟花爆竹，其他时间不得燃放。农历腊月二十三至正月十八燃放烟花爆竹不受上述时间的限制。
-/

/- 区域地点时段前置条件。日常钟点限制及节期例外均以区域、地点及其他禁放时段条件为前提 -/
def timeRuleAllows (prohibitedArea prohibitedVenue prohibitedPeriod regularHours festival : Bool) : Bool :=
  !(prohibitedArea || prohibitedVenue || prohibitedPeriod) && (regularHours || festival)

theorem festivalDoesNotOverrideAreaRestriction (venue period hours : Bool) :
    timeRuleAllows true venue period hours true = false := rfl

example : timeRuleAllows false false false false true = true := by decide
example : timeRuleAllows false false false false false = false := by decide

/- 原文
第十二条　在禁止燃放烟花爆竹的区域内，禁止任何单位和个人销售烟花爆竹。
在禁止燃放烟花爆竹的区域内，本条例施行前已经核发、尚在有效期内的《烟花爆竹经营（批发）许可证》《烟花爆竹经营（零售）许可证》，由原发证部门依法撤回并给予补偿。
-/

/- 销售限制和许可证补偿。禁放区域内禁止销售，原发证部门应依法撤回施行前核发且尚有效的经营许可证并补偿 -/
inductive SalesPermit where
  | wholesale | retail | other

def salesProhibited (restrictedArea : Bool) : Prop := restrictedArea = true

def withdrawalAndCompensationDue (area preEffective stillValid : Bool) (license : SalesPermit) : Bool :=
  area && preEffective && stillValid &&
    (match license with | .other => false | _ => true)

theorem expiredLicenseExcluded (area pre : Bool) (license : SalesPermit) :
    withdrawalAndCompensationDue area pre false license = false := by
  simp [withdrawalAndCompensationDue]

example : withdrawalAndCompensationDue true true true .retail = true := by decide
example : withdrawalAndCompensationDue true false true .wholesale = false := by decide

/- 原文
第十五条　从事婚庆、生日、庆典等礼仪服务的经营者在禁止燃放烟花爆竹的区域内提供服务的，应当告知服务对象禁止燃放烟花爆竹的有关规定，并不得为服务对象提供购买、燃放烟花爆竹的相关服务。
-/

/- 礼仪经营者义务。禁放区内提供礼仪服务时应告知相关规定，并不得提供购买或燃放相关服务 -/
def etiquetteServiceCompliant (inRestrictedArea isEtiquetteService notified purchaseService
    dischargeService : Bool) : Bool :=
  !(inRestrictedArea && isEtiquetteService) || (notified && !purchaseService && !dischargeService)

theorem noticeDoesNotExcusePurchaseService (dischargeService : Bool) :
    etiquetteServiceCompliant true true true true dischargeService = false := rfl

example : etiquetteServiceCompliant true true true false false = true := by decide
example : etiquetteServiceCompliant true true false false false = false := by decide

/- 原文
第二十条　负有烟花爆竹燃放管理职责的部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
-/

/- 管理责任。有管理职责的部门和工作人员违规且有失职、滥权、徇私舞弊之一时依法处分 -/
def disciplinaryGround (managementDuty violatesRule negligence abuse favoritism : Bool) : Bool :=
  managementDuty && violatesRule && (negligence || abuse || favoritism)

theorem managementDutyRequired (violation negligence abuse favoritism : Bool) :
    disciplinaryGround false violation negligence abuse favoritism = false := rfl

example : disciplinaryGround true true false false true = true := by decide
example : disciplinaryGround true true false false false = false := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例».Extra8


/- 《泰州市市区烟花爆竹燃放管理条例》
泰州市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a
-/

namespace LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例».Extra3

/- 原文
第三条　本条例所称烟花爆竹，是指用火药制成的，能产生烟光、声响的各种烟花、鞭炮和礼花弹等制品。
-/

/- 术语定义的列举范围。条文明列烟花、鞭炮和礼花弹，并以“等”保留同类制品的纳入空间。模型接收经外部确认的其余法定要件及同类性，仅判断术语范围。 -/
inductive StatutoryProductClass where
  | fireworks | firecrackers | festivalDisplayShells | unlisted
  deriving DecidableEq

inductive TermScope where
  | expresslyEnumerated | coveredByOpenList | outsideDefinition | undetermined
  deriving DecidableEq

def articleThreeTermScope (category : StatutoryProductClass)
    (otherRequirements similarToEnumerated : Option Bool) : TermScope :=
  match otherRequirements with
  | some false => .outsideDefinition
  | none => .undetermined
  | some true =>
    match category with
    | .fireworks | .firecrackers | .festivalDisplayShells => .expresslyEnumerated
    | .unlisted =>
      match similarToEnumerated with
      | some true => .coveredByOpenList
      | some false => .outsideDefinition
      | none => .undetermined

theorem unlistedTermRequiresConfirmedSimilarity (otherRequirements similarToEnumerated : Option Bool) :
    articleThreeTermScope .unlisted otherRequirements similarToEnumerated = .coveredByOpenList ↔
      otherRequirements = some true ∧ similarToEnumerated = some true := by
  cases otherRequirements with
  | none => simp [articleThreeTermScope]
  | some precondition =>
    cases precondition <;> cases similarToEnumerated <;> simp [articleThreeTermScope]
    rename_i similarity
    cases similarity <;> decide

example : articleThreeTermScope .firecrackers (some true) none = .expresslyEnumerated := by decide
example : articleThreeTermScope .unlisted (some true) (some true) = .coveredByOpenList := by decide
example : articleThreeTermScope .unlisted (some true) none = .undetermined := by decide
example : articleThreeTermScope .unlisted (some true) (some false) = .outsideDefinition := by decide
example : articleThreeTermScope .fireworks (some false) none = .outsideDefinition := by decide
example : articleThreeTermScope .fireworks none none = .undetermined := by decide

end LocalLaw.«江苏省».«泰州市».«泰州市市区烟花爆竹燃放管理条例».Extra3
