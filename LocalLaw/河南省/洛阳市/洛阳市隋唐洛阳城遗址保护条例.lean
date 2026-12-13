import Std

/- 《洛阳市隋唐洛阳城遗址保护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2008-10-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ede5f02dac
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市隋唐洛阳城遗址保护条例»

/- 原文
第五条　隋唐洛阳城遗址保护工作，实行国家保护与社会保护相结合的原则，贯彻"保护为主、抢救第一、合理利用、加强管理"的方针，确保隋唐洛阳城遗址及其历史风貌和自然环境的真实性、完整性。
-/

/- 隋唐洛阳城遗址保护原则与目标。国家保护与社会保护结合，落实保护、抢救、合理利用与管理方针，确保遗址及其历史风貌和自然环境的真实性和完整性。 -/
def suitangProtection (stateProtection socialProtection conservation rescue appropriateUse management authenticity integrity : Bool) : Bool :=
  stateProtection && socialProtection && conservation && rescue && appropriateUse && management && authenticity && integrity

theorem suitangProtection_requires_integrity (a b c d e f g : Bool) :
    suitangProtection a b c d e f g false = false := by
  simp [suitangProtection]

example : suitangProtection true true true true true true true true = true := by decide
example : suitangProtection true false true true true true true true = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市隋唐洛阳城遗址保护条例»
