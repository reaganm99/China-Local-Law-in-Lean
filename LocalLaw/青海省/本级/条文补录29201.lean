import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第二十二条（节选）　常务委员会会议审议
机关与会议行为对应
-/
def check_07c7abefa00e_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "会议审议" && sameMatter && scope && onRecord == some true
theorem rule_07c7abefa00e_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_07c7abefa00e_22 who act same scope status = true ↔ who = "常务委员会" ∧ act = "会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_07c7abefa00e_22, and_assoc]
example : check_07c7abefa00e_22 "常务委员会" "会议审议" true true (some true) = true := by decide
example : check_07c7abefa00e_22 "常务委员会" "会议审议" true true (some false) = false := by decide
example : check_07c7abefa00e_22 "常务委员会" "会议审议" true true none = false := by decide
example : check_07c7abefa00e_22 "另一机关" "会议审议" true true (some true) = false := by decide
example : check_07c7abefa00e_22 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第七条（节选）　向主任会议报告
向特定机关报告或申请
-/
def check_d11d357d96b4_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_d11d357d96b4_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d11d357d96b4_7 who act same scope status = true ↔ who = "主任会议" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d11d357d96b4_7, and_assoc]
example : check_d11d357d96b4_7 "主任会议" "报告" true true (some true) = true := by decide
example : check_d11d357d96b4_7 "主任会议" "报告" true true (some false) = false := by decide
example : check_d11d357d96b4_7 "主任会议" "报告" true true none = false := by decide
example : check_d11d357d96b4_7 "另一机关" "报告" true true (some true) = false := by decide
example : check_d11d357d96b4_7 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十三条（节选）　提请常务委员会会议审议
提请议决的对象和环节
-/
def check_e2000a668a9f_43 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_e2000a668a9f_43 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e2000a668a9f_43 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e2000a668a9f_43, and_assoc]
example : check_e2000a668a9f_43 "常务委员会" "提请会议审议" true true (some true) = true := by decide
example : check_e2000a668a9f_43 "常务委员会" "提请会议审议" true true (some false) = false := by decide
example : check_e2000a668a9f_43 "常务委员会" "提请会议审议" true true none = false := by decide
example : check_e2000a668a9f_43 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_e2000a668a9f_43 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《青海省儿童计划免疫条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101de5315d3f
原文节选
第二十九条（节选）　由国家卫生健康行政部门批准
明示办理机关与程序步骤
-/
def check_b889432c816e_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国家卫生健康行政部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_b889432c816e_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b889432c816e_29 who act same scope status = true ↔ who = "国家卫生健康行政部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b889432c816e_29, and_assoc]
example : check_b889432c816e_29 "国家卫生健康行政部门" "批准" true true (some true) = true := by decide
example : check_b889432c816e_29 "国家卫生健康行政部门" "批准" true true (some false) = false := by decide
example : check_b889432c816e_29 "国家卫生健康行政部门" "批准" true true none = false := by decide
example : check_b889432c816e_29 "另一机关" "批准" true true (some true) = false := by decide
example : check_b889432c816e_29 "国家卫生健康行政部门" "另一环节" true true (some true) = false := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四十九条（节选）　经主任会议通过
经指定机关办理的程序前提
-/
def check_b29b9a103b77_49 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "通过" && sameMatter && scope && onRecord == some true
theorem rule_b29b9a103b77_49 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b29b9a103b77_49 who act same scope status = true ↔ who = "主任会议" ∧ act = "通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b29b9a103b77_49, and_assoc]
example : check_b29b9a103b77_49 "主任会议" "通过" true true (some true) = true := by decide
example : check_b29b9a103b77_49 "主任会议" "通过" true true (some false) = false := by decide
example : check_b29b9a103b77_49 "主任会议" "通过" true true none = false := by decide
example : check_b29b9a103b77_49 "另一机关" "通过" true true (some true) = false := by decide
example : check_b29b9a103b77_49 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第十五条（节选）　报经省人民政府批准
报经批准等前提核验
-/
def check_1a5f89e11c3b_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_1a5f89e11c3b_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1a5f89e11c3b_15 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1a5f89e11c3b_15, and_assoc]
example : check_1a5f89e11c3b_15 "省人民政府" "批准" true true (some true) = true := by decide
example : check_1a5f89e11c3b_15 "省人民政府" "批准" true true (some false) = false := by decide
example : check_1a5f89e11c3b_15 "省人民政府" "批准" true true none = false := by decide
example : check_1a5f89e11c3b_15 "另一机关" "批准" true true (some true) = false := by decide
example : check_1a5f89e11c3b_15 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十九条（节选）　由县级野生动物行政主管部门提出
明示办理机关与程序步骤
-/
def check_af9bf155eacf_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级野生动物行政主管部门" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_af9bf155eacf_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_af9bf155eacf_19 who act same scope status = true ↔ who = "县级野生动物行政主管部门" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_af9bf155eacf_19, and_assoc]
example : check_af9bf155eacf_19 "县级野生动物行政主管部门" "提出" true true (some true) = true := by decide
example : check_af9bf155eacf_19 "县级野生动物行政主管部门" "提出" true true (some false) = false := by decide
example : check_af9bf155eacf_19 "县级野生动物行政主管部门" "提出" true true none = false := by decide
example : check_af9bf155eacf_19 "另一机关" "提出" true true (some true) = false := by decide
example : check_af9bf155eacf_19 "县级野生动物行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十二条（节选）　向林业部和省野生动物行政主管部门申请
向特定机关报告或申请
-/
def check_af9bf155eacf_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "林业部和省野生动物行政主管部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_af9bf155eacf_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_af9bf155eacf_22 who act same scope status = true ↔ who = "林业部和省野生动物行政主管部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_af9bf155eacf_22, and_assoc]
example : check_af9bf155eacf_22 "林业部和省野生动物行政主管部门" "申请" true true (some true) = true := by decide
example : check_af9bf155eacf_22 "林业部和省野生动物行政主管部门" "申请" true true (some false) = false := by decide
example : check_af9bf155eacf_22 "林业部和省野生动物行政主管部门" "申请" true true none = false := by decide
example : check_af9bf155eacf_22 "另一机关" "申请" true true (some true) = false := by decide
example : check_af9bf155eacf_22 "林业部和省野生动物行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《青海省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ec77061089e
原文节选
第三条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_74002ef5e9ea_3 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_74002ef5e9ea_3 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_74002ef5e9ea_3 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_74002ef5e9ea_3, and_assoc]
example : check_74002ef5e9ea_3 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_74002ef5e9ea_3 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_74002ef5e9ea_3 "省人民政府" "报送批准" true true none = false := by decide
example : check_74002ef5e9ea_3 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_74002ef5e9ea_3 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第二十条（节选）　由国家卫生健康主管部门确认
明示办理机关与程序步骤
-/
def check_58cc30052bb3_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国家卫生健康主管部门" && phase == "确认" && sameMatter && scope && onRecord == some true
theorem rule_58cc30052bb3_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_58cc30052bb3_20 who act same scope status = true ↔ who = "国家卫生健康主管部门" ∧ act = "确认" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_58cc30052bb3_20, and_assoc]
example : check_58cc30052bb3_20 "国家卫生健康主管部门" "确认" true true (some true) = true := by decide
example : check_58cc30052bb3_20 "国家卫生健康主管部门" "确认" true true (some false) = false := by decide
example : check_58cc30052bb3_20 "国家卫生健康主管部门" "确认" true true none = false := by decide
example : check_58cc30052bb3_20 "另一机关" "确认" true true (some true) = false := by decide
example : check_58cc30052bb3_20 "国家卫生健康主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
