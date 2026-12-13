import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文节选
第二十四条（节选）　由主席团决定
明示办理机关与程序步骤
-/
def check_7b2fa61a8f39_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_7b2fa61a8f39_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_7b2fa61a8f39_24 who act same scope status = true ↔ who = "主席团" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_7b2fa61a8f39_24, and_assoc]
example : check_7b2fa61a8f39_24 "主席团" "决定" true true (some true) = true := by decide
example : check_7b2fa61a8f39_24 "主席团" "决定" true true (some false) = false := by decide
example : check_7b2fa61a8f39_24 "主席团" "决定" true true none = false := by decide
example : check_7b2fa61a8f39_24 "另一机关" "决定" true true (some true) = false := by decide
example : check_7b2fa61a8f39_24 "主席团" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
