import Std

/- 《呼和浩特市社会治理促进条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-09-30，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治理促进条例»

/- 原文
第四十三条　市人民政府设立12345为民服务热线，规范接诉即办工作，畅通公众诉求表达、利益协调、权益救济通道，引导公众依法依规合理表达利益诉求。
在受理来信、来访和网上投诉中，发现可能影响社会稳定的事项和信息，应当依法及时处理，有效化解社会矛盾纠纷。
矛盾纠纷涉及两个以上部门的，应当协商处理，在职责范围内应当依法及时采取措施，防止不良影响的产生、扩大。协商不成的，本级社会治安综合治理中心应当指定部门牵头调解；对跨地区矛盾纠纷，由涉及地区的上一级社会治安综合治理中心负责组织调解。
-/

/- 第三款同地区的跨部门纠纷。涉及两个以上部门的纠纷应协商处理，协商不成时由本级社会治安综合治理中心指定部门牵头调解 -/
def departmentCoordinationRequired (departmentCount : Nat) : Prop :=
  2 ≤ departmentCount

def leadMediatorDesignationRequired
    (departmentCount : Nat) (sameDistrict coordinationFailed : Bool) : Prop :=
  departmentCoordinationRequired departmentCount ∧
    sameDistrict = true ∧ coordinationFailed = true

theorem failedCoordinationRequiresDesignation
    (departmentCount : Nat) (h : departmentCoordinationRequired departmentCount) :
    leadMediatorDesignationRequired departmentCount true true :=
  ⟨h, rfl, rfl⟩

example : leadMediatorDesignationRequired 2 true true := by
  unfold leadMediatorDesignationRequired departmentCoordinationRequired
  decide

example : ¬ leadMediatorDesignationRequired 1 true true := by
  unfold leadMediatorDesignationRequired departmentCoordinationRequired
  decide

example : ¬ leadMediatorDesignationRequired 3 true false := by
  unfold leadMediatorDesignationRequired departmentCoordinationRequired
  decide

/- 原文
第六十二条　人民团体、企业事业单位、其他社会组织和个人违反本条例规定，未依法履行社会治理职责，有关主管部门应当责令限期整改，并可以通报批评。
-/

/- 主管部门责令限期整改与通报批评。条文所列主体违反条例规定且未依法履行社会治理职责时，主管部门应责令限期整改，并可通报批评 -/
inductive GovernanceMeasure where
  | orderCorrectionByDeadline
  | issueCriticismNotice

inductive GovernanceMeasureStatus where
  | required
  | permitted
  deriving DecidableEq

def governanceMeasureStatus
    (coveredActor violatedRegulation failedToPerformDuty : Bool)
    (measure : GovernanceMeasure) : Option GovernanceMeasureStatus :=
  if coveredActor && violatedRegulation && failedToPerformDuty then
    match measure with
    | .orderCorrectionByDeadline => some .required
    | .issueCriticismNotice => some .permitted
  else none

theorem failureToPerformTriggersAdministrativeMeasures :
    governanceMeasureStatus true true true .orderCorrectionByDeadline = some .required ∧
    governanceMeasureStatus true true true .issueCriticismNotice = some .permitted :=
  ⟨rfl, rfl⟩

example : governanceMeasureStatus true true true .issueCriticismNotice = some .permitted :=
  rfl

example : governanceMeasureStatus true false true .orderCorrectionByDeadline = none :=
  rfl

example : governanceMeasureStatus true true false .issueCriticismNotice = none :=
  rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治理促进条例»


/- 《呼和浩特市社会治理促进条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2022-09-30，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治理促进条例».Extra15

/- 原文
第十五条　依法管理宗教事务，防范利用宗教名义从事违法犯罪活动，防范化解宗教领域风险隐患，广泛深入开展宣传教育。
-/

/- 宗教事务治理要求。依法管理宗教事务，预防借宗教名义违法，并化解风险、开展宣传教育。 -/
def religiousAffairsGovernance (administersLawfully preventsUnlawfulActivityInNameOfReligion addressesRisks conductsEducation : Bool) : Bool :=
  administersLawfully && preventsUnlawfulActivityInNameOfReligion && addressesRisks && conductsEducation

theorem religiousAffairsGovernanceIff (administersLawfully preventsUnlawfulActivityInNameOfReligion addressesRisks conductsEducation : Bool) :
    religiousAffairsGovernance administersLawfully preventsUnlawfulActivityInNameOfReligion addressesRisks conductsEducation = true ↔ administersLawfully = true ∧ preventsUnlawfulActivityInNameOfReligion = true ∧ addressesRisks = true ∧ conductsEducation = true := by
  simp [religiousAffairsGovernance, Bool.and_eq_true, and_assoc]

example : religiousAffairsGovernance true true true true = true := by decide
example : religiousAffairsGovernance false true true true = false := by decide
example : religiousAffairsGovernance true false true true = false := by decide
example : religiousAffairsGovernance true true false true = false := by decide
example : religiousAffairsGovernance true true true false = false := by decide

/- 原文
第十八条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治，形成城乡统筹布局、网上网下融合、人防物防技防相结合的大防控工作格局。
-/

/- 社会防控原则。实行预防为主、打防并举、专群结合和群防群治，并统筹城乡、融合线上线下和多种防控方式。 -/
def communitySafetyPolicy (preventionFirst preventionAndEnforcement professionalAndPublicCooperation communityAction urbanRuralCoordination onlineOfflineIntegration integratedSafetyMethods : Bool) : Bool :=
  preventionFirst && preventionAndEnforcement && professionalAndPublicCooperation && communityAction && urbanRuralCoordination && onlineOfflineIntegration && integratedSafetyMethods

theorem communitySafetyPolicyIff (preventionFirst preventionAndEnforcement professionalAndPublicCooperation communityAction urbanRuralCoordination onlineOfflineIntegration integratedSafetyMethods : Bool) :
    communitySafetyPolicy preventionFirst preventionAndEnforcement professionalAndPublicCooperation communityAction urbanRuralCoordination onlineOfflineIntegration integratedSafetyMethods = true ↔ preventionFirst = true ∧ preventionAndEnforcement = true ∧ professionalAndPublicCooperation = true ∧ communityAction = true ∧ urbanRuralCoordination = true ∧ onlineOfflineIntegration = true ∧ integratedSafetyMethods = true := by
  simp [communitySafetyPolicy, Bool.and_eq_true, and_assoc]

example : communitySafetyPolicy true true true true true true true = true := by decide
example : communitySafetyPolicy false true true true true true true = false := by decide
example : communitySafetyPolicy true false true true true true true = false := by decide
example : communitySafetyPolicy true true false true true true true = false := by decide
example : communitySafetyPolicy true true true false true true true = false := by decide
example : communitySafetyPolicy true true true true false true true = false := by decide
example : communitySafetyPolicy true true true true true false true = false := by decide
example : communitySafetyPolicy true true true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市社会治理促进条例».Extra15
