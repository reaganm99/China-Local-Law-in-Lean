import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第十二条（节选）　向所在地市、县（区）人民政府报告
向特定机关报告或申请
-/
def check_1ee0c16b754a_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地市、县（区）人民政府" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_1ee0c16b754a_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1ee0c16b754a_12 who act same scope status = true ↔ who = "所在地市、县（区）人民政府" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1ee0c16b754a_12, and_assoc]
example : check_1ee0c16b754a_12 "所在地市、县（区）人民政府" "报告" true true (some true) = true := by decide
example : check_1ee0c16b754a_12 "所在地市、县（区）人民政府" "报告" true true (some false) = false := by decide
example : check_1ee0c16b754a_12 "所在地市、县（区）人民政府" "报告" true true none = false := by decide
example : check_1ee0c16b754a_12 "另一机关" "报告" true true (some true) = false := by decide
example : check_1ee0c16b754a_12 "所在地市、县（区）人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
