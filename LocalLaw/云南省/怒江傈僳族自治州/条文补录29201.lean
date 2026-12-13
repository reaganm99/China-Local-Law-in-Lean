import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《怒江傈僳族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11
原文节选
第二十八条（节选）　报州、县（市）人民政府批准
报请办理环节与受文机关
-/
def check_008e04bcb31b_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "州、县（市）人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_008e04bcb31b_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_008e04bcb31b_28 who act same scope status = true ↔ who = "州、县（市）人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_008e04bcb31b_28, and_assoc]
example : check_008e04bcb31b_28 "州、县（市）人民政府" "报送批准" true true (some true) = true := by decide
example : check_008e04bcb31b_28 "州、县（市）人民政府" "报送批准" true true (some false) = false := by decide
example : check_008e04bcb31b_28 "州、县（市）人民政府" "报送批准" true true none = false := by decide
example : check_008e04bcb31b_28 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_008e04bcb31b_28 "州、县（市）人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
