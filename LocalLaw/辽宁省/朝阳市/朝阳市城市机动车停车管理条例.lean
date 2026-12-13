import Std

/- 《朝阳市城市机动车停车管理条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2022-05-13，施行日 2022-06-15
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市城市机动车停车管理条例»

/- 原文
第七条　市、县城市管理综合行政执法部门应当会同同级公安机关交通管理、住房与城乡建设管理、城乡规划、发展改革等部门，根据国土空间规划和城市综合交通体系规划，结合城市建设发展和城市道路交通发展需要，编制停车设施规划，经本级人民政府批准后，纳入控制性详细规划。
停车设施规划应当综合考虑人口规模、机动车保有量、停车供需矛盾等因素，内容应当包括停车管理政策导向和目标、停车设施的区域布局、设置规模、中长期建设计划、建设时序等。
-/

/- 停车设施规划纳入控制性详细规划。核对同级多部门会同编制、依据两类规划并经本级政府批准的程序要件。 -/
def parkingPlanProcedure (jointPreparation landPlan transitPlan approved : Bool) : Bool :=
  jointPreparation && landPlan && transitPlan && approved

theorem parkingPlanNeedsApproval (jointPreparation landPlan transitPlan : Bool) :
    parkingPlanProcedure jointPreparation landPlan transitPlan false = false := by
  simp [parkingPlanProcedure]

example : parkingPlanProcedure true true true true = true := by decide
example : parkingPlanProcedure true false true true = false := by decide

/- 原文
第八条　市、县住房和城乡建设管理部门应当会同同级公安机关交通管理、城市管理综合行政执法等部门，根据本地区停车设施规划，制定本行政区域的公共停车场年度建设计划，经本级人民政府批准后组织实施。
公共停车场年度建设计划应当包括老旧小区、学校、大型医院、重点商务地区等供需矛盾突出区域的停车综合改善方案。
-/

/- 公共停车场年度建设计划。核对组织实施前的共同制定、规划依据、改善方案及政府批准。 -/
def annualParkingPlanReady (jointDraft basedOnPlan improvement approved : Bool) : Bool :=
  jointDraft && basedOnPlan && improvement && approved

theorem annualParkingPlanNeedsImprovement (jointDraft basedOnPlan approved : Bool) :
    annualParkingPlanReady jointDraft basedOnPlan false approved = false := by
  simp [annualParkingPlanReady]

example : annualParkingPlanReady true true true true = true := by decide
example : annualParkingPlanReady true true true false = false := by decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市城市机动车停车管理条例»
