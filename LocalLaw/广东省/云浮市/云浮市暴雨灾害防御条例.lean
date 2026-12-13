import Std

/- 《云浮市暴雨灾害防御条例》
云浮市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
-/

namespace LocalLaw.«广东省».«云浮市».«云浮市暴雨灾害防御条例»

/- 原文
第三十九条　各级人民政府、有关部门及其工作人员在暴雨灾害防御工作中已经依法履行法定职责，但因不可抗力等原因造成损失的，依法免予或者不予追责问责；查明负有责任的工作人员有主动采取措施，有效挽回损失、避免损失扩大的，依法从轻、减轻处分。
-/

/- 第一分句，免予或者不予追责问责。本模型取明列的不可抗力情形，核对已依法履行法定职责及损失由不可抗力所致 -/
def qualifiesForForceMajeureExemption (lawfulPerformance lossFromForceMajeure : Bool) : Bool :=
  lawfulPerformance && lossFromForceMajeure

theorem forceMajeureAloneInsufficient :
    qualifiesForForceMajeureExemption false true = false := by decide

example : qualifiesForForceMajeureExemption true true = true := by decide
example : qualifiesForForceMajeureExemption true false = false := by decide

end LocalLaw.«广东省».«云浮市».«云浮市暴雨灾害防御条例»
