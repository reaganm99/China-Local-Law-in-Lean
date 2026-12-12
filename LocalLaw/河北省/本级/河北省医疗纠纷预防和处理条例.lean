import Std

/- 《河北省医疗纠纷预防和处理条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
-/

namespace LocalLaw.«河北省».«本级».«河北省医疗纠纷预防和处理条例»

/- 原文
第十九条　医疗纠纷发生后，医患双方可以选择下列途径解决：
（一）双方自愿协商；
（二）申请人民调解；
（三）申请行政调解；
（四）向人民法院提起诉讼；
（五）法律、法规、规章规定的其他途径。
鼓励当事人优先选择协商、调解等方式解决纠纷。
-/

/- 第一款纠纷解决途径。医疗纠纷发生后可选择法定途径，协商以双方自愿为前提，其他途径须有法律、法规或规章依据 -/
inductive ResolutionRoute where
  | negotiation | peopleMediation | administrativeMediation | litigation | other

def ResolutionAvailable (dispute mutualConsent otherLegalBasis : Bool)
    (route : ResolutionRoute) : Bool :=
  dispute && (match route with
    | .negotiation => mutualConsent
    | .other => otherLegalBasis
    | _ => true)

theorem resolutionRoute_iff (dispute mutualConsent otherLegalBasis : Bool)
    (route : ResolutionRoute) :
    ResolutionAvailable dispute mutualConsent otherLegalBasis route = true ↔
      dispute = true ∧ (route = .negotiation → mutualConsent = true) ∧
        (route = .other → otherLegalBasis = true) := by
  cases route <;> simp [ResolutionAvailable]

example : ResolutionAvailable true false false .litigation = true := rfl
example : ResolutionAvailable true false false .negotiation = false := rfl
example : ResolutionAvailable true true false .other = false := rfl

/- 原文
第三十七条　在医疗纠纷解决过程中，需要进行医疗损害鉴定以明确责任的，医患双方可以共同委托医学会或者司法鉴定机构（以下统称医疗损害鉴定机构）进行鉴定。也可以经医患双方同意，由卫生健康主管部门或者医调委委托鉴定。
鉴定费预先向医患双方收取，最终按照责任比例承担。
-/

/- 第一款医疗损害鉴定委托。在解决纠纷过程中确有鉴定需要时，可由医患双方共同委托，或经双方同意由卫生健康主管部门或医调委委托 -/
inductive CommissioningParty where
  | bothParties | healthAuthority | mediationCommittee | other

def AppraisalCommissionAvailable (resolving needed bothConsent : Bool)
    (party : CommissioningParty) : Bool :=
  resolving && needed && (match party with
    | .bothParties => true
    | .healthAuthority | .mediationCommittee => bothConsent
    | .other => false)

theorem appraisalCommission_iff (resolving needed bothConsent : Bool)
    (party : CommissioningParty) :
    AppraisalCommissionAvailable resolving needed bothConsent party = true ↔
      resolving = true ∧ needed = true ∧
        (party = .bothParties ∨
          ((party = .healthAuthority ∨ party = .mediationCommittee) ∧ bothConsent = true)) := by
  cases party <;> simp [AppraisalCommissionAvailable, Bool.and_eq_true, and_assoc]

example : AppraisalCommissionAvailable true true true .mediationCommittee = true := rfl
example : AppraisalCommissionAvailable true true false .healthAuthority = false := rfl
example : AppraisalCommissionAvailable true false true .bothParties = false := rfl

end LocalLaw.«河北省».«本级».«河北省医疗纠纷预防和处理条例»
