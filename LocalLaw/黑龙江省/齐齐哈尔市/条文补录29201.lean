import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十三条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_a8236ae3b22d_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_a8236ae3b22d_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a8236ae3b22d_13 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a8236ae3b22d_13, and_assoc]
example : check_a8236ae3b22d_13 "省人民政府" "批准" true true (some true) = true := by decide
example : check_a8236ae3b22d_13 "省人民政府" "批准" true true (some false) = false := by decide
example : check_a8236ae3b22d_13 "省人民政府" "批准" true true none = false := by decide
example : check_a8236ae3b22d_13 "另一机关" "批准" true true (some true) = false := by decide
example : check_a8236ae3b22d_13 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第七条（节选）　经上级主管部门同意
经指定机关办理的程序前提
-/
def check_4db21f02bdcc_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上级主管部门" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_4db21f02bdcc_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_4db21f02bdcc_7 who act same scope status = true ↔ who = "上级主管部门" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_4db21f02bdcc_7, and_assoc]
example : check_4db21f02bdcc_7 "上级主管部门" "同意" true true (some true) = true := by decide
example : check_4db21f02bdcc_7 "上级主管部门" "同意" true true (some false) = false := by decide
example : check_4db21f02bdcc_7 "上级主管部门" "同意" true true none = false := by decide
example : check_4db21f02bdcc_7 "另一机关" "同意" true true (some true) = false := by decide
example : check_4db21f02bdcc_7 "上级主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
