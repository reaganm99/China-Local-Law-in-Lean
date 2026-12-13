import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第二十四条（节选）　由州、市（地）地震工作主管部门提出
明示办理机关与程序步骤
-/
def check_314815dd714e_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "州、市（地）地震工作主管部门" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_314815dd714e_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_314815dd714e_24 who act same scope status = true ↔ who = "州、市（地）地震工作主管部门" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_314815dd714e_24, and_assoc]
example : check_314815dd714e_24 "州、市（地）地震工作主管部门" "提出" true true (some true) = true := by decide
example : check_314815dd714e_24 "州、市（地）地震工作主管部门" "提出" true true (some false) = false := by decide
example : check_314815dd714e_24 "州、市（地）地震工作主管部门" "提出" true true none = false := by decide
example : check_314815dd714e_24 "另一机关" "提出" true true (some true) = false := by decide
example : check_314815dd714e_24 "州、市（地）地震工作主管部门" "另一环节" true true (some true) = false := by decide

/- 《新疆维吾尔自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128261bff689a
原文节选
第三十条（节选）　报所在地人民政府地震工作主管部门备案
报请办理环节与受文机关
-/
def check_314815dd714e_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地人民政府地震工作主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_314815dd714e_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_314815dd714e_30 who act same scope status = true ↔ who = "所在地人民政府地震工作主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_314815dd714e_30, and_assoc]
example : check_314815dd714e_30 "所在地人民政府地震工作主管部门" "报送备案" true true (some true) = true := by decide
example : check_314815dd714e_30 "所在地人民政府地震工作主管部门" "报送备案" true true (some false) = false := by decide
example : check_314815dd714e_30 "所在地人民政府地震工作主管部门" "报送备案" true true none = false := by decide
example : check_314815dd714e_30 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_314815dd714e_30 "所在地人民政府地震工作主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
