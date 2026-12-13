import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十条（节选）　向常务委员会提出
向特定机关报告或申请
-/
def check_c744bcdb48a6_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_c744bcdb48a6_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c744bcdb48a6_10 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c744bcdb48a6_10, and_assoc]
example : check_c744bcdb48a6_10 "常务委员会" "提出" true true (some true) = true := by decide
example : check_c744bcdb48a6_10 "常务委员会" "提出" true true (some false) = false := by decide
example : check_c744bcdb48a6_10 "常务委员会" "提出" true true none = false := by decide
example : check_c744bcdb48a6_10 "另一机关" "提出" true true (some true) = false := by decide
example : check_c744bcdb48a6_10 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《北京市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b
原文节选
第八条（节选）　由市人大常委会讨论
明示办理机关与程序步骤
-/
def check_e3ac9ceea7c0_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人大常委会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_e3ac9ceea7c0_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e3ac9ceea7c0_8 who act same scope status = true ↔ who = "市人大常委会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e3ac9ceea7c0_8, and_assoc]
example : check_e3ac9ceea7c0_8 "市人大常委会" "讨论" true true (some true) = true := by decide
example : check_e3ac9ceea7c0_8 "市人大常委会" "讨论" true true (some false) = false := by decide
example : check_e3ac9ceea7c0_8 "市人大常委会" "讨论" true true none = false := by decide
example : check_e3ac9ceea7c0_8 "另一机关" "讨论" true true (some true) = false := by decide
example : check_e3ac9ceea7c0_8 "市人大常委会" "另一环节" true true (some true) = false := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第四十七条（节选）　报市人民政府批准
报请办理环节与受文机关
-/
def check_714a6aeecc12_47 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_714a6aeecc12_47 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_714a6aeecc12_47 who act same scope status = true ↔ who = "市人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_714a6aeecc12_47, and_assoc]
example : check_714a6aeecc12_47 "市人民政府" "报送批准" true true (some true) = true := by decide
example : check_714a6aeecc12_47 "市人民政府" "报送批准" true true (some false) = false := by decide
example : check_714a6aeecc12_47 "市人民政府" "报送批准" true true none = false := by decide
example : check_714a6aeecc12_47 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_714a6aeecc12_47 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第十四条（节选）　由市人民政府决定
明示办理机关与程序步骤
-/
def check_5f1c931419f0_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_5f1c931419f0_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5f1c931419f0_14 who act same scope status = true ↔ who = "市人民政府" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5f1c931419f0_14, and_assoc]
example : check_5f1c931419f0_14 "市人民政府" "决定" true true (some true) = true := by decide
example : check_5f1c931419f0_14 "市人民政府" "决定" true true (some false) = false := by decide
example : check_5f1c931419f0_14 "市人民政府" "决定" true true none = false := by decide
example : check_5f1c931419f0_14 "另一机关" "决定" true true (some true) = false := by decide
example : check_5f1c931419f0_14 "市人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
