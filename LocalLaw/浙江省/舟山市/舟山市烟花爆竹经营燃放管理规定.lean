import Std

/- 《舟山市烟花爆竹经营燃放管理规定》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市烟花爆竹经营燃放管理规定»

/- 原文
第六条　从事烟花爆竹经营活动，应当取得烟花爆竹经营许可证，在核准的地点、时间经营。
-/

/- 经营许可合规。本条要求取得经营许可证，并符合核准地点和时间。 -/
def operationCompliance (licensed approvedPlace approvedTime : Bool) : Bool :=
  licensed && approvedPlace && approvedTime

theorem operationComplianceRequiresLicense (place time : Bool) :
    operationCompliance false place time = false := rfl

example : operationCompliance true true true = true := rfl
example : operationCompliance true false true = false := rfl

/- 原文
第十二条　婚庆、殡葬服务提供者应当告知服务对象燃放烟花爆竹的规定，并遵守下列规定：
（一）不得在禁止燃放烟花爆竹的地点、时间提供燃放服务；
（二）不得为非法燃放烟花爆竹提供协助或者便利。
倡导使用安全、环保的方式替代燃放烟花爆竹。
-/

/- 服务对象告知。婚庆、殡葬服务提供者应告知服务对象有关规定。本模型限于告知义务。 -/
inductive ServiceKind where
  | wedding | funeral | other

def noticeRequired (kind : ServiceKind) (isClient : Bool) : Bool :=
  match kind with
  | .wedding | .funeral => isClient
  | .other => false

theorem noticeRequiredForCoveredServices :
    noticeRequired .wedding true = true ∧ noticeRequired .funeral true = true :=
  ⟨rfl, rfl⟩

example : noticeRequired .funeral true = true := rfl
example : noticeRequired .wedding false = false := rfl

end LocalLaw.«浙江省».«舟山市».«舟山市烟花爆竹经营燃放管理规定»


/- 《舟山市烟花爆竹经营燃放管理规定》
舟山市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市烟花爆竹经营燃放管理规定».Extra4

/- 原文
第四条　应急管理部门负责烟花爆竹的安全生产监督管理，依法查处烟花爆竹经营活动中的违法行为。
公安机关负责烟花爆竹的公共安全管理，依法查处烟花爆竹道路运输、燃放等活动中的违法行为，组织销毁、处置没收的烟花爆竹和生产经营单位弃置的废旧烟花爆竹。
民政、生态环境、交通运输、文化和广电旅游体育、市场监管、综合行政执法、供销社等部门和单位，按照各自职责，共同做好烟花爆竹管理的相关工作。
-/

/- 主管部门与职责。区分应急管理、公安和其他各部门单位的法定分工，处置仅列作职责 -/
inductive FireworkDuty where
  | productionSupervision | businessEnforcement | publicSafety | roadEnforcement
  | dischargeEnforcement | disposalResponsibility | supportingWork
inductive FireworkAuthority where
  | emergencyManagement | publicSecurity | supportingEntities
  deriving DecidableEq
def fireworkDutyAuthority : FireworkDuty → FireworkAuthority
  | .productionSupervision | .businessEnforcement => .emergencyManagement
  | .publicSafety | .roadEnforcement | .dischargeEnforcement | .disposalResponsibility => .publicSecurity
  | .supportingWork => .supportingEntities
theorem fireworkEnforcementAssigned :
    fireworkDutyAuthority .businessEnforcement = .emergencyManagement ∧
    fireworkDutyAuthority .dischargeEnforcement = .publicSecurity := ⟨rfl, rfl⟩
example : fireworkDutyAuthority .supportingWork = .supportingEntities := rfl
example : fireworkDutyAuthority .productionSupervision ≠ .publicSecurity := by decide

/- 原文
第七条　禁止在下列地点燃放烟花爆竹：
（一）不可移动文物的保护范围和建设控制地带、历史建筑保护范围内；
（二）医疗机构、幼儿园、中小学校、养老机构、儿童福利机构；
（三）易燃易爆物品、危险化学品生产、经营、储存单位和其他消防安全重点单位；
（四）军事设施保护区；
（五）山林、草场等重点防火区；
（六）输变电设施安全保护区内；
（七）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（八）饮用水源保护区；
（九）高层建筑、商品交易市场、宗教活动场所、公墓区、停车场；
（十）法律法规以及市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
禁止燃放烟花爆竹的地点，由公安机关组织有关单位设置明显的警示标志，有关单位应当落实并做好安全防范工作。
-/

/- 地点禁令与警示职责。按所列地点类别识别禁令，禁放地点触发公安机关组织设置警示标志及有关单位落实防范的义务 -/
inductive FireworkSite where
  | heritage | publicCareOrSchool | fireSafetyUnit | militaryProtection
  | firePreventionArea | electricalProtection | transportProtection
  | waterSourceProtection | buildingMarketWorshipCemeteryParking | otherDesignated
  | unlisted
def siteProhibitsDischarge : FireworkSite → Bool
  | .unlisted => false
  | _ => true
def siteWarningDuties (site : FireworkSite) : Bool × Bool :=
  if siteProhibitsDischarge site then (true, true) else (false, false)
theorem listedSiteTriggersDuties (site : FireworkSite) (h : site ≠ .unlisted) :
    siteProhibitsDischarge site = true ∧ siteWarningDuties site = (true, true) := by
  cases site <;> simp_all [siteProhibitsDischarge, siteWarningDuties]
