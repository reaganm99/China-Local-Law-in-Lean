import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第十七条（节选）　向自治区人民代表大会常务委员会报告
向特定机关报告或申请
-/
def check_6adf3da2e57b_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民代表大会常务委员会" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_6adf3da2e57b_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6adf3da2e57b_17 who act same scope status = true ↔ who = "自治区人民代表大会常务委员会" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6adf3da2e57b_17, and_assoc]
example : check_6adf3da2e57b_17 "自治区人民代表大会常务委员会" "报告" true true (some true) = true := by decide
example : check_6adf3da2e57b_17 "自治区人民代表大会常务委员会" "报告" true true (some false) = false := by decide
example : check_6adf3da2e57b_17 "自治区人民代表大会常务委员会" "报告" true true none = false := by decide
example : check_6adf3da2e57b_17 "另一机关" "报告" true true (some true) = false := by decide
example : check_6adf3da2e57b_17 "自治区人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第十条（节选）　报自治区人民政府批准
报请办理环节与受文机关
-/
def check_5ece0de69ede_10 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_5ece0de69ede_10 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5ece0de69ede_10 who act same scope status = true ↔ who = "自治区人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5ece0de69ede_10, and_assoc]
example : check_5ece0de69ede_10 "自治区人民政府" "报送批准" true true (some true) = true := by decide
example : check_5ece0de69ede_10 "自治区人民政府" "报送批准" true true (some false) = false := by decide
example : check_5ece0de69ede_10 "自治区人民政府" "报送批准" true true none = false := by decide
example : check_5ece0de69ede_10 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_5ece0de69ede_10 "自治区人民政府" "另一环节" true true (some true) = false := by decide

/- 《内蒙古自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b531d4f42022f
原文节选
第二十六条（节选）　向同级人民政府报告
向特定机关报告或申请
-/
def check_a9879d8c88d0_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "同级人民政府" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_a9879d8c88d0_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a9879d8c88d0_26 who act same scope status = true ↔ who = "同级人民政府" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a9879d8c88d0_26, and_assoc]
example : check_a9879d8c88d0_26 "同级人民政府" "报告" true true (some true) = true := by decide
example : check_a9879d8c88d0_26 "同级人民政府" "报告" true true (some false) = false := by decide
example : check_a9879d8c88d0_26 "同级人民政府" "报告" true true none = false := by decide
example : check_a9879d8c88d0_26 "另一机关" "报告" true true (some true) = false := by decide
example : check_a9879d8c88d0_26 "同级人民政府" "另一环节" true true (some true) = false := by decide

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第十九条（节选）　由自治区人民政府卫生健康主管部门指定
明示办理机关与程序步骤
-/
def check_1465f11e94df_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "自治区人民政府卫生健康主管部门" && phase == "指定" && sameMatter && scope && onRecord == some true
theorem rule_1465f11e94df_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1465f11e94df_19 who act same scope status = true ↔ who = "自治区人民政府卫生健康主管部门" ∧ act = "指定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1465f11e94df_19, and_assoc]
example : check_1465f11e94df_19 "自治区人民政府卫生健康主管部门" "指定" true true (some true) = true := by decide
example : check_1465f11e94df_19 "自治区人民政府卫生健康主管部门" "指定" true true (some false) = false := by decide
example : check_1465f11e94df_19 "自治区人民政府卫生健康主管部门" "指定" true true none = false := by decide
example : check_1465f11e94df_19 "另一机关" "指定" true true (some true) = false := by decide
example : check_1465f11e94df_19 "自治区人民政府卫生健康主管部门" "另一环节" true true (some true) = false := by decide

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十六条（节选）　经主任会议同意
经指定机关办理的程序前提
-/
def check_875b7914b391_26 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_875b7914b391_26 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_875b7914b391_26 who act same scope status = true ↔ who = "主任会议" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_875b7914b391_26, and_assoc]
example : check_875b7914b391_26 "主任会议" "同意" true true (some true) = true := by decide
example : check_875b7914b391_26 "主任会议" "同意" true true (some false) = false := by decide
example : check_875b7914b391_26 "主任会议" "同意" true true none = false := by decide
example : check_875b7914b391_26 "另一机关" "同意" true true (some true) = false := by decide
example : check_875b7914b391_26 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《内蒙古自治区森林草原防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5dabd24f7
原文节选
第三十五条（节选）　经旗县级人民政府林业主管部门批准
经指定机关办理的程序前提
-/
def check_462d6246078b_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "旗县级人民政府林业主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_462d6246078b_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_462d6246078b_35 who act same scope status = true ↔ who = "旗县级人民政府林业主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_462d6246078b_35, and_assoc]
example : check_462d6246078b_35 "旗县级人民政府林业主管部门" "批准" true true (some true) = true := by decide
example : check_462d6246078b_35 "旗县级人民政府林业主管部门" "批准" true true (some false) = false := by decide
example : check_462d6246078b_35 "旗县级人民政府林业主管部门" "批准" true true none = false := by decide
example : check_462d6246078b_35 "另一机关" "批准" true true (some true) = false := by decide
example : check_462d6246078b_35 "旗县级人民政府林业主管部门" "另一环节" true true (some true) = false := by decide

/- 《内蒙古自治区重要经济目标防护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d064d5097f
原文节选
第十四条（节选）　经行业主管部门审核
经指定机关办理的程序前提
-/
def check_460ee8a1af61_14 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "行业主管部门" && phase == "审核" && sameMatter && scope && onRecord == some true
theorem rule_460ee8a1af61_14 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_460ee8a1af61_14 who act same scope status = true ↔ who = "行业主管部门" ∧ act = "审核" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_460ee8a1af61_14, and_assoc]
example : check_460ee8a1af61_14 "行业主管部门" "审核" true true (some true) = true := by decide
example : check_460ee8a1af61_14 "行业主管部门" "审核" true true (some false) = false := by decide
example : check_460ee8a1af61_14 "行业主管部门" "审核" true true none = false := by decide
example : check_460ee8a1af61_14 "另一机关" "审核" true true (some true) = false := by decide
example : check_460ee8a1af61_14 "行业主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
