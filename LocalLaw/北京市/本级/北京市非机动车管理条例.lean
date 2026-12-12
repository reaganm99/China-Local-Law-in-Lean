import Std

/-
《北京市非机动车管理条例》 · 2018年9月28日通过，2025年11月28日修订
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2
-/

namespace LocalLaw.«北京市».«非机动车管理»

/- 原文 · 第十一条 · 第一款（节选）
第十一条　电动自行车电池超过生产日期五年的，应当进行安全性评估；未通过安全性评估的，应当停止使用。
-/

/-- 比较日与电池生产日期的第五个周年日。 -/
def assessmentRequired (relativeToFifthAnniversary : Ordering) : Prop :=
  relativeToFifthAnniversary = .gt

/-- 输入表示已有安全性评估认定电池未通过。 -/
def batteryUseMustStop (failedAssessment : Prop) : Prop :=
  failedAssessment

theorem failedAssessmentAtFiveYears (failedAssessment : Prop) (failed : failedAssessment) :
    ¬ assessmentRequired .eq ∧ batteryUseMustStop failedAssessment := by
  simp [assessmentRequired, batteryUseMustStop, failed]

example : assessmentRequired .gt := rfl

example : ¬ assessmentRequired .lt ∧ ¬ batteryUseMustStop False := by
  simp [assessmentRequired, batteryUseMustStop]

/- 原文 · 第十五条 · 第一款（节选）
第十五条　申请非机动车注册登记的，应当自购车之日起十五日内到公安机关交通管理部门申请登记，现场交验车辆，并提交所有人身份证明、车辆合格证以及购车凭证等车辆来历证明。申请人为单位的，还应当说明车辆用途。
-/

/-- 输入为按购车日起算的法定日次，第一日记作 1。 -/
def registrationWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 15

theorem registrationDays (day : Nat) :
    registrationWithinDeadline day ↔ ∃ offset < 15, day = offset + 1 := by
  unfold registrationWithinDeadline
  constructor
  · intro bounds
    exact ⟨day - 1, by omega, by omega⟩
  · rintro ⟨offset, beforeDeadline, rfl⟩
    omega

example : registrationWithinDeadline 15 := by
  unfold registrationWithinDeadline
  decide

example : ¬ registrationWithinDeadline 16 := by
  unfold registrationWithinDeadline
  decide

/- 原文 · 第十六条 · 第一款（节选）
第十六条　已注册登记的非机动车，所有人信息等登记事项发生改变或者所有权转让的，应当按照规定在三十日内向公安机关交通管理部门申请变更或者转让登记。
-/

/-- 第一款规定的申请义务，事实以是否已经发生为准。 -/
def changeOrTransferApplicationRequired (registered detailsChanged transferred : Prop) : Prop :=
  registered ∧ (detailsChanged ∨ transferred)

/-- 输入为相应事项发生后按规定起算的法定日次。 -/
def changeOrTransferWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 30

theorem transferOnLastDay (registered transferred : Prop)
    (registration : registered) (transfer : transferred) :
    changeOrTransferApplicationRequired registered False transferred ∧
      changeOrTransferWithinDeadline 30 := by
  refine ⟨⟨registration, Or.inr transfer⟩, ?_⟩
  unfold changeOrTransferWithinDeadline
  decide

example : changeOrTransferApplicationRequired True True False := by
  exact ⟨trivial, Or.inl trivial⟩

example : ¬ changeOrTransferApplicationRequired False False True ∧
    ¬ changeOrTransferWithinDeadline 31 := by
  simp [changeOrTransferApplicationRequired, changeOrTransferWithinDeadline]

/- 原文 · 第二十四条
第二十四条　驾驶电动自行车、残疾人机动轮椅车上道路行驶，除遵守本条例第二十二条、第二十三条的规定外，还应当遵守下列规定：

（一）驾驶人年满十六周岁；

（二）保持车辆的制动、鸣号、夜间反光装置等安全设备性能正常；

（三）成年人驾驶电动自行车的，可以在驾驶人座位后部的固定座椅内载一名十六周岁以下的未成年人；

（四）驾驶、乘坐电动自行车应当规范佩戴符合国家标准并经过强制性产品认证的乘员头盔。
-/

/-- 第一项按驾驶人已满的周岁数计。 -/
def driverAgeMet (age : Nat) : Prop := 16 ≤ age

/-- 限电动自行车第三项所列的单人载乘情形。乘客是否属于条文规定的
“十六周岁以下的未成年人”作为外部输入，避免把年龄界限的解释写进模型。
rearFixedSeat 表示座椅固定在驾驶人座位后部。 -/
def singlePassengerAllowed (adultDriver rearFixedSeat qualifyingMinor : Prop)
    (passengers : Nat) : Prop :=
  adultDriver ∧ rearFixedSeat ∧ qualifyingMinor ∧ passengers = 1

theorem passengerConditions (adultDriver rearFixedSeat qualifyingMinor : Prop)
    (passengers : Nat) (h : rearFixedSeat) (q : qualifyingMinor) :
    singlePassengerAllowed adultDriver rearFixedSeat qualifyingMinor passengers ↔
      adultDriver ∧ passengers = 1 := by
  simp [singlePassengerAllowed, h, q]

example : driverAgeMet 16 ∧ ¬ driverAgeMet 15 := by simp [driverAgeMet]
example : singlePassengerAllowed True True True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True True True 2 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True False True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed False True True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True True False 1 := by simp [singlePassengerAllowed]

end LocalLaw.«北京市».«非机动车管理»
