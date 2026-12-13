import Std

/- 《承德市基层矛盾纠纷排查化解条例》
承德市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
-/

namespace LocalLaw.«河北省».«承德市».«承德市基层矛盾纠纷排查化解条例»

/- 原文
第十九条　矛盾纠纷可以通过和解、调解、行政裁决、行政复议、仲裁、诉讼以及法律法规规定的其他途径化解。
-/

/- 纠纷化解途径。和解、调解、行政裁决、行政复议、仲裁及诉讼系明列途径，其他途径须有法律法规依据 -/
inductive ResolutionRoute where
  | settlement | mediation | administrativeAdjudication | administrativeReconsideration
  | arbitration | litigation | other (hasLegalBasis : Bool)

def isResolutionRoute : ResolutionRoute → Bool
  | .other hasLegalBasis => hasLegalBasis
  | _ => true

theorem otherRoute_iff_legalBasis (hasLegalBasis : Bool) :
    isResolutionRoute (.other hasLegalBasis) = true ↔ hasLegalBasis = true := by
  rfl

example : isResolutionRoute .administrativeReconsideration = true := by decide
example : isResolutionRoute (.other false) = false := by decide

/- 原文
第三十七条　人民法院、人民检察院、公安机关和司法行政部门等应当加强防范和惩处虚假调解、虚假公证、虚假仲裁、虚假诉讼等行为。
调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害国家利益、公共利益或者第三人合法权益的，应当终止调解，并如实记载调解终止理由。
依法惩处缠访、闹访以及其他扰乱矛盾纠纷排查化解工作秩序的违法行为。
-/

/- 第二款调解终止及记录。调解中发现当事人恶意串通，损害国家利益、公共利益或第三人合法权益之一的，应终止调解并如实记载理由 -/
def triggersMediationDuties (inMediation foundMaliciousCollusion
    harmsState harmsPublic harmsThirdParty : Bool) : Bool :=
  inMediation && foundMaliciousCollusion && (harmsState || harmsPublic || harmsThirdParty)

theorem thirdPartyHarm_requiresTerminationAndRecord (harmsState harmsPublic : Bool) :
    triggersMediationDuties true true harmsState harmsPublic true = true := by
  simp [triggersMediationDuties]

example : triggersMediationDuties true true false true false = true := by decide
example : triggersMediationDuties true true false false false = false := by decide
example : triggersMediationDuties true false false false true = false := by decide

end LocalLaw.«河北省».«承德市».«承德市基层矛盾纠纷排查化解条例»
