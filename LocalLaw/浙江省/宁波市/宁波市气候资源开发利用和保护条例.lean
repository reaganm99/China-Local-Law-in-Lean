import Std

/- 《宁波市气候资源开发利用和保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2017-06-09，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市气候资源开发利用和保护条例»

/- 原文
第十三条　市和区县（市）人民政府负责组织气象、发展和改革、城乡规划、国土资源、环境保护、农业、林业、海洋与渔业等机构和部门，根据国民经济和社会发展规划和气候资源区划，编制气候资源开发利用和保护规划，并予以公布。
气候资源开发利用和保护规划应当包括下列内容:
（一）气候资源监测、分析、评价系统建设；
（二）气候资源开发利用的方向和重点；
（三）气候资源保护的范围；
（四）气候资源开发利用项目适合建设的范围；
（五）气候资源开发利用和保护措施。
-/

/- 第二款规划内容。规划应包括监测分析评价系统建设、开发利用的方向和重点、保护范围、项目适建范围及开发利用和保护措施 -/
def hasRequiredPlanContents (monitoringSystem priorities protectionAreas suitableAreas measures : Bool) :
    Prop :=
  monitoringSystem = true ∧ priorities = true ∧ protectionAreas = true ∧
    suitableAreas = true ∧ measures = true

theorem missingSuitableProjectAreas : ¬ hasRequiredPlanContents true true true false true := by
  intro contents
  cases contents.2.2.2.1

example : hasRequiredPlanContents true true true true true := by
  unfold hasRequiredPlanContents
  decide

example : ¬ hasRequiredPlanContents true true false true true := by
  unfold hasRequiredPlanContents
  decide

/- 原文
第三十一条　经气候可行性论证的气候资源开发利用项目，建设单位应当根据气候可行性论证报告，采取相应对策和措施，预防项目风险，减轻不利影响，提高气候资源利用效率。
已经实施的建设项目对气候资源造成了重大不利影响的，气象主管机构应当向建设项目所在地的区县（市）人民政府提出建议，区县（市）人民政府应当责成有关部门和建设单位采取相应的补救措施。
-/

/- 第二款重大不利影响的补救。项目已经实施且对气候资源造成重大不利影响时，气象主管机构应提出建议，项目所在地的区县（市）政府应责成补救 -/
def meetsRemedialDuties (implemented seriousImpact recommendation remedyOrdered : Bool) : Prop :=
  implemented = true ∧ seriousImpact = true → recommendation = true ∧ remedyOrdered = true

theorem recommendationAloneInsufficient : ¬ meetsRemedialDuties true true true false := by
  intro meetsDuties
  have ordered := (meetsDuties ⟨rfl, rfl⟩).2
  cases ordered

example : meetsRemedialDuties true true true true := by
  unfold meetsRemedialDuties
  decide

example : meetsRemedialDuties false true false false := by
  unfold meetsRemedialDuties
  decide

example : ¬ meetsRemedialDuties true true false false := by
  unfold meetsRemedialDuties
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市气候资源开发利用和保护条例»
