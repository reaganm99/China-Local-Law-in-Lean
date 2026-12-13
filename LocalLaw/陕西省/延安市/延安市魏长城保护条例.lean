import Std

/- 《延安市魏长城保护条例》
延安市人民代表大会常务委员会 · 索引公布日 2026-09-30，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
-/

namespace LocalLaw.«陕西省».«延安市».«延安市魏长城保护条例»

/- 原文
第十一条　在魏长城保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；因特殊情况需要进行的，依法报请批准，并必须保证魏长城的安全。
-/

/- 保护范围内非文物保护建设工程的特别程序。魏长城保护范围内其他建设工程因特殊情况需要进行的，须依法报请批准并保证魏长城安全。 -/
def greatWallConstructionExceptionRule (inside : Bool) (nonPreservationWork : Bool) (specialNeed : Bool) (approved : Bool) (safeguards : Bool) : Bool :=
  inside && nonPreservationWork && specialNeed && approved && safeguards

theorem greatWallConstructionException : greatWallConstructionExceptionRule true true true true true = true := by decide

example : greatWallConstructionExceptionRule true true true true true = true := by decide
example : greatWallConstructionExceptionRule true true true false true = false := by decide

end LocalLaw.«陕西省».«延安市».«延安市魏长城保护条例»
