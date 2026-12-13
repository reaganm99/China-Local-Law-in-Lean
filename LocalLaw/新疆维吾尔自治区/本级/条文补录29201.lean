import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第二十条（节选）　经自治区人民代表大会常务委员会会议审议通过
经指定机关办理的程序前提
-/
def check_3f47d77c3759_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民代表大会常务委员会" && phase == "会议审议通过" && sameMatter && scope && onRecord == some true
theorem rule_3f47d77c3759_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3f47d77c3759_20 who act same scope status = true ↔ who = "自治区人民代表大会常务委员会" ∧ act = "会议审议通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3f47d77c3759_20, and_assoc]
example : check_3f47d77c3759_20 "自治区人民代表大会常务委员会" "会议审议通过" true true (some true) = true := by decide
example : check_3f47d77c3759_20 "自治区人民代表大会常务委员会" "会议审议通过" true true (some false) = false := by decide
example : check_3f47d77c3759_20 "自治区人民代表大会常务委员会" "会议审议通过" true true none = false := by decide
example : check_3f47d77c3759_20 "另一机关" "会议审议通过" true true (some true) = false := by decide
example : check_3f47d77c3759_20 "自治区人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《新疆维吾尔自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701677c75387c18e9
原文节选
第十七条（节选）　经主任会议决定
经指定机关办理的程序前提
-/
def check_0a61a79d654c_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_0a61a79d654c_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0a61a79d654c_17 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0a61a79d654c_17, and_assoc]
example : check_0a61a79d654c_17 "主任会议" "决定" true true (some true) = true := by decide
example : check_0a61a79d654c_17 "主任会议" "决定" true true (some false) = false := by decide
example : check_0a61a79d654c_17 "主任会议" "决定" true true none = false := by decide
example : check_0a61a79d654c_17 "另一机关" "决定" true true (some true) = false := by decide
example : check_0a61a79d654c_17 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《新疆维吾尔自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21be4716e38
原文节选
第二十二条（节选）　由自治区人民政府制定
明示办理机关与程序步骤
-/
def check_2931ddd6b3a4_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "制定" && sameMatter && scope && onRecord == some true
theorem rule_2931ddd6b3a4_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2931ddd6b3a4_22 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "制定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2931ddd6b3a4_22, and_assoc]
example : check_2931ddd6b3a4_22 "自治区人民政府" "制定" true true (some true) = true := by decide
example : check_2931ddd6b3a4_22 "自治区人民政府" "制定" true true (some false) = false := by decide
example : check_2931ddd6b3a4_22 "自治区人民政府" "制定" true true none = false := by decide
example : check_2931ddd6b3a4_22 "另一机关" "制定" true true (some true) = false := by decide
example : check_2931ddd6b3a4_22 "自治区人民政府" "另一环节" true true (some true) = false := by decide

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第三十三条（节选）　自治区人民政府建立
机关与会议行为对应
-/
def check_a983a44f3999_33 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "建立" && sameMatter && scope && onRecord == some true
theorem rule_a983a44f3999_33 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a983a44f3999_33 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "建立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a983a44f3999_33, and_assoc]
example : check_a983a44f3999_33 "自治区人民政府" "建立" true true (some true) = true := by decide
example : check_a983a44f3999_33 "自治区人民政府" "建立" true true (some false) = false := by decide
example : check_a983a44f3999_33 "自治区人民政府" "建立" true true none = false := by decide
example : check_a983a44f3999_33 "另一机关" "建立" true true (some true) = false := by decide
example : check_a983a44f3999_33 "自治区人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
