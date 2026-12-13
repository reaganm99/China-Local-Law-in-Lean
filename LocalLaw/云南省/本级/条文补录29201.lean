import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第二条（节选）　经省人大常委会讨论
经指定机关办理的程序前提
-/
def check_0669701bbd59_2 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人大常委会" && phase == "讨论" && sameMatter && scope && onRecord == some true
theorem rule_0669701bbd59_2 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0669701bbd59_2 who act same scope status = true ↔ who = "省人大常委会" ∧ act = "讨论" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0669701bbd59_2, and_assoc]
example : check_0669701bbd59_2 "省人大常委会" "讨论" true true (some true) = true := by decide
example : check_0669701bbd59_2 "省人大常委会" "讨论" true true (some false) = false := by decide
example : check_0669701bbd59_2 "省人大常委会" "讨论" true true none = false := by decide
example : check_0669701bbd59_2 "另一机关" "讨论" true true (some true) = false := by decide
example : check_0669701bbd59_2 "省人大常委会" "另一环节" true true (some true) = false := by decide

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十八条（节选）　提请常务委员会会议审议
提请议决的对象和环节
-/
def check_3160e2171dd0_38 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_3160e2171dd0_38 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3160e2171dd0_38 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3160e2171dd0_38, and_assoc]
example : check_3160e2171dd0_38 "常务委员会" "提请会议审议" true true (some true) = true := by decide
example : check_3160e2171dd0_38 "常务委员会" "提请会议审议" true true (some false) = false := by decide
example : check_3160e2171dd0_38 "常务委员会" "提请会议审议" true true none = false := by decide
example : check_3160e2171dd0_38 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_3160e2171dd0_38 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十七条（节选）　由各代表团审查
明示办理机关与程序步骤
-/
def check_b8a7c30951b7_47 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "各代表团" && phase == "审查" && sameMatter && scope && onRecord == some true
theorem rule_b8a7c30951b7_47 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b8a7c30951b7_47 who act same scope status = true ↔ who = "各代表团" ∧ act = "审查" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b8a7c30951b7_47, and_assoc]
example : check_b8a7c30951b7_47 "各代表团" "审查" true true (some true) = true := by decide
example : check_b8a7c30951b7_47 "各代表团" "审查" true true (some false) = false := by decide
example : check_b8a7c30951b7_47 "各代表团" "审查" true true none = false := by decide
example : check_b8a7c30951b7_47 "另一机关" "审查" true true (some true) = false := by decide
example : check_b8a7c30951b7_47 "各代表团" "另一环节" true true (some true) = false := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第十三条（节选）　向省人民政府农业农村主管部门报告
向特定机关报告或申请
-/
def check_013ccef456ad_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府农业农村主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_013ccef456ad_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_013ccef456ad_13 who act same scope status = true ↔ who = "省人民政府农业农村主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_013ccef456ad_13, and_assoc]
example : check_013ccef456ad_13 "省人民政府农业农村主管部门" "报告" true true (some true) = true := by decide
example : check_013ccef456ad_13 "省人民政府农业农村主管部门" "报告" true true (some false) = false := by decide
example : check_013ccef456ad_13 "省人民政府农业农村主管部门" "报告" true true none = false := by decide
example : check_013ccef456ad_13 "另一机关" "报告" true true (some true) = false := by decide
example : check_013ccef456ad_13 "省人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十九条（节选）　由省人民政府农业农村主管部门制定
明示办理机关与程序步骤
-/
def check_013ccef456ad_29 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府农业农村主管部门" && phase == "制定" && sameMatter && scope && onRecord == some true
theorem rule_013ccef456ad_29 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_013ccef456ad_29 who act same scope status = true ↔ who = "省人民政府农业农村主管部门" ∧ act = "制定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_013ccef456ad_29, and_assoc]
example : check_013ccef456ad_29 "省人民政府农业农村主管部门" "制定" true true (some true) = true := by decide
example : check_013ccef456ad_29 "省人民政府农业农村主管部门" "制定" true true (some false) = false := by decide
example : check_013ccef456ad_29 "省人民政府农业农村主管部门" "制定" true true none = false := by decide
example : check_013ccef456ad_29 "另一机关" "制定" true true (some true) = false := by decide
example : check_013ccef456ad_29 "省人民政府农业农村主管部门" "另一环节" true true (some true) = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第七条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_423421a802a5_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_423421a802a5_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_423421a802a5_7 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_423421a802a5_7, and_assoc]
example : check_423421a802a5_7 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_423421a802a5_7 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_423421a802a5_7 "省人民政府" "报送批准" true true none = false := by decide
example : check_423421a802a5_7 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_423421a802a5_7 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十六条（节选）　报上一级人民政府备案
报请办理环节与受文机关
-/
def check_423421a802a5_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上一级人民政府" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_423421a802a5_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_423421a802a5_16 who act same scope status = true ↔ who = "上一级人民政府" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_423421a802a5_16, and_assoc]
example : check_423421a802a5_16 "上一级人民政府" "报送备案" true true (some true) = true := by decide
example : check_423421a802a5_16 "上一级人民政府" "报送备案" true true (some false) = false := by decide
example : check_423421a802a5_16 "上一级人民政府" "报送备案" true true none = false := by decide
example : check_423421a802a5_16 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_423421a802a5_16 "上一级人民政府" "另一环节" true true (some true) = false := by decide

/- 《云南省实施《中华人民共和国教师法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fa1717f1e
原文节选
第二十二条（节选）　由省人民政府授予
明示办理机关与程序步骤
-/
def check_de55a09ceed6_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "授予" && sameMatter && scope && onRecord == some true
theorem rule_de55a09ceed6_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_de55a09ceed6_22 who act same scope status = true ↔ who = "省人民政府" ∧ act = "授予" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_de55a09ceed6_22, and_assoc]
example : check_de55a09ceed6_22 "省人民政府" "授予" true true (some true) = true := by decide
example : check_de55a09ceed6_22 "省人民政府" "授予" true true (some false) = false := by decide
example : check_de55a09ceed6_22 "省人民政府" "授予" true true none = false := by decide
example : check_de55a09ceed6_22 "另一机关" "授予" true true (some true) = false := by decide
example : check_de55a09ceed6_22 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第二十四条（节选）　报当地科学技术行政主管部门备案
报请办理环节与受文机关
-/
def check_401aef5601ea_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "当地科学技术行政主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_401aef5601ea_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_401aef5601ea_24 who act same scope status = true ↔ who = "当地科学技术行政主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_401aef5601ea_24, and_assoc]
example : check_401aef5601ea_24 "当地科学技术行政主管部门" "报送备案" true true (some true) = true := by decide
example : check_401aef5601ea_24 "当地科学技术行政主管部门" "报送备案" true true (some false) = false := by decide
example : check_401aef5601ea_24 "当地科学技术行政主管部门" "报送备案" true true none = false := by decide
example : check_401aef5601ea_24 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_401aef5601ea_24 "当地科学技术行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三十条（节选）　报省人民政府批准
报请办理环节与受文机关
-/
def check_0b7bf317dc4a_30 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_0b7bf317dc4a_30 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0b7bf317dc4a_30 who act same scope status = true ↔ who = "省人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0b7bf317dc4a_30, and_assoc]
example : check_0b7bf317dc4a_30 "省人民政府" "报送批准" true true (some true) = true := by decide
example : check_0b7bf317dc4a_30 "省人民政府" "报送批准" true true (some false) = false := by decide
example : check_0b7bf317dc4a_30 "省人民政府" "报送批准" true true none = false := by decide
example : check_0b7bf317dc4a_30 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_0b7bf317dc4a_30 "省人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
