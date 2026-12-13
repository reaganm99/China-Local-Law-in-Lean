import Std

/- 《洛阳市邙山陵墓群保护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2011-12-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市邙山陵墓群保护条例»

/- 原文
第四条　邙山陵墓群保护工作，实行国家保护为主与社会保护相结合的原则，贯彻"保护为主、抢救第一、合理利用、加强管理"的方针，确保邙山陵墓群及其历史风貌和自然环境的真实性、完整性。
-/

/- 邙山陵墓群保护原则与目标。国家保护居主导地位并与社会保护结合，落实保护、抢救、合理利用与管理方针，确保遗产及其历史风貌和自然环境的真实性和完整性。 -/
def mangshanProtection (stateProtection socialProtection conservation rescue appropriateUse management authenticity integrity : Bool) : Bool :=
  stateProtection && socialProtection && conservation && rescue && appropriateUse && management && authenticity && integrity

theorem mangshanProtection_requires_integrity (a b c d e f g : Bool) :
    mangshanProtection a b c d e f g false = false := by
  simp [mangshanProtection]

example : mangshanProtection true true true true true true true true = true := by decide
example : mangshanProtection true false true true true true true true = false := by decide

/- 原文
第十五条　在邙山陵墓群保护范围内，不得进行与邙山陵墓群保护无关的工程建设或者爆破、钻探、挖掘等作业。确需进行工程建设或者爆破、钻探、挖掘等作业的，应当符合邙山陵墓群保护规划，依法履行相关报批手续。
-/

/- 保护范围内普通工程建设的规划与报批。保护范围内与陵墓群保护无关的普通工程建设适用禁止规则。符合保护需要且确有必要的普通工程建设须符合保护规划并依法报批。 -/
def ordinaryConstructionAllowed (within related necessary plan approved : Bool) : Bool :=
  !within || (related && necessary && plan && approved)

theorem construction_without_approval (related necessary plan : Bool) :
    ordinaryConstructionAllowed true related necessary plan false = false := by
  simp [ordinaryConstructionAllowed]

example : ordinaryConstructionAllowed true true true true true = true := by decide
example : ordinaryConstructionAllowed true false true true true = false := by decide
example : ordinaryConstructionAllowed true true true false true = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市邙山陵墓群保护条例»
