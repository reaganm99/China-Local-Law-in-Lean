import Std

/- 《东营市城乡规划条例》
东营市人民代表大会常务委员会 · 索引公布日 2017-12-05，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
-/

namespace LocalLaw.«山东省».«东营市».«东营市城乡规划条例»

/- 原文
第五条　市、县人民政府统一行使本行政区域内的城乡规划管理权，市、县城乡规划主管部门负责本行政区域内的城乡规划管理具体工作。
根据工作需要在市辖区、开发区（园区）依法设立的市城乡规划主管部门的派出机构，按照规定职责承担城乡规划管理具体工作。
发展改革、国土资源、住房城乡建设、交通运输、水利、海洋与渔业、卫生计生、环境保护、城市管理、工商行政管理（市场监管）、人民防空等部门和乡（镇）人民政府、街道办事处按照各自职责，依法做好城乡规划管理的相关工作。
-/

/- 城乡规划主管部门派出机构的具体管理工作。派出机构依法设立后，在规定职责范围内承担具体管理工作 -/
def article5BranchHandles (lawfullyEstablished withinAssignedDuties : Bool) : Bool :=
  lawfullyEstablished && withinAssignedDuties

theorem article5_assigned_duties_required (lawfullyEstablished : Bool) :
    article5BranchHandles lawfullyEstablished false = false := by
  simp [article5BranchHandles]

example : article5BranchHandles true true = true := by decide
example : article5BranchHandles false true = false := by decide

/- 原文
第二十条　建设项目的规划管理实行建设项目选址、建设用地规划许可（含临时）、建设工程规划许可（含临时）、乡村建设规划许可、建设工程竣工规划核实等制度。
-/

/- 建设项目规划管理的许可制度。判断原文明列的规划许可类型，建设用地与建设工程规划许可各包含临时许可 -/
inductive PlanningProcedure where
  | siteSelection
  | landUsePermit (temporary : Bool)
  | constructionProjectPermit (temporary : Bool)
  | ruralConstructionPermit
  | completionVerification

def article20ExplicitPlanningPermit : PlanningProcedure → Bool
  | .landUsePermit _ | .constructionProjectPermit _ | .ruralConstructionPermit => true
  | .siteSelection | .completionVerification => false

theorem article20_temporary_land_permit_included :
    article20ExplicitPlanningPermit (.landUsePermit true) = true := by decide

example : article20ExplicitPlanningPermit (.constructionProjectPermit true) = true := by decide
example : article20ExplicitPlanningPermit .completionVerification = false := by decide

end LocalLaw.«山东省».«东营市».«东营市城乡规划条例»
