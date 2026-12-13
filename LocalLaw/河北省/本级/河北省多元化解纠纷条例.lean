import Std

/- 《河北省多元化解纠纷条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-03-28
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
-/

namespace LocalLaw.«河北省».«本级».«河北省多元化解纠纷条例»

/- 原文
第五十条　对仲裁机构制作的发生法律效力的调解书、裁决书，公证机构出具的有强制执行力的公证债权文书，人民法院确认有效的调解协议，一方当事人逾期不履行的，对方当事人可以依法向有管辖权的人民法院申请执行。
-/

/- 逾期不履行时申请执行。区分三类执行依据，并要求一方逾期不履行及所申请法院有管辖权 -/
inductive EnforcementBasis where
  | arbitralDocument (effective : Bool)
  | notarizedDebt (enforceable : Bool)
  | mediatedAgreement (confirmedByCourt : Bool)
  | other

def mayApplyToEnforce (basis : EnforcementBasis) (overdueNonperformance courtHasJurisdiction : Bool) : Bool :=
  let qualifyingBasis := match basis with
    | .arbitralDocument effective => effective
    | .notarizedDebt enforceable => enforceable
    | .mediatedAgreement confirmedByCourt => confirmedByCourt
    | .other => false
  qualifyingBasis && overdueNonperformance && courtHasJurisdiction

theorem mayApplyToEnforceNotarialDebt :
    mayApplyToEnforce (.notarizedDebt true) true true = true := rfl

example : mayApplyToEnforce (.arbitralDocument true) true true = true := rfl
example : mayApplyToEnforce (.mediatedAgreement true) true false = false := rfl
example : mayApplyToEnforce (.notarizedDebt false) true true = false := rfl

/- 原文
第六十五条　各类调解组织应当依法实行调解员回避制度。
有下列情形之一的，调解员应当自行回避。但是经当事人一致同意由其调解的除外：
（一）是一方当事人或者其代理人近亲属的；
（二）与调解事项有利害关系的；
（三）其他可能影响公正调解的。
调解员有前款规定情形的，当事人有权要求其回避。当事人要求回避的，调解组织应当及时更换调解员。
-/

/- 调解员自行回避。一方当事人或代理人的近亲属、与事项有利害关系或其他可能影响公正的情形触发自行回避，当事人一致同意的除外 -/
def mustRecuse (closeRelative interested otherFairnessConcern unanimousConsent : Bool) : Bool :=
  (closeRelative || interested || otherFairnessConcern) && !unanimousConsent

theorem unanimousConsentExceptsSelfRecusal (relative interest concern : Bool) :
    mustRecuse relative interest concern true = false := by
  simp [mustRecuse]

example : mustRecuse false true false false = true := rfl
example : mustRecuse true false false true = false := rfl
example : mustRecuse false false false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省多元化解纠纷条例»
