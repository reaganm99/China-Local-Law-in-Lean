import Std

/- 《辽宁省文化市场管理条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-05-29
https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省文化市场管理条例»

/- 原文
第十六条　县以上文化和旅游行政部门依照审批权限的规定具体管理文化市场经营活动，负责本行政区域内文化市场信用管理工作。上级文化和旅游行政部门对下级文化和旅游行政部门的管理工作有权监督、检查。
-/

/- 文化市场经营活动管理。经营活动管理以县以上文旅部门及其审批权限为条件 -/
def article16MayManage (countyOrHigher withinApprovalJurisdiction : Bool) : Bool :=
  countyOrHigher && withinApprovalJurisdiction

theorem article16RequiresApprovalJurisdiction (countyOrHigher : Bool) :
    article16MayManage countyOrHigher false = false := by
  cases countyOrHigher <;> decide

example : article16MayManage true true = true := by decide
example : article16MayManage false true = false := by decide

/- 原文
第二十五条　本条例规定的行政处罚，除法律、法规另有规定的以外，由县以上文化和旅游行政部门或者其委托的文化市场综合执法机构实施。
-/

/- 行政处罚实施主体。法律、法规无另行规定时，由县以上文旅部门或其委托机构实施 -/
def article25DefaultAuthority (otherProvision countyOrHigherDepartment
    entrustedEnforcementAgency : Bool) : Bool :=
  !otherProvision && (countyOrHigherDepartment || entrustedEnforcementAgency)

theorem article25OtherProvisionDisplacesDefault (department agency : Bool) :
    article25DefaultAuthority true department agency = false := by
  rfl

example : article25DefaultAuthority false false true = true := by decide
example : article25DefaultAuthority false false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省文化市场管理条例»
