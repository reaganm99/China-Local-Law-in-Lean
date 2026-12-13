import Std

/- 《平顶山市城乡规划建设管理条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2025-12-31，施行日 2025-12-31
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市城乡规划建设管理条例»

/- 原文
第二十九条　违法建设当事人对限期拆除的行政决定申请行政复议或者提起行政诉讼的，除行政复议机关依法决定停止执行、人民法院依法裁定停止执行或者作出行政决定的机关认为需要停止执行外，不停止执行。
-/

/- 限期拆除决定受到行政复议或行政诉讼挑战的情形。当事人申请行政复议或提起行政诉讼后，决定继续执行，除非复议机关依法决定停止、法院依法裁定停止或作出决定的机关认为需要停止。 -/
def continuesExecutionDuringChallenge
    (reviewAuthorityLawfullyStays courtLawfullyStays issuingAuthorityRequiresStay : Bool) : Bool :=
  !(reviewAuthorityLawfullyStays || courtLawfullyStays || issuingAuthorityRequiresStay)

theorem executionContinuesWithoutStayGround :
    continuesExecutionDuringChallenge false false false = true := by decide

example : continuesExecutionDuringChallenge false false false = true := by decide
example : continuesExecutionDuringChallenge true false false = false := by decide
example : continuesExecutionDuringChallenge false true false = false := by decide
example : continuesExecutionDuringChallenge false false true = false := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市城乡规划建设管理条例»
