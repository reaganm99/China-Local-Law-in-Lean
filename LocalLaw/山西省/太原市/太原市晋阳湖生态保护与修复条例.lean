import Std

/- 《太原市晋阳湖生态保护与修复条例》
太原市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
-/

namespace LocalLaw.«山西省».«太原市».«太原市晋阳湖生态保护与修复条例»

/- 原文
第十三条　晋阳湖的开发利用应当以不影响湖区功能和不超过生态环境承载力为前提，开发利用项目应当以生态、文化、旅游、康养、休闲为主。
-/

/- 开发利用前提。开发利用不得影响湖区功能，且环境负荷不得超过生态环境承载力。 -/
def meetsDevelopmentPrerequisites (affectsLakeFunctions : Bool) (load capacity : Nat) : Prop :=
  affectsLakeFunctions = false ∧ load ≤ capacity

theorem developmentAtCapacityRequiresLakeFunctionsUnaffected (affectsLakeFunctions : Bool) (capacity : Nat) :
    meetsDevelopmentPrerequisites affectsLakeFunctions capacity capacity ↔ affectsLakeFunctions = false := by
  simp [meetsDevelopmentPrerequisites]

example : meetsDevelopmentPrerequisites false 100 100 := by unfold meetsDevelopmentPrerequisites; decide
example : ¬ meetsDevelopmentPrerequisites false 101 100 := by unfold meetsDevelopmentPrerequisites; decide

/- 原文
第十七条　在三级保护区内，控制下列行为：
（一）开山采石、采矿、挖砂取土；
（二）建设人造景点、滑雪场、索道等大型项目；
（三）法律法规规定的其他行为。
属于事关经济社会发展的重大建设项目，经有关部门论证，依法办理有关审批手续后方可实施。
-/

/- 第二款重大建设项目。对三级保护区内受控的重大建设项目，项目须事关经济社会发展，并经有关部门论证及依法办理有关审批手续后方可实施。 -/
def meetsMajorProjectConditions (importantForDevelopment reviewed approvalsCompleted : Bool) : Bool :=
  importantForDevelopment && reviewed && approvalsCompleted

theorem majorProjectReviewDoesNotSuffice :
    meetsMajorProjectConditions true true false = false := by decide

example : meetsMajorProjectConditions true true true = true := by decide
example : meetsMajorProjectConditions true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市晋阳湖生态保护与修复条例»
