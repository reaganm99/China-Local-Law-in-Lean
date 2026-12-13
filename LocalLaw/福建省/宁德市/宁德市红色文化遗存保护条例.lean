import Std

/- 《宁德市红色文化遗存保护条例》
宁德市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-08-04
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市红色文化遗存保护条例»

/- 原文
第九条　红色文化遗存保护名录公布之日起六个月内，应当完成保护标志的设置。县（市、区）退役军人事务主管部门负责设置烈士纪念设施的保护标志；县（市、区）民政主管部门负责设置除烈士纪念设施以外未列入革命文物的不可移动红色文化遗存的保护标志。保护标志内容应当包括名称、保护级别、史实说明、认定机关、认定日期、保护责任人等。
-/

/- 保护名录公布后的保护标志设置期限及县级部门分工。六个月内完成设置。烈士纪念设施由退役军人事务主管部门负责，其他未列入革命文物的不可移动红色文化遗存由民政主管部门负责。 -/
inductive SignDepartment where
  | veteransAffairs
  | civilAffairs
  deriving DecidableEq

def signDepartment (martyrFacility immovable revolutionaryRelic : Bool) :
    Option SignDepartment :=
  if martyrFacility then some .veteransAffairs
  else if immovable && !revolutionaryRelic then some .civilAffairs
  else none

def withinSignDeadline (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ 6

theorem civilAffairsSignOverdue (elapsedMonths : Nat) (h : 6 < elapsedMonths) :
    signDepartment false true false = some .civilAffairs ∧
      ¬withinSignDeadline elapsedMonths :=
  ⟨rfl, Nat.not_le_of_gt h⟩

example : signDepartment true true false = some .veteransAffairs := rfl
example : signDepartment false true true = none := rfl
example : withinSignDeadline 6 := by
  unfold withinSignDeadline
  decide

/- 原文
第十条　市、县（市、区）人民政府文化和旅游主管部门应当会同党史方志、民政、退役军人事务等部门在本条例实施后一年内编制红色文化遗存保护利用专项规划，经本级人民政府批准后实施，报同级人民代表大会常务委员会备案。
-/

/- 专项规划编制期限、实施前批准和备案。本条例实施后一年内编制，经本级政府批准后实施，并向同级人大常委会备案。 -/
def planProceduralRequirements
    (monthsToPrepare : Nat) (approvedBeforeImplementation filed : Prop) : Prop :=
  monthsToPrepare ≤ 12 ∧ approvedBeforeImplementation ∧ filed

theorem missingApprovalFailsPlanRequirements
    (monthsToPrepare : Nat) (approvedBeforeImplementation filed : Prop)
    (missingApproval : ¬approvedBeforeImplementation) :
    ¬planProceduralRequirements monthsToPrepare approvedBeforeImplementation filed :=
  fun requirements => missingApproval requirements.2.1

example : planProceduralRequirements 12 True True := by
  unfold planProceduralRequirements
  decide

example : ¬planProceduralRequirements 13 True True := by
  unfold planProceduralRequirements
  decide

end LocalLaw.«福建省».«宁德市».«宁德市红色文化遗存保护条例»
