import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第四十二条（节选）　常务委员会会议审议
机关与会议行为对应
-/
def check_3416fc61315e_42 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "会议审议" && sameMatter && scope && onRecord == some true
theorem rule_3416fc61315e_42 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3416fc61315e_42 who act same scope status = true ↔ who = "常务委员会" ∧ act = "会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3416fc61315e_42, and_assoc]
example : check_3416fc61315e_42 "常务委员会" "会议审议" true true (some true) = true := by decide
example : check_3416fc61315e_42 "常务委员会" "会议审议" true true (some false) = false := by decide
example : check_3416fc61315e_42 "常务委员会" "会议审议" true true none = false := by decide
example : check_3416fc61315e_42 "另一机关" "会议审议" true true (some true) = false := by decide
example : check_3416fc61315e_42 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第五十八条（节选）　经主任会议决定
经指定机关办理的程序前提
-/
def check_3416fc61315e_58 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_3416fc61315e_58 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3416fc61315e_58 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3416fc61315e_58, and_assoc]
example : check_3416fc61315e_58 "主任会议" "决定" true true (some true) = true := by decide
example : check_3416fc61315e_58 "主任会议" "决定" true true (some false) = false := by decide
example : check_3416fc61315e_58 "主任会议" "决定" true true none = false := by decide
example : check_3416fc61315e_58 "另一机关" "决定" true true (some true) = false := by decide
example : check_3416fc61315e_58 "主任会议" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
