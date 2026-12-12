import Std

/- 《杭州市钱塘江综合保护与发展条例》
杭州市人民代表大会常务委员会 · 索引公布日 2020-08-17，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市钱塘江综合保护与发展条例»

/- 原文
第七条　市规划和自然资源主管部门会同市有关部门编制钱塘江及两岸区域国土空间专项规划。
钱塘江及两岸区域国土空间专项规划及其他专项规划应当按照规定程序经批准后组织实施；未经规定程序，任何单位和个人不得擅自修改或者调整。
-/

/- 专项规划程序。组织实施须按规定程序取得批准，未经规定程序不得擅自修改或调整 -/
def article7ImplementationEligible (requiredProcedure approved : Bool) : Bool :=
  requiredProcedure && approved

def article7UnauthorizedChange (makesChange requiredProcedure : Bool) : Bool :=
  makesChange && !requiredProcedure

theorem approval_without_procedure_insufficient :
    article7ImplementationEligible false true = false := by decide

example : article7ImplementationEligible true true = true := by decide
example : article7UnauthorizedChange true false = true := by decide
example : article7UnauthorizedChange true true = false := by decide

/- 原文
第三十六条　钱塘江及两岸区域的具体范围，在本市国土空间总体规划经国务院批准前，由市人民政府根据国务院已批准的本市城市总体规划、土地利用总体规划确定。
-/

/- 过渡阶段的范围确定。国务院批准本市国土空间总体规划前，市人民政府根据国务院已批准的两项既有总体规划确定范围 -/
def article36BasisSatisfied (newPlanApproved urbanPlanApproved landUsePlanApproved : Bool) :
    Bool :=
  !newPlanApproved && urbanPlanApproved && landUsePlanApproved

theorem transitional_basis_requires_both_approvals (newPlanApproved urbanPlanApproved
    landUsePlanApproved : Bool)
    (eligible : article36BasisSatisfied newPlanApproved urbanPlanApproved landUsePlanApproved =
      true) :
    newPlanApproved = false ∧ urbanPlanApproved = true ∧ landUsePlanApproved = true := by
  cases newPlanApproved <;> cases urbanPlanApproved <;> cases landUsePlanApproved <;>
    simp_all [article36BasisSatisfied]

example : article36BasisSatisfied false true true = true := by decide
example : article36BasisSatisfied false true false = false := by decide
example : article36BasisSatisfied true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市钱塘江综合保护与发展条例»
