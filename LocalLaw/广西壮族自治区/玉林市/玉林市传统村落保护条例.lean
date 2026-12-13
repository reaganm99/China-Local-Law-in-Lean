import Std

/- 《玉林市传统村落保护条例》
玉林市人民代表大会常务委员会 · 索引公布日 2019-04-16，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市传统村落保护条例»

/- 原文
第二十一条　传统村落保护范围包括核心保护区、建设控制地带和风貌协调区。
-/

/- 限传统村落保护范围所含区域。。保护范围涵盖核心保护区、建设控制地带和风貌协调区。以各区域已划入的事实为输入。 -/
def includesProtectionZones (core constructionControl landscapeCoordination : Bool) : Bool :=
  core && constructionControl && landscapeCoordination

theorem missingConstructionControlZoneFails (core landscapeCoordination : Bool) :
    includesProtectionZones core false landscapeCoordination = false := by
  cases core <;> cases landscapeCoordination <;> decide

example : includesProtectionZones true true true = true := by decide
example : includesProtectionZones true true false = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市传统村落保护条例»
