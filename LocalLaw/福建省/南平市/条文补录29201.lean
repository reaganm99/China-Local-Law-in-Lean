import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第四十三条（节选）　由主任会议决定
明示办理机关与程序步骤
-/
def check_650a97aa7304_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_650a97aa7304_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_650a97aa7304_43 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_650a97aa7304_43, and_assoc]
example : check_650a97aa7304_43 "主任会议" "决定" true true (some true) = true := by decide
example : check_650a97aa7304_43 "主任会议" "决定" true true (some false) = false := by decide
example : check_650a97aa7304_43 "主任会议" "决定" true true none = false := by decide
example : check_650a97aa7304_43 "另一机关" "决定" true true (some true) = false := by decide
example : check_650a97aa7304_43 "主任会议" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
