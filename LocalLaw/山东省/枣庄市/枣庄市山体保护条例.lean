import Std

/- 《枣庄市山体保护条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市山体保护条例»

/- 原文
第十一条　山体保护分为一级保护、二级保护和一般保护。
-/

/- 山体保护等级。山体分为一级、二级和一般保护。 -/
inductive MountainProtectionGrade where
  | first | second | general
  deriving DecidableEq

def protectionGrades : List MountainProtectionGrade :=
  [.first, .second, .general]

theorem protectionGradesAreThree : protectionGrades.length = 3 := by decide

example : MountainProtectionGrade.general ∈ protectionGrades := by decide
example : protectionGrades.length ≠ 2 := by decide

/- 原文
第十二条　下列山体应当纳入一级保护：
1.  自然保护区、风景名胜区、地质公园、森林公园及其外围保护地带的山体；
2.  城区范围内的山体；
（三）铁路、高速公路、机场专用道路两侧可视范围内的山体；
（四）饮用水水源保护区内的山体；
（五）历史文化名镇、历史文化名村、地质遗迹保护区以及不可移动文物保护范围内的山体；
（六）其他需要纳入一级保护的山体。
-/

/- 第二项城区范围内的山体。位于城区范围内的山体应纳入一级保护。 -/
def meetsUrbanFirstGradeCriterion (isMountain inUrbanArea : Bool) : Bool :=
  isMountain && inUrbanArea

theorem meetsUrbanFirstGradeCriterionInSpecifiedCase : meetsUrbanFirstGradeCriterion true true = true := by decide

example : meetsUrbanFirstGradeCriterion true true = true := by decide
example : meetsUrbanFirstGradeCriterion true false = false := by decide

/- 原文
第十四条　山体保护范围内一级和二级保护以外的山体纳入一般保护。
-/

/- 一般保护划分。保护范围内未纳入一级或二级保护的山体纳入一般保护。 -/
def belongsToGeneralProtection (withinProtectionArea firstGrade secondGrade : Bool) : Bool :=
  withinProtectionArea && !(firstGrade || secondGrade)

theorem belongsToGeneralProtectionInSpecifiedCase : belongsToGeneralProtection true false false = true := by decide

example : belongsToGeneralProtection true false false = true := by decide
example : belongsToGeneralProtection true false true = false := by decide

/- 原文
第十八条　一级保护山体除下列项目外，禁止其他侵占、破坏山体的行为：
（一）重要基础设施、公共服务设施；
（二）必要的山体景观游赏设施；
（三）军事、保密等特殊用途设施。
-/

/- 第一、二项所列项目例外。重要基础设施、公共服务设施或必要山体景观游赏设施属于所选项目例外。 -/
def isCivilProjectException (importantInfrastructure publicService necessaryScenicFacility : Bool) : Bool :=
  importantInfrastructure || publicService || necessaryScenicFacility

theorem isCivilProjectExceptionInSpecifiedCase : isCivilProjectException false true false = true := by decide

example : isCivilProjectException false true false = true := by decide
example : isCivilProjectException false false false = false := by decide

/- 原文
第二十四条　破损山体修复治理工作实行"谁开发谁修复、谁破坏谁治理"的责任机制，坚持边开发利用、边修复治理的原则。
-/

/- 开发与破坏主体的修复治理责任。开发主体承担修复责任，破坏主体承担治理责任。 -/
inductive RestorationDuty where
  | repair | remediate
  deriving DecidableEq

def mountainRestorationDuties (developed damaged : Bool) : List RestorationDuty :=
  (if developed then [.repair] else []) ++ (if damaged then [.remediate] else [])

theorem developerAndDamagerHasBothDuties :
    mountainRestorationDuties true true = [.repair, .remediate] := by decide

example : mountainRestorationDuties true false = [.repair] := by decide
example : RestorationDuty.repair ∉ mountainRestorationDuties false true := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市山体保护条例»
