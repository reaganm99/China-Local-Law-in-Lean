import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十五条（节选）　向市人民代表大会提出
向特定机关报告或申请
-/
def check_f014f29b09b3_25 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民代表大会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_f014f29b09b3_25 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f014f29b09b3_25 who act same scope status = true ↔ who = "市人民代表大会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f014f29b09b3_25, and_assoc]
example : check_f014f29b09b3_25 "市人民代表大会" "提出" true true (some true) = true := by decide
example : check_f014f29b09b3_25 "市人民代表大会" "提出" true true (some false) = false := by decide
example : check_f014f29b09b3_25 "市人民代表大会" "提出" true true none = false := by decide
example : check_f014f29b09b3_25 "另一机关" "提出" true true (some true) = false := by decide
example : check_f014f29b09b3_25 "市人民代表大会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
