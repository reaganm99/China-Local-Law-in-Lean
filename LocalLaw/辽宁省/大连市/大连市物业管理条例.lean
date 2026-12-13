import Std

/- 《大连市物业管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2023-05-31，施行日 2023-05-31
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市物业管理条例»

/- 原文
第十六条　依法办理不动产登记或者依据《中华人民共和国民法典》第二编第二章第三节规定取得建筑物专有部分所有权的人，应当认定为业主。
尚未登记取得所有权，但基于与建设单位之间的商品房买卖民事法律行为已经合法占有建筑物专有部分的人，可以认定为业主。
-/

/- 业主认定的法定和可以认定情形。将应当认定的两项法定依据与尚未登记且基于和建设单位的商品房买卖已经合法占有的情形分开 -/
structure OwnershipFacts where
  registeredOwnership : Bool
  acquiredUnderCitedCivilCodeProvision : Bool
  commercialHousingSaleWithDeveloper : Bool
  lawfulPossessionOfExclusivePart : Bool

def OwnershipFacts.mandatoryRecognition (f : OwnershipFacts) : Bool :=
  f.registeredOwnership || f.acquiredUnderCitedCivilCodeProvision

def OwnershipFacts.discretionaryRoute (f : OwnershipFacts) : Bool :=
  !f.registeredOwnership && f.commercialHousingSaleWithDeveloper &&
    f.lawfulPossessionOfExclusivePart

theorem discretionaryOwnerRecognitionRequiresSaleAndPossession (f : OwnershipFacts)
    (h : f.discretionaryRoute = true) :
    f.commercialHousingSaleWithDeveloper = true ∧ f.lawfulPossessionOfExclusivePart = true := by
  simp [OwnershipFacts.discretionaryRoute, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : OwnershipFacts.discretionaryRoute ⟨false, false, true, true⟩ = true := by decide
example : OwnershipFacts.discretionaryRoute ⟨false, false, true, false⟩ = false := by decide

/- 原文
第六十八条　业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业服务人造成损害的，由签字同意该决定的业主委员会委员承担民事责任；严重损害业主合法权益或者严重影响公共秩序的，依法追究相关责任。
-/

/- 业主委员会决议导致签字委员承担民事责任的情形。违法违规或违反业主大会决定、造成法定对象损害，且委员签字同意三项均为民事责任触发条件 -/
structure CommitteeDecisionFacts where
  violatesLawOrRegulation : Bool
  violatesOwnersAssemblyDecision : Bool
  harmsOwnerOrServiceProvider : Bool
  memberSignedConsent : Bool

def CommitteeDecisionFacts.triggersCivilLiability (f : CommitteeDecisionFacts) : Bool :=
  (f.violatesLawOrRegulation || f.violatesOwnersAssemblyDecision) &&
    f.harmsOwnerOrServiceProvider && f.memberSignedConsent

theorem civilLiabilityUnderArticleRequiresSignedConsent (f : CommitteeDecisionFacts)
    (h : f.triggersCivilLiability = true) : f.memberSignedConsent = true := by
  simp [CommitteeDecisionFacts.triggersCivilLiability, Bool.and_eq_true] at h
  exact h.2

example : CommitteeDecisionFacts.triggersCivilLiability ⟨false, true, true, true⟩ = true := by decide
example : CommitteeDecisionFacts.triggersCivilLiability ⟨true, false, true, false⟩ = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市物业管理条例»
