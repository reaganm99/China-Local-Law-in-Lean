import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第二十六条（节选）　经主席团会议讨论
经指定机关办理的程序前提
-/
def check_2cc02d9c2927_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团会议" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_2cc02d9c2927_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2cc02d9c2927_26 who act same scope status = true ↔ who = "主席团会议" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2cc02d9c2927_26, and_assoc]
example : check_2cc02d9c2927_26 "主席团会议" "讨论" true true (some true) = true := by decide
example : check_2cc02d9c2927_26 "主席团会议" "讨论" true true (some false) = false := by decide
example : check_2cc02d9c2927_26 "主席团会议" "讨论" true true none = false := by decide
example : check_2cc02d9c2927_26 "另一机关" "讨论" true true (some true) = false := by decide
example : check_2cc02d9c2927_26 "主席团会议" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十三条（节选）　经主席团同意
经指定机关办理的程序前提
-/
def check_0d2d23e4876d_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_13 who act same scope status = true ↔ who = "主席团" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_13, and_assoc]
example : check_0d2d23e4876d_13 "主席团" "同意" true true (some true) = true := by decide
example : check_0d2d23e4876d_13 "主席团" "同意" true true (some false) = false := by decide
example : check_0d2d23e4876d_13 "主席团" "同意" true true none = false := by decide
example : check_0d2d23e4876d_13 "另一机关" "同意" true true (some true) = false := by decide
example : check_0d2d23e4876d_13 "主席团" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第二十九条（节选）　经主任会议同意
经指定机关办理的程序前提
-/
def check_0d2d23e4876d_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_29 who act same scope status = true ↔ who = "主任会议" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_29, and_assoc]
example : check_0d2d23e4876d_29 "主任会议" "同意" true true (some true) = true := by decide
example : check_0d2d23e4876d_29 "主任会议" "同意" true true (some false) = false := by decide
example : check_0d2d23e4876d_29 "主任会议" "同意" true true none = false := by decide
example : check_0d2d23e4876d_29 "另一机关" "同意" true true (some true) = false := by decide
example : check_0d2d23e4876d_29 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十二条（节选）　经主任会议决定
经指定机关办理的程序前提
-/
def check_0d2d23e4876d_32 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_32 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_32 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_32, and_assoc]
example : check_0d2d23e4876d_32 "主任会议" "决定" true true (some true) = true := by decide
example : check_0d2d23e4876d_32 "主任会议" "决定" true true (some false) = false := by decide
example : check_0d2d23e4876d_32 "主任会议" "决定" true true none = false := by decide
example : check_0d2d23e4876d_32 "另一机关" "决定" true true (some true) = false := by decide
example : check_0d2d23e4876d_32 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十六条（节选）　经主任会议同意
经指定机关办理的程序前提
-/
def check_0d2d23e4876d_36 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_36 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_36 who act same scope status = true ↔ who = "主任会议" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_36, and_assoc]
example : check_0d2d23e4876d_36 "主任会议" "同意" true true (some true) = true := by decide
example : check_0d2d23e4876d_36 "主任会议" "同意" true true (some false) = false := by decide
example : check_0d2d23e4876d_36 "主任会议" "同意" true true none = false := by decide
example : check_0d2d23e4876d_36 "另一机关" "同意" true true (some true) = false := by decide
example : check_0d2d23e4876d_36 "主任会议" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