example : siteWarningDuties .heritage = (true, true) := rfl
example : siteWarningDuties .unlisted = (false, false) := rfl

/- 原文
第八条　在重污染天气预警期间，根据应急需要禁止燃放烟花爆竹。
-/

/- 预警禁令。重污染天气预警期间按应急需要实施禁令 -/
def alertDischargeBan (heavyPollutionAlert emergencyNeed : Bool) : Bool :=
  heavyPollutionAlert && emergencyNeed
theorem alertBanConditions (a n : Bool) :
    alertDischargeBan a n = true ↔ a = true ∧ n = true := by
  cases a <;> cases n <;> decide
example : alertDischargeBan true true = true := rfl
example : alertDischargeBan true false = false := rfl

/- 原文
第九条　除本规定第七条、第八条禁止燃放烟花爆竹的地点、时间以外，市、县（区）人民政府可以划定限制燃放烟花爆竹的区域。
在限制燃放烟花爆竹的区域内，除下列情形外，任何单位和个人不得燃放烟花爆竹：
（一）农历除夕至正月初五、正月十四至正月十五期间燃放烟花爆竹的；
（二）因重大传统节日、重要民俗活动、重大公共活动，市、县（区）人民政府决定举办焰火晚会或者其他大型焰火燃放活动的。
-/

/- 限放划定权限与例外。市、县（区）人民政府可在第七、八条禁放地点和时间之外划定限放区，例外包括指定农历期间及政府决定举办的规定活动 -/
inductive DesignatingAuthority where
  | cityGovernment | countyOrDistrictGovernment | other
def mayDesignateRestrictedZone (authority : DesignatingAuthority) (siteBanned timeBanned : Bool) : Bool :=
  match authority with
  | .cityGovernment | .countyOrDistrictGovernment => !siteBanned && !timeBanned
  | .other => false
def lunarDischargeException (month day : Nat) (newYearsEve : Bool) : Bool :=
  newYearsEve || (month == 1 && ((1 ≤ day && day ≤ 5) || (14 ≤ day && day ≤ 15)))
def restrictedDischargeBan (siteBanned timeBanned restricted lunarPeriod qualifyingEvent governmentDecision : Bool) : Bool :=
  siteBanned || timeBanned || (restricted && !(lunarPeriod || (qualifyingEvent && governmentDecision)))
theorem restrictedZoneExceptionsPreserveBan (s t r l e g : Bool) :
    restrictedDischargeBan s t r l e g = false ↔
      s = false ∧ t = false ∧ (r = false ∨ l = true ∨ (e = true ∧ g = true)) := by
  cases s <;> cases t <;> cases r <;> cases l <;> cases e <;> cases g <;> decide
example : restrictedDischargeBan false false true (lunarDischargeException 1 15 false) false false = false := rfl
example : restrictedDischargeBan false false true (lunarDischargeException 1 16 false) true false = true := rfl
example : mayDesignateRestrictedZone .countyOrDistrictGovernment false false = true := rfl
example : mayDesignateRestrictedZone .cityGovernment false true = false := rfl

/- 原文
第十一条　鼓励村（居）民委员会和住宅小区业主大会，根据国家、省以及本规定，依法将本区域内燃放烟花爆竹的地点、时间和种类、规格纳入村规民约、居民公约等，并做好燃放安全提醒和风险防范工作。
-/

/- 自治纳入与提醒。鼓励村（居）民委员会与业主大会依法在本区域规范中纳入燃放地点、时间、种类及规格，并做好提醒和防范 -/
inductive CommunityBody where
  | villageOrResidentsCommittee | ownersAssembly | other
def encouragedCommunityWork (body : CommunityBody) (withinArea lawful : Bool) : Bool :=
  match body with
  | .villageOrResidentsCommittee | .ownersAssembly => withinArea && lawful
  | .other => false
theorem communityScopeAndLawfulness (b : CommunityBody) (a l : Bool) :
    encouragedCommunityWork b a l = true ↔ b ≠ .other ∧ a = true ∧ l = true := by
  cases b <;> cases a <;> cases l <;> simp [encouragedCommunityWork]
example : encouragedCommunityWork .ownersAssembly true true = true := rfl
example : encouragedCommunityWork .villageOrResidentsCommittee false true = false := rfl

/- 原文
第十三条　任何单位和个人均有权劝阻或者举报非法经营、燃放烟花爆竹的行为。
-/

/- 劝阻与举报权。单位和个人均有权对违法经营或违法燃放予以劝阻或者举报 -/
inductive FireworkObserver where
  | organization | individual
def fireworkInterventionRights (_observer : FireworkObserver) (illegalBusiness illegalDischarge : Bool) : Bool × Bool :=
  if illegalBusiness || illegalDischarge then (true, true) else (false, false)
theorem fireworkReportingRights (o : FireworkObserver) (b d : Bool) :
    fireworkInterventionRights o b d = (true, true) ↔ b = true ∨ d = true := by
  cases o <;> cases b <;> cases d <;> decide
example : fireworkInterventionRights .individual false true = (true, true) := rfl
example : fireworkInterventionRights .organization false false = (false, false) := rfl

end LocalLaw.«浙江省».«舟山市».«舟山市烟花爆竹经营燃放管理规定».Extra4
