import Std

/- 《渭南市魏长城保护条例》
渭南市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市魏长城保护条例»

/- 原文
第十一条　在魏长城保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；因特殊情况需要进行的，依法报请批准，并必须保证魏长城的安全。
-/

/- 魏长城保护范围内非文物保护建设工程的审批。特殊情况确需开展非文物保护建设工程的，依法报批且须保证魏长城安全。 -/
def constructionException
    (withinProtectedArea nonHeritageConstruction specialNeed statutoryApproval wallSafety : Bool) :
    Bool :=
  withinProtectedArea && nonHeritageConstruction && specialNeed && statutoryApproval && wallSafety

theorem approvalAloneInsufficient :
    constructionException true true true true false = false := by decide

example : constructionException true true true true true = true := by decide
example : constructionException true true true false true = false := by decide

end LocalLaw.«陕西省».«渭南市».«渭南市魏长城保护条例»
