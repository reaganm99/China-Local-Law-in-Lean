import Std

/- 《宿迁市城市快速路管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市城市快速路管理条例»

/- 原文
第十四条　进入城市快速路的车辆，遇雨、雾、路面结冰或者其他有碍正常行驶的情况时，应当减速行驶并加大行车间距。
进入城市快速路的车辆，能见度低于二百米时，应当开启雾灯和防眩目近光灯、示廓灯、前后位灯，时速不得超过五十公里，与同一车道内前车保持安全行车间距；能见度低于五十米时，还应当开启危险报警闪光灯，以不超过二十公里的时速就近驶离城市快速路。
-/

/- 第二款能见度限速与驶离要求。进入快速路的车辆在能见度低于二百米时限速五十公里；低于五十米时限速二十公里，并须就近驶离 -/
def visibilitySpeedExitOK (visibilityMetres speedKph : Nat) (leavesAtNearestExit : Bool) : Bool :=
  if visibilityMetres < 50 then
    decide (speedKph ≤ 20) && leavesAtNearestExit
  else if visibilityMetres < 200 then
    decide (speedKph ≤ 50)
  else
    true

theorem veryLowVisibilityRejectsSpeed21 (visibilityMetres : Nat) (h : visibilityMetres < 50)
    (leaves : Bool) : visibilitySpeedExitOK visibilityMetres 21 leaves = false := by
  simp [visibilitySpeedExitOK, h]

example : visibilitySpeedExitOK 50 50 false = true := by decide
example : visibilitySpeedExitOK 49 20 false = false := by decide
example : visibilitySpeedExitOK 49 20 true = true := by decide

/- 原文
第十八条　违反本条例第十二条第一款规定，行人进入城市快速路的，由公安机关交通管理部门处警告或者二十元罚款；驾驶非机动车进入城市快速路行驶的，由公安机关交通管理部门对驾驶人处五十元罚款；驾驶其他禁止在城市快速路通行的车辆进入城市快速路行驶的，由公安机关交通管理部门对驾驶人处一百元罚款。
-/

/- 三类违规进入行为的处罚。行人违规进入可处警告或罚款二十元，非机动车驾驶人罚款五十元，其他禁行车辆驾驶人罚款一百元 -/
inductive ProhibitedEntry where
  | pedestrian
  | nonMotorDriver
  | otherProhibitedDriver

inductive EntryPenalty where
  | warning
  | fine (yuan : Nat)
  deriving DecidableEq

def entryPenaltyAllowed (entry : ProhibitedEntry) (penalty : EntryPenalty) : Prop :=
  match entry with
  | .pedestrian => penalty = .warning ∨ penalty = .fine 20
  | .nonMotorDriver => penalty = .fine 50
  | .otherProhibitedDriver => penalty = .fine 100

theorem nonMotorFineExactlyFifty (penalty : EntryPenalty) :
    entryPenaltyAllowed .nonMotorDriver penalty ↔ penalty = .fine 50 := by
  rfl

example : entryPenaltyAllowed .pedestrian .warning := by
  unfold entryPenaltyAllowed
  decide
example : ¬ entryPenaltyAllowed .otherProhibitedDriver (.fine 50) := by
  unfold entryPenaltyAllowed
  decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市城市快速路管理条例»


/- 《宿迁市城市快速路管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-06-09，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市城市快速路管理条例».Extra9

/- 原文
第九条　城市快速路的养护、维修单位，应当严格按照国家和省相关技术规范和操作规程，定期对城市快速路进行养护、维修，及时消除安全隐患，确保养护、维修工程质量。
-/

/- 城市快速路养护维修单位的履责要求。养护维修单位须遵守国家和省有关规范规程，定期养护维修，及时消除安全隐患并确保工程质量。 -/
def expresswayMaintenanceCompliant
    (followsNationalRules followsProvincialRules hasPeriodicMaintenance
      timelyRemovesHazards assuresWorkQuality : Bool) : Bool :=
  followsNationalRules && followsProvincialRules && hasPeriodicMaintenance &&
    timelyRemovesHazards && assuresWorkQuality

theorem periodicMaintenanceRequired :
    expresswayMaintenanceCompliant true true false true true = false := by decide

example : expresswayMaintenanceCompliant true true true true true = true := by decide
example : expresswayMaintenanceCompliant true true true true false = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市城市快速路管理条例».Extra9
