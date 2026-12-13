import Std

/- 《九江市城市道路通行管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
-/

namespace LocalLaw.«江西省».«九江市».«九江市城市道路通行管理条例»

/- 原文
第八条　市、县（市、区）人民政府应当组织住房和城乡建设、自然资源、公安机关交通管理、应急管理等部门，对下列城市建设项目进行交通影响评价。对交通环境可能造成重大不利影响，且无法消除的，不得立项和批准建设。
（一）实施旧城改造、新区建设；
（二）新建、改建、扩建学校、医院和文化、体育场（馆）等大、中型公共建筑以及商业街区、居住区、旅游区；
（三）可能影响交通环境的其他建设项目。
-/

/- 应当进行交通影响评价的城市建设项目。交通环境可能遭受重大不利影响且无法消除时，不得立项和批准建设。 -/
def projectApprovalBarred (covered majorPossible removable : Bool) : Bool :=
  covered && majorPossible && !removable

theorem unavoidableMajorImpactBarsApproval (covered majorPossible removable : Bool)
    (scope : covered = true) (impact : majorPossible = true)
    (unavoidable : removable = false) :
    projectApprovalBarred covered majorPossible removable = true := by
  simp [projectApprovalBarred, scope, impact, unavoidable]

example : projectApprovalBarred true true false = true := by decide
example : projectApprovalBarred true true true = false := by decide

/- 原文
第十五条　因工程建设需要挖掘城市道路的，应当持自然资源部门批准签发的文件和有关设计文件，到城市管理部门和公安机关交通管理部门办理审批手续，方可按照规定挖掘。
新建、改建、扩建的城市道路交付使用后五年内、大修的城市道路竣工后三年内不得挖掘；因特殊情况需要挖掘的，应当经市、县（市、区）人民政府批准。
-/

/- 城市道路工程挖掘的一般手续及保护期。挖掘须具备规定文件并经两部门审批。保护期内因特殊情况挖掘，还须经属地政府批准。 -/
def roadExcavationMeetsRequirements
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool) : Bool :=
  resourceDocument && designDocument && cityApproval && trafficApproval &&
    (!protectedPeriod || (specialNeed && governmentApproval))

theorem protectedRoadRequiresGovernmentApproval
    (resourceDocument designDocument cityApproval trafficApproval
      protectedPeriod specialNeed governmentApproval : Bool)
    (inPeriod : protectedPeriod = true) (missing : governmentApproval = false) :
    roadExcavationMeetsRequirements resourceDocument designDocument cityApproval
      trafficApproval protectedPeriod specialNeed governmentApproval = false := by
  simp [roadExcavationMeetsRequirements, inPeriod, missing]

example : roadExcavationMeetsRequirements true true true true true true true = true := by decide
example : roadExcavationMeetsRequirements true true true true true true false = false := by decide

/- 原文
第四十一条　公安机关交通管理部门及其交通警察，对情节轻微、未影响道路通行的道路交通安全违法行为人，应当指出违法行为，给予口头警告后放行。
-/

/- 轻微且未影响道路通行的道路交通安全违法。对该类违法应指出违法行为并给予口头警告后放行。 -/
def warningAndReleaseRequired (minor affectsTraffic : Bool) : Bool :=
  minor && !affectsTraffic

theorem minorViolationWithoutObstructionRequiresWarning (minor affectsTraffic : Bool)
    (slight : minor = true) (clear : affectsTraffic = false) :
    warningAndReleaseRequired minor affectsTraffic = true := by
  simp [warningAndReleaseRequired, slight, clear]

example : warningAndReleaseRequired true false = true := by decide
example : warningAndReleaseRequired true true = false := by decide

end LocalLaw.«江西省».«九江市».«九江市城市道路通行管理条例»


/- 《九江市城市道路通行管理条例》
九江市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
-/

namespace LocalLaw.«江西省».«九江市».«九江市城市道路通行管理条例».Extra14

/- 原文
第十四条　交通信号灯、交通标志、交通标线、交通监控等交通安全设施建成后，由公安机关交通管理部门管理和维护。
城市道路两侧及隔离带上种植的植物，设置的广告牌、指示牌、管线等，遮挡交通信号灯、交通标志、交通监控设施，妨碍交通安全视距，或者影响道路通行的，由公安机关交通管理部门通知有关产权、养护单位限期修复、改正。
-/

/- 全条。交通安全设施建成后由公安机关交通管理部门管理维护。道路两侧或隔离带上的所列物件造成遮挡、妨碍安全视距或影响通行时，该部门通知有关产权、养护单位限期修复、改正。 -/
inductive TrafficAuthority where
  | publicSecurityTrafficManagement
  deriving DecidableEq

def trafficFacilityManager (coveredFacility completed : Bool) : Option TrafficAuthority :=
  if coveredFacility && completed then some .publicSecurityTrafficManagement else none

inductive NoticeRecipient where
  | relevantOwnerOrMaintenanceUnit
  deriving DecidableEq

inductive NoticeDirection where
  | repairAndCorrectWithinTimeLimit
  deriving DecidableEq

def correctionNotice
    (onRoadsideOrMedian coveredObject blocksSignalsSignsOrMonitoring
      obstructsSafeSightDistance affectsPassage : Bool) :
    Option (TrafficAuthority × NoticeRecipient × NoticeDirection) :=
  if onRoadsideOrMedian && coveredObject &&
      (blocksSignalsSignsOrMonitoring || obstructsSafeSightDistance || affectsPassage)
  then some (.publicSecurityTrafficManagement, .relevantOwnerOrMaintenanceUnit,
    .repairAndCorrectWithinTimeLimit) else none

theorem anyRoadsideInterferenceTriggersNotice (blocked sight passage : Bool)
    (interference : (blocked || sight || passage) = true) :
    correctionNotice true true blocked sight passage =
      some (.publicSecurityTrafficManagement, .relevantOwnerOrMaintenanceUnit,
        .repairAndCorrectWithinTimeLimit) := by
  simp [correctionNotice, interference]

example : trafficFacilityManager true true = some .publicSecurityTrafficManagement := by decide
example : trafficFacilityManager true false = none := by decide
example : correctionNotice true true false true false =
    some (.publicSecurityTrafficManagement, .relevantOwnerOrMaintenanceUnit,
      .repairAndCorrectWithinTimeLimit) := by decide
example : correctionNotice false true true true true = none := by decide

/- 原文
第三十七条　本市禁止生产和销售燃油助力车，燃油助力车不得上城市道路行驶。
-/

/- 全条。本市禁止生产、销售燃油助力车，并禁止燃油助力车在城市道路行驶。 -/
inductive VehicleActivity where
  | production
  | sale
  | travel
  | other

def fuelAssistedVehicleBan (fuelAssisted inCity onUrbanRoad : Bool) :
    VehicleActivity → Bool
  | .production | .sale => fuelAssisted && inCity
  | .travel => fuelAssisted && onUrbanRoad
  | .other => false

theorem fuelAssistedVehicleBarredOnUrbanRoad (inCity : Bool) :
    fuelAssistedVehicleBan true inCity true .travel = true := by
  rfl

example : fuelAssistedVehicleBan true true false .sale = true := by decide
example : fuelAssistedVehicleBan true true false .travel = false := by decide
example : fuelAssistedVehicleBan false true true .production = false := by decide

end LocalLaw.«江西省».«九江市».«九江市城市道路通行管理条例».Extra14
