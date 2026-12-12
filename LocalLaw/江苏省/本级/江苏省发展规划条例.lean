import Std

/- 《江苏省发展规划条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-07-31，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
-/

namespace LocalLaw.«江苏省».«本级».«江苏省发展规划条例»

/- 原文
第十一条　发展规划由县级以上地方人民政府组织编制，发展改革部门会同有关部门负责拟订发展规划草案。
重点专项规划由县级以上地方人民政府组织编制，有关部门负责拟订专项规划草案。一般专项规划由有关部门依据职责组织编制；涉及多个部门职责的，由本级人民政府确定的部门组织编制。
区域规划由所涉及行政区域的共同上级人民政府组织编制，上级人民政府有关部门会同区域内有关人民政府负责拟订区域规划草案。
-/

/- 一般专项规划组织编制。一般专项规划由有关部门依据职责组织编制，涉及多个部门职责时由本级政府确定部门。 -/
def generalSpecialPlanOrganizerComplies
    (multipleDepartments withinDuties designatedByGovernment : Bool) : Bool :=
  if multipleDepartments then designatedByGovernment else withinDuties

theorem crossDepartmentPlanRequiresDesignation (withinDuties designatedByGovernment : Bool)
    (h : generalSpecialPlanOrganizerComplies true withinDuties designatedByGovernment = true) :
    designatedByGovernment = true := h

example : generalSpecialPlanOrganizerComplies true false true = true := by decide
example : generalSpecialPlanOrganizerComplies true true false = false := by decide

/- 原文
第二十一条　发展规划经批准后，规划编制机关应当根据规划实施要求，明确责任分工，确定序时进度，落实具体措施。
-/

/- 发展规划批准后的实施准备。规划编制机关依实施要求明确责任分工、确定序时进度并落实具体措施。 -/
def implementationPreparationComplies
    (approved responsibilities schedule measures : Bool) : Prop :=
  approved = true →
    responsibilities = true ∧ schedule = true ∧ measures = true

theorem approvedPlanRequiresAllPreparations
    {approved responsibilities schedule measures : Bool}
    (h : implementationPreparationComplies approved responsibilities schedule measures)
    (approval : approved = true) :
    responsibilities = true ∧ schedule = true ∧ measures = true :=
  h approval

example : implementationPreparationComplies true true true true := by
  unfold implementationPreparationComplies
  decide
example : ¬ implementationPreparationComplies true true true false := by
  unfold implementationPreparationComplies
  decide

end LocalLaw.«江苏省».«本级».«江苏省发展规划条例»
