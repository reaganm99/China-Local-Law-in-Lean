import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第二十条（节选）　经金融监督管理部门批准
经指定机关办理的程序前提
-/
def check_de36b2fe3259_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "金融监督管理部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_de36b2fe3259_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_de36b2fe3259_20 who act same scope status = true ↔ who = "金融监督管理部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_de36b2fe3259_20, and_assoc]
example : check_de36b2fe3259_20 "金融监督管理部门" "批准" true true (some true) = true := by decide
example : check_de36b2fe3259_20 "金融监督管理部门" "批准" true true (some false) = false := by decide
example : check_de36b2fe3259_20 "金融监督管理部门" "批准" true true none = false := by decide
example : check_de36b2fe3259_20 "另一机关" "批准" true true (some true) = false := by decide
example : check_de36b2fe3259_20 "金融监督管理部门" "另一环节" true true (some true) = false := by decide

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十一条（节选）　主席团决定
机关与会议行为对应
-/
def check_89354d4785b3_31 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_89354d4785b3_31 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_89354d4785b3_31 who act same scope status = true ↔ who = "主席团" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_89354d4785b3_31, and_assoc]
example : check_89354d4785b3_31 "主席团" "决定" true true (some true) = true := by decide
example : check_89354d4785b3_31 "主席团" "决定" true true (some false) = false := by decide
example : check_89354d4785b3_31 "主席团" "决定" true true none = false := by decide
example : check_89354d4785b3_31 "另一机关" "决定" true true (some true) = false := by decide
example : check_89354d4785b3_31 "主席团" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
