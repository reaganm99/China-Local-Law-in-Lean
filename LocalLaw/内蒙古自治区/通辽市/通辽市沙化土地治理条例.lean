import Std

/- 《通辽市沙化土地治理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市沙化土地治理条例»

/- 原文
第十一条　市、旗县级、苏木乡镇人民政府在沙化土地治理中应当按照适地适树适草原则，选择抗逆性强的优良树种、草种，科学造林种草，对已经栽植的大面积人工纯林逐步进行混交林改造。
-/

/- 沙化土地治理中的林分改造。适用人民政府在沙化土地治理中对已栽植的大面积人工纯林逐步进行混交林改造。 -/
def article11ConversionRequired
    (coveredGovernment desertificationTreatment planted large artificialPureStand : Bool) : Bool :=
  coveredGovernment && desertificationTreatment && planted && large && artificialPureStand

theorem existingLargePlantationNeedsConversion :
    article11ConversionRequired true true true true true = true := by decide

example : article11ConversionRequired true true true false true = false := by decide
example : article11ConversionRequired true false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市沙化土地治理条例»
