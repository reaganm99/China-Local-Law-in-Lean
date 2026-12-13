import Std

/- 《成都市行政执法责任制条例》
成都市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288457213c7f
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288457213c7f
-/

namespace LocalLaw.«四川省».«成都市».«成都市行政执法责任制条例»

/- 原文
第六条　行政执法机关的主要负责人为行政执法责任制的责任人。
-/

/- 行政执法责任制责任人。行政执法机关的主要负责人担任行政执法责任制责任人 -/
def administrativeEnforcementResponsibility (administrativeEnforcementAgency principalHead : Bool) : Bool :=
  administrativeEnforcementAgency && principalHead

theorem administrativeEnforcementResponsibilityBoundary :
    administrativeEnforcementResponsibility true true = true ∧ administrativeEnforcementResponsibility true false = false := by decide

example : administrativeEnforcementResponsibility true true = true := by decide
example : administrativeEnforcementResponsibility true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市行政执法责任制条例»
