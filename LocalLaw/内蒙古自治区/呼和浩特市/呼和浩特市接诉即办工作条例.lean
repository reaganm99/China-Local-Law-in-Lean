import Std

/- 《呼和浩特市接诉即办工作条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-12-28，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市接诉即办工作条例»

/- 原文
第十六条　承办单位应当按照下列规定的时限办理诉求：
（一）对于突发事件、易引发不稳定情况、影响公民基本生活的紧急情况，以及可能造成公民生命财产损失的诉求，二小时内办结或者反馈办理情况；
（二）对于水电气热等公民基本生活保障的诉求，二十四小时内办结或者反馈办理情况；
（三）对于其他事项的诉求，按照轻重缓急，五至十个工作日内办结或者反馈办理情况；
（四）对于需经法律程序处理的诉求，应当按照法定程序和时限办结。
-/

/- 第一、二项的小时期限。对第一项紧急诉求适用二小时的办结或反馈期限，对第二项基本生活保障诉求适用二十四小时期限。 -/
inductive HourlyRequest where
  | urgent | basicServices

def responseWithinHours (category : HourlyRequest) (elapsedHours : Nat) : Prop :=
  elapsedHours ≤ (match category with | .urgent => 2 | .basicServices => 24)

theorem hourlyDeadlineInclusive (category : HourlyRequest) :
    responseWithinHours category (match category with | .urgent => 2 | .basicServices => 24) := by
  exact Nat.le_refl _

example : responseWithinHours .urgent 2 := by unfold responseWithinHours; decide
example : ¬ responseWithinHours .urgent 3 := by unfold responseWithinHours; decide
example : responseWithinHours .basicServices 24 := by unfold responseWithinHours; decide
example : ¬ responseWithinHours .basicServices 25 := by unfold responseWithinHours; decide

/- 原文
第二十三条　对于超出承办单位职责范围的或者法定时限的诉求,可以通过志愿者组织解决的，在征得诉求人同意后由接诉即办工作管理部门与志愿者组织沟通对接，通过社会公益力量办理。
-/

/- 志愿组织协同办理条件。诉求超出职责范围或者法定时限，并可通过志愿者组织解决时，取得诉求人同意后由工作管理部门对接。 -/
def volunteerCoordination (outsideRemit outsideTime resolvable consent : Bool) : Bool :=
  (outsideRemit || outsideTime) && resolvable && consent

theorem noCoordinationWithoutConsent (outsideRemit outsideTime resolvable : Bool) :
    volunteerCoordination outsideRemit outsideTime resolvable false = false := by
  simp [volunteerCoordination]

example : volunteerCoordination false true true true = true := rfl
example : volunteerCoordination true false false true = false := rfl
example : volunteerCoordination true true true false = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市接诉即办工作条例»


/- 《呼和浩特市接诉即办工作条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-12-28，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市接诉即办工作条例».Extra12

/- 原文
第十二条　建立健全与110报警服务台转接转办、日常联动、应急会商机制。明确属于110报警服务台受理范围内的诉求，以一键转接方式及时转交；对职责边界不清或者职责交叉的实行首接负责制。实现信息数据互联互通、工单警单双向流转、受理反馈闭环运行、对接事项跟踪督办和智能监管。
-/

/- 与报警台转接协作。属110范围一键及时转交，职责不清交叉时首接负责；健全联动、应急会商和数据工单反馈督办。 -/
def firstContactResponsible (unclearResponsibilities overlappingResponsibilities : Bool) : Bool :=
  unclearResponsibilities || overlappingResponsibilities
def callTransferComplies (clearlyWithin110Scope oneClickPromptTransfer : Bool) : Bool :=
  !clearlyWithin110Scope || oneClickPromptTransfer
def hotlineInteroperation (jointDailyWork emergencyConsultation interoperableData bidirectionalTickets
    feedbackClosedLoop trackedAndSupervised : Bool) : Bool :=
  jointDailyWork && emergencyConsultation && interoperableData && bidirectionalTickets &&
  feedbackClosedLoop && trackedAndSupervised
theorem firstContactResponsibilityIff (unclearResponsibilities overlappingResponsibilities : Bool) :
    firstContactResponsible unclearResponsibilities overlappingResponsibilities = true ↔
    unclearResponsibilities = true ∨ overlappingResponsibilities = true := by
  simp [firstContactResponsible, Bool.or_eq_true]
example : firstContactResponsible false true = true := by decide
example : firstContactResponsible false false = false := by decide
example : callTransferComplies true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市接诉即办工作条例».Extra12
