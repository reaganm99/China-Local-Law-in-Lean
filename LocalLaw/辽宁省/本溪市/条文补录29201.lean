import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三十五条（节选）　向市、自治县城市规划行政主管部门申请
向特定机关报告或申请
-/
def check_2665932de1b0_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市、自治县城市规划行政主管部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_2665932de1b0_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2665932de1b0_35 who act same scope status = true ↔ who = "市、自治县城市规划行政主管部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2665932de1b0_35, and_assoc]
example : check_2665932de1b0_35 "市、自治县城市规划行政主管部门" "申请" true true (some true) = true := by decide
example : check_2665932de1b0_35 "市、自治县城市规划行政主管部门" "申请" true true (some false) = false := by decide
example : check_2665932de1b0_35 "市、自治县城市规划行政主管部门" "申请" true true none = false := by decide
example : check_2665932de1b0_35 "另一机关" "申请" true true (some true) = false := by decide
example : check_2665932de1b0_35 "市、自治县城市规划行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第四十四条（节选）　未经城市规划行政主管部门同意
未经批准等前提的核验
-/
def check_2665932de1b0_44 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "城市规划行政主管部门" && phase == "同意" && sameMatter && scope && onRecord == some false
theorem rule_2665932de1b0_44 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2665932de1b0_44 who act same scope status = true ↔ who = "城市规划行政主管部门" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some false := by
  simp [check_2665932de1b0_44, and_assoc]
example : check_2665932de1b0_44 "城市规划行政主管部门" "同意" true true (some false) = true := by decide
example : check_2665932de1b0_44 "城市规划行政主管部门" "同意" true true (some true) = false := by decide
example : check_2665932de1b0_44 "城市规划行政主管部门" "同意" true true none = false := by decide
example : check_2665932de1b0_44 "另一机关" "同意" true true (some false) = false := by decide
example : check_2665932de1b0_44 "城市规划行政主管部门" "另一环节" true true (some false) = false := by decide

end LocalLaw.Supplement
