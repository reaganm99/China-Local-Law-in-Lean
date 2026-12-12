import Std

/- 《无锡市城市道路管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2023-12-12
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市城市道路管理条例»

/- 原文
第十四条　政府投资的城市道路的养护、维修工作，应当依法通过招投标等形式确定养护、维修作业单位，市政行政主管部门应当与养护、维修作业单位签订养护、维修作业合同。
-/

/- 政府投资城市道路养护维修。养护维修作业单位须经招投标等合法形式确定，市政行政主管部门须与之签订养护维修作业合同 -/
def governmentRoadMaintenanceRequirementsMet (lawfulSelection municipalContract : Bool) :
    Bool :=
  lawfulSelection && municipalContract

theorem governmentRoadMaintenanceRequiresSelectionAndContract
    (lawfulSelection municipalContract : Bool)
    (h : governmentRoadMaintenanceRequirementsMet lawfulSelection municipalContract = true) :
    lawfulSelection = true ∧ municipalContract = true := by
  cases lawfulSelection <;> cases municipalContract <;> simp_all [governmentRoadMaintenanceRequirementsMet]

example : governmentRoadMaintenanceRequirementsMet true true = true := by decide
example : governmentRoadMaintenanceRequirementsMet true false = false := by decide

/- 原文
第三十三条　严格限制在城市道路规划红线范围内设置门前台阶、坡道及其他开设路口的行为。确需在城市道路上修筑出入通道口的，应当提交自然资源规划部门审定通过的有关设计文件，到公安交通管理部门、市政行政主管部门办理有关手续，并按照批准的要求进行修筑。
-/

/- 确需修筑城市道路出入通道口。确需修筑时应提交经自然资源规划部门审定的设计文件，向公安交通管理、市政行政主管两部门办理手续，并按批准要求修筑 -/
def requiredRoadAccessRequirementsMet
    (approvedDesign trafficProcedure municipalProcedure followsApproval : Bool) : Bool :=
  approvedDesign && trafficProcedure && municipalProcedure && followsApproval

theorem requiredRoadAccessNeedsBothProcedures
    (trafficProcedure municipalProcedure : Bool) :
    requiredRoadAccessRequirementsMet true trafficProcedure municipalProcedure true =
      (trafficProcedure && municipalProcedure) := by
  cases trafficProcedure <;> cases municipalProcedure <;> rfl

example : requiredRoadAccessRequirementsMet true true true true = true := by decide
example : requiredRoadAccessRequirementsMet true false true true = false := by decide
example : requiredRoadAccessRequirementsMet true true false true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市城市道路管理条例»
