import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三十五条（节选）　向乡镇人民代表大会报告
向特定机关报告或申请
-/
def check_adb3eff7335a_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "乡镇人民代表大会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_adb3eff7335a_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_adb3eff7335a_35 who act same scope status = true ↔ who = "乡镇人民代表大会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_adb3eff7335a_35, and_assoc]
example : check_adb3eff7335a_35 "乡镇人民代表大会" "报告" true true (some true) = true := by decide
example : check_adb3eff7335a_35 "乡镇人民代表大会" "报告" true true (some false) = false := by decide
example : check_adb3eff7335a_35 "乡镇人民代表大会" "报告" true true none = false := by decide
example : check_adb3eff7335a_35 "另一机关" "报告" true true (some true) = false := by decide
example : check_adb3eff7335a_35 "乡镇人民代表大会" "另一环节" true true (some true) = false := by decide

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第四条（节选）　常务委员会任免
机关与会议行为对应
-/
def check_8e9e37f1adf5_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "任免" && sameMatter && scope && onRecord == some true
theorem rule_8e9e37f1adf5_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8e9e37f1adf5_4 who act same scope status = true ↔ who = "常务委员会" ∧ act = "任免" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8e9e37f1adf5_4, and_assoc]
example : check_8e9e37f1adf5_4 "常务委员会" "任免" true true (some true) = true := by decide
example : check_8e9e37f1adf5_4 "常务委员会" "任免" true true (some false) = false := by decide
example : check_8e9e37f1adf5_4 "常务委员会" "任免" true true none = false := by decide
example : check_8e9e37f1adf5_4 "另一机关" "任免" true true (some true) = false := by decide
example : check_8e9e37f1adf5_4 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十三条（节选）　提请常务委员会会议审议
提请议决的对象和环节
-/
def check_b7c33371cae0_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_b7c33371cae0_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b7c33371cae0_43 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b7c33371cae0_43, and_assoc]
example : check_b7c33371cae0_43 "常务委员会" "提请会议审议" true true (some true) = true := by decide
example : check_b7c33371cae0_43 "常务委员会" "提请会议审议" true true (some false) = false := by decide
example : check_b7c33371cae0_43 "常务委员会" "提请会议审议" true true none = false := by decide
example : check_b7c33371cae0_43 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_b7c33371cae0_43 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《山西省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940
原文节选
第十三条（节选）　向所在地养犬登记机关申请
向特定机关报告或申请
-/
def check_3a8f10ad27ae_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地养犬登记机关" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_3a8f10ad27ae_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3a8f10ad27ae_13 who act same scope status = true ↔ who = "所在地养犬登记机关" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3a8f10ad27ae_13, and_assoc]
example : check_3a8f10ad27ae_13 "所在地养犬登记机关" "申请" true true (some true) = true := by decide
example : check_3a8f10ad27ae_13 "所在地养犬登记机关" "申请" true true (some false) = false := by decide
example : check_3a8f10ad27ae_13 "所在地养犬登记机关" "申请" true true none = false := by decide
example : check_3a8f10ad27ae_13 "另一机关" "申请" true true (some true) = false := by decide
example : check_3a8f10ad27ae_13 "所在地养犬登记机关" "另一环节" true true (some true) = false := by decide

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第十条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_22c37e5f6dd7_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_22c37e5f6dd7_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_22c37e5f6dd7_10 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_22c37e5f6dd7_10, and_assoc]
example : check_22c37e5f6dd7_10 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_22c37e5f6dd7_10 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_22c37e5f6dd7_10 "省人民政府" "报送批准" true true none = false := by decide
example : check_22c37e5f6dd7_10 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_22c37e5f6dd7_10 "省人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
