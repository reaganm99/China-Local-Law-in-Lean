import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第六十九条（节选）　市人民代表大会常务委员会审查
机关与会议行为对应
-/
def check_a8ecf7dec67f_69 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民代表大会常务委员会" && phase == "审查" && sameMatter && scope && onRecord == some true
theorem rule_a8ecf7dec67f_69 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a8ecf7dec67f_69 who act same scope status = true ↔ who = "市人民代表大会常务委员会" ∧ act = "审查" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a8ecf7dec67f_69, and_assoc]
example : check_a8ecf7dec67f_69 "市人民代表大会常务委员会" "审查" true true (some true) = true := by decide
example : check_a8ecf7dec67f_69 "市人民代表大会常务委员会" "审查" true true (some false) = false := by decide
example : check_a8ecf7dec67f_69 "市人民代表大会常务委员会" "审查" true true none = false := by decide
example : check_a8ecf7dec67f_69 "另一机关" "审查" true true (some true) = false := by decide
example : check_a8ecf7dec67f_69 "市人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
