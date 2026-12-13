import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第三十五条（节选）　提请常务委员会会议审议
提请议决的对象和环节
-/
def check_47248d851c8c_35 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "提请会议审议" && sameMatter && scope && onRecord == some true
theorem rule_47248d851c8c_35 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_47248d851c8c_35 who act same scope status = true ↔ who = "常务委员会" ∧ act = "提请会议审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_47248d851c8c_35, and_assoc]
example : check_47248d851c8c_35 "常务委员会" "提请会议审议" true true (some true) = true := by decide
example : check_47248d851c8c_35 "常务委员会" "提请会议审议" true true (some false) = false := by decide
example : check_47248d851c8c_35 "常务委员会" "提请会议审议" true true none = false := by decide
example : check_47248d851c8c_35 "另一机关" "提请会议审议" true true (some true) = false := by decide
example : check_47248d851c8c_35 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《浙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684324215038b
原文节选
第四十四条（节选）　常务委员会会议表决
机关与会议行为对应
-/
def check_47248d851c8c_44 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "常务委员会" && phase == "会议表决" && sameMatter && scope && onRecord == some true
theorem rule_47248d851c8c_44 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_47248d851c8c_44 who act same scope status = true ↔ who = "常务委员会" ∧ act = "会议表决" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_47248d851c8c_44, and_assoc]
example : check_47248d851c8c_44 "常务委员会" "会议表决" true true (some true) = true := by decide
example : check_47248d851c8c_44 "常务委员会" "会议表决" true true (some false) = false := by decide
example : check_47248d851c8c_44 "常务委员会" "会议表决" true true none = false := by decide
example : check_47248d851c8c_44 "另一机关" "会议表决" true true (some true) = false := by decide
example : check_47248d851c8c_44 "常务委员会" "另一环节" true true (some true) = false := by decide

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第七十五条（节选）　由主任会议决定
明示办理机关与程序步骤
-/
def check_c36d7bfedabb_75 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主任会议" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_c36d7bfedabb_75 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c36d7bfedabb_75 who act same scope status = true ↔ who = "主任会议" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c36d7bfedabb_75, and_assoc]
example : check_c36d7bfedabb_75 "主任会议" "决定" true true (some true) = true := by decide
example : check_c36d7bfedabb_75 "主任会议" "决定" true true (some false) = false := by decide
example : check_c36d7bfedabb_75 "主任会议" "决定" true true none = false := by decide
example : check_c36d7bfedabb_75 "另一机关" "决定" true true (some true) = false := by decide
example : check_c36d7bfedabb_75 "主任会议" "另一环节" true true (some true) = false := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十三条（节选）　报经省人民政府批准
报经批准等前提核验
-/
def check_8c7969bfd8c5_13 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_8c7969bfd8c5_13 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_8c7969bfd8c5_13 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_8c7969bfd8c5_13, and_assoc]
example : check_8c7969bfd8c5_13 "省人民政府" "批准" true true (some true) = true := by decide
example : check_8c7969bfd8c5_13 "省人民政府" "批准" true true (some false) = false := by decide
example : check_8c7969bfd8c5_13 "省人民政府" "批准" true true none = false := by decide
example : check_8c7969bfd8c5_13 "另一机关" "批准" true true (some true) = false := by decide
example : check_8c7969bfd8c5_13 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十一条（节选）　由省渔业行政主管部门提出
明示办理机关与程序步骤
-/
def check_1ff1733f35b3_41 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省渔业行政主管部门" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_1ff1733f35b3_41 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1ff1733f35b3_41 who act same scope status = true ↔ who = "省渔业行政主管部门" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1ff1733f35b3_41, and_assoc]
example : check_1ff1733f35b3_41 "省渔业行政主管部门" "提出" true true (some true) = true := by decide
example : check_1ff1733f35b3_41 "省渔业行政主管部门" "提出" true true (some false) = false := by decide
example : check_1ff1733f35b3_41 "省渔业行政主管部门" "提出" true true none = false := by decide
example : check_1ff1733f35b3_41 "另一机关" "提出" true true (some true) = false := by decide
example : check_1ff1733f35b3_41 "省渔业行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十二条（节选）　向卫生健康主管部门报告
向特定机关报告或申请
-/
def check_c27d52a2c860_22 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "卫生健康主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_c27d52a2c860_22 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c27d52a2c860_22 who act same scope status = true ↔ who = "卫生健康主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c27d52a2c860_22, and_assoc]
example : check_c27d52a2c860_22 "卫生健康主管部门" "报告" true true (some true) = true := by decide
example : check_c27d52a2c860_22 "卫生健康主管部门" "报告" true true (some false) = false := by decide
example : check_c27d52a2c860_22 "卫生健康主管部门" "报告" true true none = false := by decide
example : check_c27d52a2c860_22 "另一机关" "报告" true true (some true) = false := by decide
example : check_c27d52a2c860_22 "卫生健康主管部门" "另一环节" true true (some true) = false := by decide

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十四条（节选）　由省人民政府卫生健康主管部门统一公布
明示办理机关与程序步骤
-/
def check_c27d52a2c860_24 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府卫生健康主管部门" && phase == "统一公布" && sameMatter && scope && onRecord == some true
theorem rule_c27d52a2c860_24 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c27d52a2c860_24 who act same scope status = true ↔ who = "省人民政府卫生健康主管部门" ∧ act = "统一公布" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c27d52a2c860_24, and_assoc]
example : check_c27d52a2c860_24 "省人民政府卫生健康主管部门" "统一公布" true true (some true) = true := by decide
example : check_c27d52a2c860_24 "省人民政府卫生健康主管部门" "统一公布" true true (some false) = false := by decide
example : check_c27d52a2c860_24 "省人民政府卫生健康主管部门" "统一公布" true true none = false := by decide
example : check_c27d52a2c860_24 "另一机关" "统一公布" true true (some true) = false := by decide
example : check_c27d52a2c860_24 "省人民政府卫生健康主管部门" "另一环节" true true (some true) = false := by decide

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第七条（节选）　县级以上人民政府设立
机关与会议行为对应
-/
def check_87c4c658a4ee_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_87c4c658a4ee_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_87c4c658a4ee_7 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_87c4c658a4ee_7, and_assoc]
example : check_87c4c658a4ee_7 "县级以上人民政府" "设立" true true (some true) = true := by decide
example : check_87c4c658a4ee_7 "县级以上人民政府" "设立" true true (some false) = false := by decide
example : check_87c4c658a4ee_7 "县级以上人民政府" "设立" true true none = false := by decide
example : check_87c4c658a4ee_7 "另一机关" "设立" true true (some true) = false := by decide
example : check_87c4c658a4ee_7 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
