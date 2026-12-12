import Std

/- 《广西壮族自治区农业机械安全监督管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农业机械安全监督管理条例»

/- 原文
第十条　初次申领实行登记管理的农业机械号牌、行驶证的，应当自购置之日起30日内，到农业机械所有人住所地的农机监理机构申请注册登记，并提交以下证明、凭证：
（一）农业机械所有人的身份证明；
（二）农业机械购置发票等来历证明；
（三）农业机械出厂合格证明或者进口农业机械进口凭证；
（四）法律、法规规定应当提交的其他证明、凭证。
-/

/- 登记管理农业机械首次申领号牌、行驶证。检验注册申请时限、地点与所附证明 -/
def initialRegistrationMeetsRequirements
    (daysSincePurchase : Nat)
    (atResidenceAgency ownerId provenance factoryProof importProof otherRequiredProofs : Bool) : Bool :=
  (daysSincePurchase ≤ 30) && atResidenceAgency && ownerId && provenance &&
    (factoryProof || importProof) && otherRequiredProofs

theorem initialRegistrationNeedsFactoryOrImportProof
    (days : Nat) (agency id origin factory imported other : Bool)
    (h : initialRegistrationMeetsRequirements days agency id origin factory imported other = true) :
    factory = true ∨ imported = true := by
  unfold initialRegistrationMeetsRequirements at h
  simp only [Bool.and_eq_true, Bool.or_eq_true] at h
  exact h.1.2

example : initialRegistrationMeetsRequirements 30 true true true false true true = true := by decide
example : initialRegistrationMeetsRequirements 31 true true true true false true = false := by decide
example : initialRegistrationMeetsRequirements 30 true true true false false true = false := by decide

/- 原文
第十二条　申请人提交的申请材料不齐全或者不符合法定形式的，农机监理机构应当当场或者在5日内一次告知需要补正的全部内容；逾期不告知的，自收到申请材料之日起即为受理。
申请材料存在可以当场更正的错误的，应当允许申请人当场更正。申请人对已被告知需要补正申请材料的，应当自被告知之日起20日内提交全部补正的申请材料。
-/

/- 登记申请材料不齐全或不符合法定形式。五日内应一次告知全部补正内容，逾期不告知视为自收件日起受理 -/
def deemedAcceptedAtReceipt
    (complete inLegalForm : Bool) (elapsedDays : Nat)
    (fullCorrectionNoticeDay : Option Nat) : Bool :=
  !(complete && inLegalForm) && (5 < elapsedDays) &&
    !(fullCorrectionNoticeDay.any (fun day => decide (day ≤ 5)))

theorem missingNoticeAfterDeadlineDeemsAcceptance
    (inLegalForm : Bool) (days : Nat) (h : 5 < days) :
    deemedAcceptedAtReceipt false inLegalForm days none = true := by
  simp [deemedAcceptedAtReceipt, h]

example : deemedAcceptedAtReceipt false true 6 none = true := by decide
example : deemedAcceptedAtReceipt true false 6 (some 5) = false := by decide
example : deemedAcceptedAtReceipt true false 5 none = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农业机械安全监督管理条例»
