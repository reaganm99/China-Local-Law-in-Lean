import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十九条（节选）　向主席团报告
向特定机关报告或申请
-/
def check_2cc02d9c2927_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_2cc02d9c2927_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2cc02d9c2927_29 who act same scope status = true ↔ who = "主席团" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2cc02d9c2927_29, and_assoc]
example : check_2cc02d9c2927_29 "主席团" "报告" true true (some true) = true := by decide
example : check_2cc02d9c2927_29 "主席团" "报告" true true (some false) = false := by decide
example : check_2cc02d9c2927_29 "主席团" "报告" true true none = false := by decide
example : check_2cc02d9c2927_29 "另一机关" "报告" true true (some true) = false := by decide
example : check_2cc02d9c2927_29 "主席团" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第四十四条（节选）　向自治区人民代表大会及其常务委员会提出
向特定机关报告或申请
-/
def check_0d2d23e4876d_44 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民代表大会及其常务委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_44 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_44 who act same scope status = true ↔ who = "自治区人民代表大会及其常务委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_44, and_assoc]
example : check_0d2d23e4876d_44 "自治区人民代表大会及其常务委员会" "提出" true true (some true) = true := by decide
example : check_0d2d23e4876d_44 "自治区人民代表大会及其常务委员会" "提出" true true (some false) = false := by decide
example : check_0d2d23e4876d_44 "自治区人民代表大会及其常务委员会" "提出" true true none = false := by decide
example : check_0d2d23e4876d_44 "另一机关" "提出" true true (some true) = false := by decide
example : check_0d2d23e4876d_44 "自治区人民代表大会及其常务委员会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
