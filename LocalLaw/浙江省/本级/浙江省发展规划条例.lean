import Std

/- 《浙江省发展规划条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-03-26，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
-/

namespace LocalLaw.«浙江省».«本级».«浙江省发展规划条例»

/- 原文
第十三条　专项规划由县级以上人民政府有关部门依据职责编制。
区域规划由所在区域的人民政府有关部门负责编制，跨行政区域的由共同的上级人民政府有关部门负责编制。
-/

/- 区域规划编制部门。跨行政区域的区域规划由共同的上级人民政府有关部门编制。 -/
inductive RegionalPlanningDepartment where
  | regionalGovernment
  | commonSuperiorGovernment

def regionalPlanningDepartment (crossAdministrativeBoundary : Bool) :
    RegionalPlanningDepartment :=
  if crossAdministrativeBoundary then .commonSuperiorGovernment else .regionalGovernment

theorem crossBoundaryUsesCommonSuperior :
    regionalPlanningDepartment true = .commonSuperiorGovernment := rfl

example : regionalPlanningDepartment false = .regionalGovernment := rfl
example : regionalPlanningDepartment true ≠ .regionalGovernment := by
  intro h
  cases h

/- 原文
第四十三条　规划的年度实施情况、中期评估报告、总结评估报告，除涉及国家秘密或者法律、法规另有规定的以外，应当向社会发布，接受社会监督。
-/

/- 规划实施情况和评估报告向社会发布。所列实施情况和评估报告应公开，但涉及国家秘密或者法律、法规另有规定的除外。 -/
def publicDisclosureRequired (stateSecret otherwiseProvidedByLaw : Bool) : Bool :=
  !stateSecret && !otherwiseProvidedByLaw

theorem disclosureRequiresNoException (stateSecret otherwiseProvidedByLaw : Bool) :
    publicDisclosureRequired stateSecret otherwiseProvidedByLaw = true ↔
      stateSecret = false ∧ otherwiseProvidedByLaw = false := by
  cases stateSecret <;> cases otherwiseProvidedByLaw <;> decide

example : publicDisclosureRequired false false = true := rfl
example : publicDisclosureRequired true false = false := rfl
example : publicDisclosureRequired false true = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省发展规划条例»
