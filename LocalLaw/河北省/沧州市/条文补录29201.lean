import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第二十九条（节选）　报排水行政主管部门备案
报请办理环节与受文机关
-/
def check_f9432a4443f3_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "排水行政主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_f9432a4443f3_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f9432a4443f3_29 who act same scope status = true ↔ who = "排水行政主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f9432a4443f3_29, and_assoc]
example : check_f9432a4443f3_29 "排水行政主管部门" "报送备案" true true (some true) = true := by decide
example : check_f9432a4443f3_29 "排水行政主管部门" "报送备案" true true (some false) = false := by decide
example : check_f9432a4443f3_29 "排水行政主管部门" "报送备案" true true none = false := by decide
example : check_f9432a4443f3_29 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_f9432a4443f3_29 "排水行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
