import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第十条（节选）　由主席团召集
明示办理机关与程序步骤
-/
def check_2cc02d9c2927_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "召集" && sameMatter && scope && onRecord == some true
theorem rule_2cc02d9c2927_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2cc02d9c2927_10 who act same scope status = true ↔ who = "主席团" ∧ act = "召集" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2cc02d9c2927_10, and_assoc]
example : check_2cc02d9c2927_10 "主席团" "召集" true true (some true) = true := by decide
example : check_2cc02d9c2927_10 "主席团" "召集" true true (some false) = false := by decide
example : check_2cc02d9c2927_10 "主席团" "召集" true true none = false := by decide
example : check_2cc02d9c2927_10 "另一机关" "召集" true true (some true) = false := by decide
example : check_2cc02d9c2927_10 "主席团" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十条（节选）　由各代表团进行审议
明示办理机关与程序步骤
-/
def check_0d2d23e4876d_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "各代表团" && phase == "进行审议" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_10 who act same scope status = true ↔ who = "各代表团" ∧ act = "进行审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_10, and_assoc]
example : check_0d2d23e4876d_10 "各代表团" "进行审议" true true (some true) = true := by decide
example : check_0d2d23e4876d_10 "各代表团" "进行审议" true true (some false) = false := by decide
example : check_0d2d23e4876d_10 "各代表团" "进行审议" true true none = false := by decide
example : check_0d2d23e4876d_10 "另一机关" "进行审议" true true (some true) = false := by decide
example : check_0d2d23e4876d_10 "各代表团" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第十七条（节选）　由大会主席团发布
明示办理机关与程序步骤
-/
def check_0d2d23e4876d_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "大会主席团" && phase == "发布" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_17 who act same scope status = true ↔ who = "大会主席团" ∧ act = "发布" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_17, and_assoc]
example : check_0d2d23e4876d_17 "大会主席团" "发布" true true (some true) = true := by decide
example : check_0d2d23e4876d_17 "大会主席团" "发布" true true (some false) = false := by decide
example : check_0d2d23e4876d_17 "大会主席团" "发布" true true none = false := by decide
example : check_0d2d23e4876d_17 "另一机关" "发布" true true (some true) = false := by decide
example : check_0d2d23e4876d_17 "大会主席团" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十三条（节选）　由常务委员会发布
明示办理机关与程序步骤
-/
def check_0d2d23e4876d_33 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "发布" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_33 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_33 who act same scope status = true ↔ who = "常务委员会" ∧ act = "发布" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_33, and_assoc]
example : check_0d2d23e4876d_33 "常务委员会" "发布" true true (some true) = true := by decide
example : check_0d2d23e4876d_33 "常务委员会" "发布" true true (some false) = false := by decide
example : check_0d2d23e4876d_33 "常务委员会" "发布" true true none = false := by decide
example : check_0d2d23e4876d_33 "另一机关" "发布" true true (some true) = false := by decide
example : check_0d2d23e4876d_33 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第三十七条（节选）　由设区的市人民代表大会常务委员会发布
明示办理机关与程序步骤
-/
def check_0d2d23e4876d_37 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "设区的市人民代表大会常务委员会" && phase == "发布" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_37 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_37 who act same scope status = true ↔ who = "设区的市人民代表大会常务委员会" ∧ act = "发布" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_37, and_assoc]
example : check_0d2d23e4876d_37 "设区的市人民代表大会常务委员会" "发布" true true (some true) = true := by decide
example : check_0d2d23e4876d_37 "设区的市人民代表大会常务委员会" "发布" true true (some false) = false := by decide
example : check_0d2d23e4876d_37 "设区的市人民代表大会常务委员会" "发布" true true none = false := by decide
example : check_0d2d23e4876d_37 "另一机关" "发布" true true (some true) = false := by decide
example : check_0d2d23e4876d_37 "设区的市人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第五十六条（节选）　由常务委员会发布
明示办理机关与程序步骤
-/
def check_0d2d23e4876d_56 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "发布" && sameMatter && scope && onRecord == some true
theorem rule_0d2d23e4876d_56 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0d2d23e4876d_56 who act same scope status = true ↔ who = "常务委员会" ∧ act = "发布" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0d2d23e4876d_56, and_assoc]
example : check_0d2d23e4876d_56 "常务委员会" "发布" true true (some true) = true := by decide
example : check_0d2d23e4876d_56 "常务委员会" "发布" true true (some false) = false := by decide
example : check_0d2d23e4876d_56 "常务委员会" "发布" true true none = false := by decide
example : check_0d2d23e4876d_56 "另一机关" "发布" true true (some true) = false := by decide
example : check_0d2d23e4876d_56 "常务委员会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
