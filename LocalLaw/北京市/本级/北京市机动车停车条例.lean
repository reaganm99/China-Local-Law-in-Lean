import Std

/-
《北京市机动车停车条例》 · 2018年3月30日通过，2021年9月24日第一次修正，2024年3月29日第二次修正
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
-/

namespace LocalLaw.«北京市».«机动车停车»

/- 原文 · 第十二条
第十二条　既有居住小区内配建的停车设施不能满足业主停车需求的，按照物业管理相关法律法规并经业主同意，可以统筹利用业主共有场地设置临时停车设施。
-/

/-- 适用于既有居住小区内拟利用场地设置临时停车设施的情形。 -/
def temporaryParkingAllowed (insufficient complies sharedSite consent : Prop) : Prop :=
  insufficient ∧ complies ∧ sharedSite ∧ consent

theorem temporaryParkingIffOwnerConsent {insufficient complies sharedSite consent : Prop}
    (shortage : insufficient) (lawful : complies) (shared : sharedSite) :
    temporaryParkingAllowed insufficient complies sharedSite consent ↔ consent := by
  simp [temporaryParkingAllowed, shortage, lawful, shared]

example : temporaryParkingAllowed True True True True := by
  simp [temporaryParkingAllowed]

example : ¬ temporaryParkingAllowed True True True False := by
  simp [temporaryParkingAllowed]

example : ¬ temporaryParkingAllowed False True True True := by
  simp [temporaryParkingAllowed]

/- 原文 · 第二十二条 · 第一款（节选）
第二十二条　停车设施设置后十日内，设置单位应当将停车泊位情况报送区停车管理部门。
-/

/-- 输入为停车设施设置后按规定起算的法定日次，第一日记作 1。 -/
def spaceReportWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 10

theorem tenthDayIsLastReportingDay :
    spaceReportWithinDeadline 10 ∧ ∀ day, 10 < day → ¬ spaceReportWithinDeadline day := by
  constructor
  · unfold spaceReportWithinDeadline
    decide
  · intro day late within
    exact (Nat.not_lt_of_ge within.2) late

example : spaceReportWithinDeadline 1 := by
  unfold spaceReportWithinDeadline
  decide

example : ¬ spaceReportWithinDeadline 11 := by
  unfold spaceReportWithinDeadline
  decide

/- 原文 · 第三十二条 · 第一款第三项
第三十二条　停车设施经营单位应当遵守下列规定：

（一）在显著位置明示停车设施名称、范围、编号、服务项目、收费标准、车位数量及监督电话；

（二）按照明示的标准收费，并出具专用票据；

（三）实行计时收费的停车设施，满一个计时单位后方可收取停车费，不足一个计时单位的不收取费用。

中心城区范围内的经营性停车设施，应当二十四小时开放。违反规定的，由城市管理综合执法部门责令限期改正，并处五千元以上一万元以下罚款。

违反第一款规定的，依照价格、税务相关法律法规进行处罚。
-/

/-- 停放时长和单个计时单位用同一时间刻度表示，计时单位应为正。 -/
def meetsTimedChargeThreshold (duration unitLength : Nat) : Prop :=
  0 < unitLength ∧ unitLength ≤ duration

theorem chargeThresholdAtFirstUnit (unitLength : Nat) (positive : 0 < unitLength) :
    meetsTimedChargeThreshold unitLength unitLength ∧
      ¬ meetsTimedChargeThreshold (unitLength - 1) unitLength := by
  unfold meetsTimedChargeThreshold
  omega

example : meetsTimedChargeThreshold 15 15 := by
  unfold meetsTimedChargeThreshold
  decide

example : ¬ meetsTimedChargeThreshold 14 15 := by
  unfold meetsTimedChargeThreshold
  decide

/- 原文 · 第三十三条 · 第三款
第三十三条　任何单位和个人不得违反规划将停车设施改作他用。

向社会开放的公共停车设施确需停止经营的，停车设施经营单位应当将处理方案提前报告区停车管理部门；决定停止经营的，停车设施经营单位应当提前三十日向社会公告。临时停车设施停止使用的，停车设施经营单位应当在停止使用前三十日向社会公告，并到有关部门办理相关手续。

确需改变停车设施用途的，应当依法报原审批部门办理规划变更手续，但为实现原规划用途，将临时停车设施停止使用的情况除外。

违反第一款规定，改变停车设施用途的，由城市管理综合执法部门责令限期改正、恢复原状，并处每个泊位一万元罚款。
-/

/-- temporaryClosure 表示将临时停车设施停止使用。 -/
def planningChangeRequired (necessary temporaryClosure originalPurpose : Prop) : Prop :=
  necessary ∧ ¬ (temporaryClosure ∧ originalPurpose)

theorem planningChangeExceptionDependsOnOriginalPurpose {necessary temporaryClosure originalPurpose : Prop}
    (need : necessary) (closure : temporaryClosure) :
    planningChangeRequired necessary temporaryClosure originalPurpose ↔ ¬ originalPurpose := by
  simp [planningChangeRequired, need, closure]

example : planningChangeRequired True True False := by
  simp [planningChangeRequired]

example : ¬ planningChangeRequired True True True := by
  simp [planningChangeRequired]

example : planningChangeRequired True False True := by
  simp [planningChangeRequired]

/- 原文 · 第四十条 · 第二款
第四十条　停车人应当在停车泊位或者区域内按照规定的时段停放车辆，不得妨碍其他车辆、行人通行。违反规定的，由公安机关交通管理部门依照道路交通安全法律、法规进行处理。

机动车违法停放，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，公安机关交通管理部门可以依法作出拖移决定。具体拖移行为可由公安机关交通管理部门或者其委托的相关拖车单位实施。
-/

/-- 仅判断本款列明的拖移条件，拒绝立即驶离以驾驶人在现场为前提。 -/
def meetsTowingConditions (illegallyParked obstructsTraffic driverPresent refusesToLeave : Prop) :
    Prop :=
  illegallyParked ∧ obstructsTraffic ∧
    (¬ driverPresent ∨ (driverPresent ∧ refusesToLeave))

theorem towingWhenDriverPresent {illegallyParked obstructsTraffic driverPresent refusesToLeave : Prop}
    (illegal : illegallyParked) (obstruction : obstructsTraffic) (present : driverPresent) :
    meetsTowingConditions illegallyParked obstructsTraffic driverPresent refusesToLeave ↔
      refusesToLeave := by
  simp [meetsTowingConditions, illegal, obstruction, present]

example : meetsTowingConditions True True False False := by
  simp [meetsTowingConditions]

example : ¬ meetsTowingConditions True True True False := by
  simp [meetsTowingConditions]

example : ¬ meetsTowingConditions True False False False := by
  simp [meetsTowingConditions]

end LocalLaw.«北京市».«机动车停车»
