import Std

/- 《河北省社会信用信息条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
-/

namespace LocalLaw.«河北省».«本级».«河北省社会信用信息条例»

/- 原文
第二十五条　查询社会信用信息应当按照社会信用信息工作主管部门规定的程序进行。
查询自然人非公开的社会信用信息的，应当经被查询人书面授权，自然人查询本人信息的须进行实名认证。
查询法人和非法人组织非公开的社会信用信息的，应当经被查询单位书面授权，法人和非法人组织查询本单位信息的须出具本单位书面证明。法律、行政法规另有规定的除外。
-/

/- 查询自然人非公开信用信息。在规定程序下，查询本人信息须实名认证，查询他人信息须经书面授权 -/
def privateIndividualQuery (followsProcedure selfQuery realName verifiedWrittenConsent : Bool) : Bool :=
  followsProcedure && (if selfQuery then realName else verifiedWrittenConsent)

theorem selfQueryAllowedWithRealName (writtenConsent : Bool) :
    privateIndividualQuery true true true writtenConsent = true := by
  rfl

example : privateIndividualQuery true false false true = true := by decide
example : privateIndividualQuery true false true false = false := by decide
example : privateIndividualQuery false true true true = false := by decide

/- 原文
第二十六条　公共信用信息中的失信信息披露期限为五年，超过五年的转为档案保存。披露期限届满的公共信用信息中的失信信息采用授权方式查询。法律、行政法规另有规定的除外。
-/

/- 公共信用信息中的失信信息。无法律或行政法规另行规定时，披露期限为五年，逾期转为档案，期满采用授权方式查询 -/
def archiveRequired (elapsedYears : Nat) (otherLegalRule : Bool) : Bool :=
  !otherLegalRule && decide (5 < elapsedYears)

def authorizationRequired (elapsedYears : Nat) (otherLegalRule : Bool) : Bool :=
  !otherLegalRule && decide (5 ≤ elapsedYears)

theorem overFiveYearsArchivedAndAuthorized (years : Nat) (h : 5 < years) :
    archiveRequired years false = true ∧ authorizationRequired years false = true := by
  simp [archiveRequired, authorizationRequired, h, Nat.le_of_lt h]

example : archiveRequired 5 false = false ∧ authorizationRequired 5 false = true := by decide
example : archiveRequired 6 false = true ∧ authorizationRequired 6 false = true := by decide
example : archiveRequired 6 true = false ∧ authorizationRequired 6 true = false := by decide

end LocalLaw.«河北省».«本级».«河北省社会信用信息条例»
