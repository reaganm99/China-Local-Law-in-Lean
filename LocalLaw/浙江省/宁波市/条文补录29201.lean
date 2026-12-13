import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第十五条（节选）　经省级以上卫生健康主管部门批准
经指定机关办理的程序前提
-/
def check_34e2718ac47e_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省级以上卫生健康主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_34e2718ac47e_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_34e2718ac47e_15 who act same scope status = true ↔ who = "省级以上卫生健康主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_34e2718ac47e_15, and_assoc]
example : check_34e2718ac47e_15 "省级以上卫生健康主管部门" "批准" true true (some true) = true := by decide
example : check_34e2718ac47e_15 "省级以上卫生健康主管部门" "批准" true true (some false) = false := by decide
example : check_34e2718ac47e_15 "省级以上卫生健康主管部门" "批准" true true none = false := by decide
example : check_34e2718ac47e_15 "另一机关" "批准" true true (some true) = false := by decide
example : check_34e2718ac47e_15 "省级以上卫生健康主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
