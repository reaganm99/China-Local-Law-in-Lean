import Std

/- 《绥化市保护松花江新发饮用水水源规定》
绥化市人民代表大会常务委员会 · 索引公布日 2025-06-05，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
-/

namespace LocalLaw.«黑龙江省».«绥化市».«绥化市保护松花江新发饮用水水源规定»

/- 原文
第十七条　违反本规定，负有职责的人民政府以及有关部门滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法处理。
-/

/- 第十七条。负有职责的政府或有关部门违反本规定且有滥用职权、玩忽职守或徇私舞弊情形时，依法处理两类直接责任人员 -/
def waterSourceAccountabilityApplies (coveredBody violates abuse neglect favoritism
    supervisor otherDirectlyResponsible : Bool) : Bool :=
  coveredBody && violates && (abuse || neglect || favoritism) &&
    (supervisor || otherDirectlyResponsible)

theorem waterSourceNeglectTriggersAccountability (abuse favoritism : Bool) :
    waterSourceAccountabilityApplies true true abuse true favoritism true false = true ∧
    waterSourceAccountabilityApplies true true abuse true favoritism false true = true := by
  simp [waterSourceAccountabilityApplies]

example : waterSourceAccountabilityApplies true true false false true false true = true := by decide
example : waterSourceAccountabilityApplies true false true true true true false = false := by decide

end LocalLaw.«黑龙江省».«绥化市».«绥化市保护松花江新发饮用水水源规定»
