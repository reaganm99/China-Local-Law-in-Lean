import Std

/- 《唐山市职工工资集体协商条例》
唐山市人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-09-29
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市职工工资集体协商条例»

/- 原文
第十四条　协商双方均可以书面委托本单位以外的专业人员作为协商代表，受委托的协商代表不得担任首席代表，人数不得超过本方代表的三分之一。
-/

/- 外部专业人员担任协商代表。应书面委托，受委托者不得任首席，人数不得超过本方代表的三分之一 -/
def externalDelegatesAllowed (written hasDelegatedChief : Bool) (externalCount totalCount : Nat) :
    Bool :=
  written && !hasDelegatedChief && decide (3 * externalCount ≤ totalCount)

theorem sevenRepresentativesAllowAtMostTwoDelegates (externalCount : Nat) :
    externalDelegatesAllowed true false externalCount 7 = true ↔ externalCount ≤ 2 := by
  simp only [externalDelegatesAllowed, Bool.not_false, Bool.true_and, decide_eq_true_eq]
  omega

example : externalDelegatesAllowed true false 2 6 = true := by decide
example : externalDelegatesAllowed true false 2 5 = false := by decide
example : externalDelegatesAllowed true true 1 6 = false := by decide

/- 原文
第二十二条　职工方协商代表履行职责期间，企业不得单方解除其劳动合同，但《中华人民共和国劳动合同法》第三十六条、第三十九条规定的情形除外。
职工方协商代表履行职责期间，企业无正当理由不得调整其工作岗位，确因工作需要变更工作岗位的，应当事先征得本人和企业工会或者上级工会同意。
职工方协商代表履行职责期间，劳动合同期满的，劳动合同期限自动延长至履行职责终止。
-/

/- 第二款。职工方协商代表履职期间，确因工作需要变更岗位应事先取得本人同意及企业工会或上级工会同意 -/
def representativeTransferAllowed (workNeed employeeConsent enterpriseUnionConsent higherUnionConsent : Bool) :
    Bool :=
  workNeed && employeeConsent && (enterpriseUnionConsent || higherUnionConsent)

theorem unionConsentCannotReplaceRepresentativeConsent
    (enterpriseUnionConsent higherUnionConsent : Bool) :
    representativeTransferAllowed true false enterpriseUnionConsent higherUnionConsent = false := by
  simp [representativeTransferAllowed]

example : representativeTransferAllowed true true false true = true := by decide
example : representativeTransferAllowed true true true false = true := by decide
example : representativeTransferAllowed true true false false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市职工工资集体协商条例»
