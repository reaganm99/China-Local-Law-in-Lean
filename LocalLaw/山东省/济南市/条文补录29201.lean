import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《济南市献血管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4033e230c
原文节选
第十一条（节选）　报省卫生行政部门批准
报请办理环节与受文机关
-/
def check_f680082836e5_11 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省卫生行政部门" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_f680082836e5_11 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f680082836e5_11 who act same scope status = true ↔ who = "省卫生行政部门" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f680082836e5_11, and_assoc]
example : check_f680082836e5_11 "省卫生行政部门" "报送批准" true true (some true) = true := by decide
example : check_f680082836e5_11 "省卫生行政部门" "报送批准" true true (some false) = false := by decide
example : check_f680082836e5_11 "省卫生行政部门" "报送批准" true true none = false := by decide
example : check_f680082836e5_11 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_f680082836e5_11 "省卫生行政部门" "另一环节" true true (some true) = false := by decide

/- 《济南市电力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a3883091f
原文节选
第四十四条（节选）　经电力行政主管部门批准
经指定机关办理的程序前提
-/
def check_65a54c721f6f_44 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "电力行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_65a54c721f6f_44 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_65a54c721f6f_44 who act same scope status = true ↔ who = "电力行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_65a54c721f6f_44, and_assoc]
example : check_65a54c721f6f_44 "电力行政主管部门" "批准" true true (some true) = true := by decide
example : check_65a54c721f6f_44 "电力行政主管部门" "批准" true true (some false) = false := by decide
example : check_65a54c721f6f_44 "电力行政主管部门" "批准" true true none = false := by decide
example : check_65a54c721f6f_44 "另一机关" "批准" true true (some true) = false := by decide
example : check_65a54c721f6f_44 "电力行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
