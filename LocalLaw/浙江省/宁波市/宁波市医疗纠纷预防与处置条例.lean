import Std

/- 《宁波市医疗纠纷预防与处置条例》
宁波市人民代表大会常务委员会 · 索引公布日 2020-08-17，施行日 2020-08-17
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市医疗纠纷预防与处置条例»

/- 原文
第三十一条　医疗纠纷有下列情形之一的，医疗纠纷人民调解委员会不予受理；已经受理的，终止调解：
（一）一方当事人已向人民法院提起诉讼并且已被受理的；
（二）一方当事人已向卫生健康主管部门申请行政调解并且已被受理的；
（三）一方当事人拒绝调解的；
（四）已经医疗纠纷人民调解委员会调解并达成调解协议，一方当事人拒不履行约定义务的；
（五）法律、法规规定的其他情形。
不予受理或者终止调解的，应当书面通知当事人并说明理由。
-/

/- 人民调解不予受理或终止的事由及告知。已受理的诉讼或行政调解、当事人拒绝调解、人民调解达成协议后一方拒不履行或其他法定情形触发程序处置及书面告知理由 -/
inductive People'sMediationDisposition where
  | denyIntake | terminate
  deriving DecidableEq

def requiredMediationDisposition
    (alreadyAccepted courtAccepted administrativeAccepted refusesMediation
      agreementReached refusesPerformance otherStatutoryGround : Bool) :
    Option (People'sMediationDisposition × Bool) :=
  if courtAccepted || administrativeAccepted || refusesMediation ||
      (agreementReached && refusesPerformance) || otherStatutoryGround then
    some (if alreadyAccepted then .terminate else .denyIntake, true)
  else none

theorem acceptedAdministrativeMediationRequiresDisposition
    (alreadyAccepted courtAccepted refusesMediation agreementReached
      refusesPerformance otherGround : Bool) :
    requiredMediationDisposition alreadyAccepted courtAccepted true refusesMediation
      agreementReached refusesPerformance otherGround =
      some (if alreadyAccepted then .terminate else .denyIntake, true) := by
  cases courtAccepted <;> rfl

example : requiredMediationDisposition true false false false true true false =
    some (.terminate, true) := rfl
example : requiredMediationDisposition true false false false false true false =
    none := rfl

/- 原文
第三十二条　医疗纠纷人民调解委员会受理医疗纠纷调解申请后，可以由当事人选择一名或者数名人民调解员进行调解，也可以指定一名或者数名人民调解员进行调解。
-/

/- 受理后人民调解员的选择或指定。人民调解委员会受理申请后，可由当事人选择或者由委员会指定一名或数名人民调解员 -/
inductive MediatorSelection where
  | chosenByParties | designatedByCommittee | other
  deriving DecidableEq

def maySelectMediators (accepted : Bool) (method : MediatorSelection)
    (count : Nat) : Prop :=
  accepted = true ∧ 0 < count ∧
    (method = .chosenByParties ∨ method = .designatedByCommittee)

theorem eitherSelectionMethodAllowsPositiveCount (count : Nat) (positive : 0 < count) :
    maySelectMediators true .chosenByParties count ∧
    maySelectMediators true .designatedByCommittee count := by
  exact ⟨⟨rfl, positive, Or.inl rfl⟩, ⟨rfl, positive, Or.inr rfl⟩⟩

example : maySelectMediators true .designatedByCommittee 3 := by
  unfold maySelectMediators
  decide
example : ¬ maySelectMediators true .chosenByParties 0 := by
  unfold maySelectMediators
  decide
example : ¬ maySelectMediators false .designatedByCommittee 1 := by
  unfold maySelectMediators
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市医疗纠纷预防与处置条例»
