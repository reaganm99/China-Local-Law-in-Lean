import Std

/- 《长治市漳泽湖生态保护与修复条例》
长治市人民代表大会常务委员会 · 索引公布日 2023-04-05，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
-/

namespace LocalLaw.«山西省».«长治市».«长治市漳泽湖生态保护与修复条例»

/- 原文
第四条　漳泽湖生态保护与修复工作应当遵循科学规划、生态优先、绿色发展、综合治理、永续利用、公众参与的原则，实施水量、水质、生态、功能和生物多样性等保护与修复。
-/

/- 保护与修复工作的规划原则。仅建模科学规划、生态优先与公众参与三项原则 -/
def selectedPlanningPrinciples (scientific ecological publicParticipation : Bool) : Bool :=
  scientific && ecological && publicParticipation

theorem planningWithoutParticipationFails (scientific ecological : Bool) :
    selectedPlanningPrinciples scientific ecological false = false := by
  simp [selectedPlanningPrinciples]

example : selectedPlanningPrinciples true true true = true := by decide
example : selectedPlanningPrinciples true true false = false := by decide

/- 原文
第十一条　漳泽湖的开发利用应当以不影响湖区功能和不超过生态环境承载力为前提，开发利用项目应当以生态、文化、旅游、康养、休闲为主。
-/

/- 开发利用的前提。开发利用须同时不影响湖区功能且不超过生态环境承载力 -/
def satisfiesDevelopmentPrerequisites (preservesFunction withinCapacity : Bool) : Bool :=
  preservesFunction && withinCapacity

theorem overCapacityFailsDespitePreservedFunction :
    satisfiesDevelopmentPrerequisites true false = false := by decide

example : satisfiesDevelopmentPrerequisites true true = true := by decide
example : satisfiesDevelopmentPrerequisites false true = false := by decide

end LocalLaw.«山西省».«长治市».«长治市漳泽湖生态保护与修复条例»
