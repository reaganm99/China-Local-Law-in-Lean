import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第七条（节选）　乡、镇人民代表大会行使
机关与会议行为对应
-/
def check_2cc02d9c2927_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "乡、镇人民代表大会" && phase == "行使" && sameMatter && scope && onRecord == some true
theorem rule_2cc02d9c2927_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2cc02d9c2927_7 who act same scope status = true ↔ who = "乡、镇人民代表大会" ∧ act = "行使" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2cc02d9c2927_7, and_assoc]
example : check_2cc02d9c2927_7 "乡、镇人民代表大会" "行使" true true (some true) = true := by decide
example : check_2cc02d9c2927_7 "乡、镇人民代表大会" "行使" true true (some false) = false := by decide
example : check_2cc02d9c2927_7 "乡、镇人民代表大会" "行使" true true none = false := by decide
example : check_2cc02d9c2927_7 "另一机关" "行使" true true (some true) = false := by decide
example : check_2cc02d9c2927_7 "乡、镇人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十六条（节选）　乡、镇人民代表大会进行选举
机关与会议行为对应
-/
def check_2cc02d9c2927_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "乡、镇人民代表大会" && phase == "进行选举" && sameMatter && scope && onRecord == some true
theorem rule_2cc02d9c2927_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2cc02d9c2927_16 who act same scope status = true ↔ who = "乡、镇人民代表大会" ∧ act = "进行选举" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2cc02d9c2927_16, and_assoc]
example : check_2cc02d9c2927_16 "乡、镇人民代表大会" "进行选举" true true (some true) = true := by decide
example : check_2cc02d9c2927_16 "乡、镇人民代表大会" "进行选举" true true (some false) = false := by decide
example : check_2cc02d9c2927_16 "乡、镇人民代表大会" "进行选举" true true none = false := by decide
example : check_2cc02d9c2927_16 "另一机关" "进行选举" true true (some true) = false := by decide
example : check_2cc02d9c2927_16 "乡、镇人民代表大会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
