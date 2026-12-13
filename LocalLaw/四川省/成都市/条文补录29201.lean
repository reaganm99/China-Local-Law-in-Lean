import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第二十八条（节选）　向有关主管部门报告
向特定机关报告或申请
-/
def check_999769ae7558_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "有关主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_999769ae7558_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_999769ae7558_28 who act same scope status = true ↔ who = "有关主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_999769ae7558_28, and_assoc]
example : check_999769ae7558_28 "有关主管部门" "报告" true true (some true) = true := by decide
example : check_999769ae7558_28 "有关主管部门" "报告" true true (some false) = false := by decide
example : check_999769ae7558_28 "有关主管部门" "报告" true true none = false := by decide
example : check_999769ae7558_28 "另一机关" "报告" true true (some true) = false := by decide
example : check_999769ae7558_28 "有关主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
