import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三十六条（节选）　由市卫生健康主管部门指定
明示办理机关与程序步骤
-/
def check_300e74380f35_36 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市卫生健康主管部门" && phase == "指定" && sameMatter && scope && onRecord == some true
theorem rule_300e74380f35_36 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_300e74380f35_36 who act same scope status = true ↔ who = "市卫生健康主管部门" ∧ act = "指定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_300e74380f35_36, and_assoc]
example : check_300e74380f35_36 "市卫生健康主管部门" "指定" true true (some true) = true := by decide
example : check_300e74380f35_36 "市卫生健康主管部门" "指定" true true (some false) = false := by decide
example : check_300e74380f35_36 "市卫生健康主管部门" "指定" true true none = false := by decide
example : check_300e74380f35_36 "另一机关" "指定" true true (some true) = false := by decide
example : check_300e74380f35_36 "市卫生健康主管部门" "另一环节" true true (some true) = false := by decide

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第十六条（节选）　经大会主席团通过
经指定机关办理的程序前提
-/
def check_60e5784da9e6_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "大会主席团" && phase == "通过" && sameMatter && scope && onRecord == some true
theorem rule_60e5784da9e6_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_60e5784da9e6_16 who act same scope status = true ↔ who = "大会主席团" ∧ act = "通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_60e5784da9e6_16, and_assoc]
example : check_60e5784da9e6_16 "大会主席团" "通过" true true (some true) = true := by decide
example : check_60e5784da9e6_16 "大会主席团" "通过" true true (some false) = false := by decide
example : check_60e5784da9e6_16 "大会主席团" "通过" true true none = false := by decide
example : check_60e5784da9e6_16 "另一机关" "通过" true true (some true) = false := by decide
example : check_60e5784da9e6_16 "大会主席团" "另一环节" true true (some true) = false := by decide

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十八条（节选）　经主任会议同意
经指定机关办理的程序前提
-/
def check_e4757f3902c2_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_e4757f3902c2_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e4757f3902c2_28 who act same scope status = true ↔ who = "主任会议" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e4757f3902c2_28, and_assoc]
example : check_e4757f3902c2_28 "主任会议" "同意" true true (some true) = true := by decide
example : check_e4757f3902c2_28 "主任会议" "同意" true true (some false) = false := by decide
example : check_e4757f3902c2_28 "主任会议" "同意" true true none = false := by decide
example : check_e4757f3902c2_28 "另一机关" "同意" true true (some true) = false := by decide
example : check_e4757f3902c2_28 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十三条（节选）　市人民政府设立
机关与会议行为对应
-/
def check_f5a18c8da102_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_f5a18c8da102_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_f5a18c8da102_43 who act same scope status = true ↔ who = "市人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_f5a18c8da102_43, and_assoc]
example : check_f5a18c8da102_43 "市人民政府" "设立" true true (some true) = true := by decide
example : check_f5a18c8da102_43 "市人民政府" "设立" true true (some false) = false := by decide
example : check_f5a18c8da102_43 "市人民政府" "设立" true true none = false := by decide
example : check_f5a18c8da102_43 "另一机关" "设立" true true (some true) = false := by decide
example : check_f5a18c8da102_43 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第四十三条（节选）　经主任会议决定
经指定机关办理的程序前提
-/
def check_6e1533977beb_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_6e1533977beb_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_6e1533977beb_43 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_6e1533977beb_43, and_assoc]
example : check_6e1533977beb_43 "主任会议" "决定" true true (some true) = true := by decide
example : check_6e1533977beb_43 "主任会议" "决定" true true (some false) = false := by decide
example : check_6e1533977beb_43 "主任会议" "决定" true true none = false := by decide
example : check_6e1533977beb_43 "另一机关" "决定" true true (some true) = false := by decide
example : check_6e1533977beb_43 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第四十六条（节选）　报市人民政府批准
报请办理环节与受文机关
-/
def check_a76a38920ba6_46 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_a76a38920ba6_46 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a76a38920ba6_46 who act same scope status = true ↔ who = "市人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a76a38920ba6_46, and_assoc]
example : check_a76a38920ba6_46 "市人民政府" "报送批准" true true (some true) = true := by decide
example : check_a76a38920ba6_46 "市人民政府" "报送批准" true true (some false) = false := by decide
example : check_a76a38920ba6_46 "市人民政府" "报送批准" true true none = false := by decide
example : check_a76a38920ba6_46 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_a76a38920ba6_46 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第七条（节选）　报市人民政府核定
报请办理环节与受文机关
-/
def check_03ddb6e88d9a_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "报送核定" && sameMatter && scope && onRecord == some true
theorem rule_03ddb6e88d9a_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_03ddb6e88d9a_7 who act same scope status = true ↔ who = "市人民政府" ∧ act = "报送核定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_03ddb6e88d9a_7, and_assoc]
example : check_03ddb6e88d9a_7 "市人民政府" "报送核定" true true (some true) = true := by decide
example : check_03ddb6e88d9a_7 "市人民政府" "报送核定" true true (some false) = false := by decide
example : check_03ddb6e88d9a_7 "市人民政府" "报送核定" true true none = false := by decide
example : check_03ddb6e88d9a_7 "另一机关" "报送核定" true true (some true) = false := by decide
example : check_03ddb6e88d9a_7 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第十六条（节选）　向本市技术市场主管部门申请
向特定机关报告或申请
-/
def check_a3e27370ee86_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "本市技术市场主管部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_a3e27370ee86_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_a3e27370ee86_16 who act same scope status = true ↔ who = "本市技术市场主管部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_a3e27370ee86_16, and_assoc]
example : check_a3e27370ee86_16 "本市技术市场主管部门" "申请" true true (some true) = true := by decide
example : check_a3e27370ee86_16 "本市技术市场主管部门" "申请" true true (some false) = false := by decide
example : check_a3e27370ee86_16 "本市技术市场主管部门" "申请" true true none = false := by decide
example : check_a3e27370ee86_16 "另一机关" "申请" true true (some true) = false := by decide
example : check_a3e27370ee86_16 "本市技术市场主管部门" "另一环节" true true (some true) = false := by decide

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第九条（节选）　报市人民政府批准
报请办理环节与受文机关
-/
def check_2ec2ddb23cfc_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_2ec2ddb23cfc_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2ec2ddb23cfc_9 who act same scope status = true ↔ who = "市人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2ec2ddb23cfc_9, and_assoc]
example : check_2ec2ddb23cfc_9 "市人民政府" "报送批准" true true (some true) = true := by decide
example : check_2ec2ddb23cfc_9 "市人民政府" "报送批准" true true (some false) = false := by decide
example : check_2ec2ddb23cfc_9 "市人民政府" "报送批准" true true none = false := by decide
example : check_2ec2ddb23cfc_9 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_2ec2ddb23cfc_9 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十九条（节选）　由市人民政府审定
明示办理机关与程序步骤
-/
def check_c7cd60342733_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "审定" && sameMatter && scope && onRecord == some true
theorem rule_c7cd60342733_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c7cd60342733_19 who act same scope status = true ↔ who = "市人民政府" ∧ act = "审定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c7cd60342733_19, and_assoc]
example : check_c7cd60342733_19 "市人民政府" "审定" true true (some true) = true := by decide
example : check_c7cd60342733_19 "市人民政府" "审定" true true (some false) = false := by decide
example : check_c7cd60342733_19 "市人民政府" "审定" true true none = false := by decide
example : check_c7cd60342733_19 "另一机关" "审定" true true (some true) = false := by decide
example : check_c7cd60342733_19 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第八条（节选）　经市人民政府同意
经指定机关办理的程序前提
-/
def check_57f5748c07d4_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_57f5748c07d4_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_57f5748c07d4_8 who act same scope status = true ↔ who = "市人民政府" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_57f5748c07d4_8, and_assoc]
example : check_57f5748c07d4_8 "市人民政府" "同意" true true (some true) = true := by decide
example : check_57f5748c07d4_8 "市人民政府" "同意" true true (some false) = false := by decide
example : check_57f5748c07d4_8 "市人民政府" "同意" true true none = false := by decide
example : check_57f5748c07d4_8 "另一机关" "同意" true true (some true) = false := by decide
example : check_57f5748c07d4_8 "市人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
