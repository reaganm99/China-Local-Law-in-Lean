import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十一条（节选）　经市、县文物行政管理部门审查批准
经指定机关办理的程序前提
-/
def check_12c9344db151_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市、县文物行政管理部门" && phase == "审查批准" && sameMatter && scope && onRecord == some true
theorem rule_12c9344db151_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_12c9344db151_21 who act same scope status = true ↔ who = "市、县文物行政管理部门" ∧ act = "审查批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_12c9344db151_21, and_assoc]
example : check_12c9344db151_21 "市、县文物行政管理部门" "审查批准" true true (some true) = true := by decide
example : check_12c9344db151_21 "市、县文物行政管理部门" "审查批准" true true (some false) = false := by decide
example : check_12c9344db151_21 "市、县文物行政管理部门" "审查批准" true true none = false := by decide
example : check_12c9344db151_21 "另一机关" "审查批准" true true (some true) = false := by decide
example : check_12c9344db151_21 "市、县文物行政管理部门" "另一环节" true true (some true) = false := by decide

/- 《洛阳市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284696e805b5
原文节选
第十九条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_75a7336ad78d_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_75a7336ad78d_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_75a7336ad78d_19 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_75a7336ad78d_19, and_assoc]
example : check_75a7336ad78d_19 "省人民政府" "批准" true true (some true) = true := by decide
example : check_75a7336ad78d_19 "省人民政府" "批准" true true (some false) = false := by decide
example : check_75a7336ad78d_19 "省人民政府" "批准" true true none = false := by decide
example : check_75a7336ad78d_19 "另一机关" "批准" true true (some true) = false := by decide
example : check_75a7336ad78d_19 "省人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
