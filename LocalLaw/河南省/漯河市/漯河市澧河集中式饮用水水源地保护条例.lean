import Std

/- 《漯河市澧河集中式饮用水水源地保护条例》
漯河市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
-/

namespace LocalLaw.«河南省».«漯河市».«漯河市澧河集中式饮用水水源地保护条例»

/- 原文
第三条　澧河集中式饮用水水源地保护坚持预防为主、保护优先、综合治理、公众参与、损害担责的原则。
-/

/- 水源地保护公众参与和损害担责原则。保护应体现公众参与和损害担责原则 -/
def rule3 (publicParticipation accountability : Bool) : Bool := publicParticipation && accountability

theorem participationAloneInsufficient : rule3 true false = false := by rfl

example : rule3 true true = true := by decide
example : rule3 true false = false := by decide

/- 原文
第二十一条　西城区管委会根据市人民政府授权，依照本条例负责本辖区内的澧河集中式饮用水水源地保护工作。
-/

/- 西城区管委会。市政府授权且属于辖区时，管委会承担水源地保护 -/
def rule21 (authorized inDistrict : Bool) : Bool := authorized && inDistrict

theorem authorizedSourceProtection : rule21 true true = true := by rfl

example : rule21 true true = true := by decide
example : rule21 false true = false := by decide

end LocalLaw.«河南省».«漯河市».«漯河市澧河集中式饮用水水源地保护条例»
