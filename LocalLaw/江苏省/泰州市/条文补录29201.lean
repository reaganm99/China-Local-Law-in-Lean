import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第四十二条（节选）　常务委员会审议
机关与会议行为对应
-/
def check_d069e9d7b926_42 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "审议" && sameMatter && scope && onRecord == some true
theorem rule_d069e9d7b926_42 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d069e9d7b926_42 who act same scope status = true ↔ who = "常务委员会" ∧ act = "审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d069e9d7b926_42, and_assoc]
example : check_d069e9d7b926_42 "常务委员会" "审议" true true (some true) = true := by decide
example : check_d069e9d7b926_42 "常务委员会" "审议" true true (some false) = false := by decide
example : check_d069e9d7b926_42 "常务委员会" "审议" true true none = false := by decide
example : check_d069e9d7b926_42 "另一机关" "审议" true true (some true) = false := by decide
example : check_d069e9d7b926_42 "常务委员会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
