import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第二十四条（节选）　向主席团提出
向特定机关报告或申请
-/
def check_578ea3df8164_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_578ea3df8164_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_578ea3df8164_24 who act same scope status = true ↔ who = "主席团" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_578ea3df8164_24, and_assoc]
example : check_578ea3df8164_24 "主席团" "提出" true true (some true) = true := by decide
example : check_578ea3df8164_24 "主席团" "提出" true true (some false) = false := by decide
example : check_578ea3df8164_24 "主席团" "提出" true true none = false := by decide
example : check_578ea3df8164_24 "另一机关" "提出" true true (some true) = false := by decide
example : check_578ea3df8164_24 "主席团" "另一环节" true true (some true) = false := by decide

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第十五条（节选）　报经市人民政府水行政主管部门批准
报经批准等前提核验
-/
def check_f146e5a771be_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府水行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_f146e5a771be_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f146e5a771be_15 who act same scope status = true ↔ who = "市人民政府水行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f146e5a771be_15, and_assoc]
example : check_f146e5a771be_15 "市人民政府水行政主管部门" "批准" true true (some true) = true := by decide
example : check_f146e5a771be_15 "市人民政府水行政主管部门" "批准" true true (some false) = false := by decide
example : check_f146e5a771be_15 "市人民政府水行政主管部门" "批准" true true none = false := by decide
example : check_f146e5a771be_15 "另一机关" "批准" true true (some true) = false := by decide
example : check_f146e5a771be_15 "市人民政府水行政主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
