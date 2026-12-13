import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第三十九条（节选）　由主席团提出
明示办理机关与程序步骤
-/
def check_0b5ffb63b6d9_39 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "提出" && sameMatter && scope && onRecord == some true
theorem rule_0b5ffb63b6d9_39 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0b5ffb63b6d9_39 who act same scope status = true ↔ who = "主席团" ∧ act = "提出" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0b5ffb63b6d9_39, and_assoc]
example : check_0b5ffb63b6d9_39 "主席团" "提出" true true (some true) = true := by decide
example : check_0b5ffb63b6d9_39 "主席团" "提出" true true (some false) = false := by decide
example : check_0b5ffb63b6d9_39 "主席团" "提出" true true none = false := by decide
example : check_0b5ffb63b6d9_39 "另一机关" "提出" true true (some true) = false := by decide
example : check_0b5ffb63b6d9_39 "主席团" "另一环节" true true (some true) = false := by decide

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第三十七条（节选）　向所在地市、县、自治县南繁管理机构申请
向特定机关报告或申请
-/
def check_d9e6a14006ed_37 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地市、县、自治县南繁管理机构" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_d9e6a14006ed_37 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_d9e6a14006ed_37 who act same scope status = true ↔ who = "所在地市、县、自治县南繁管理机构" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_d9e6a14006ed_37, and_assoc]
example : check_d9e6a14006ed_37 "所在地市、县、自治县南繁管理机构" "申请" true true (some true) = true := by decide
example : check_d9e6a14006ed_37 "所在地市、县、自治县南繁管理机构" "申请" true true (some false) = false := by decide
example : check_d9e6a14006ed_37 "所在地市、县、自治县南繁管理机构" "申请" true true none = false := by decide
example : check_d9e6a14006ed_37 "另一机关" "申请" true true (some true) = false := by decide
example : check_d9e6a14006ed_37 "所在地市、县、自治县南繁管理机构" "另一环节" true true (some true) = false := by decide

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第十七条（节选）　向市、县、自治县人民政府渔业行政主管部门提出申请
向特定机关报告或申请
-/
def check_0e1f08581592_17 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市、县、自治县人民政府渔业行政主管部门" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_0e1f08581592_17 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_0e1f08581592_17 who act same scope status = true ↔ who = "市、县、自治县人民政府渔业行政主管部门" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_0e1f08581592_17, and_assoc]
example : check_0e1f08581592_17 "市、县、自治县人民政府渔业行政主管部门" "提出申请" true true (some true) = true := by decide
example : check_0e1f08581592_17 "市、县、自治县人民政府渔业行政主管部门" "提出申请" true true (some false) = false := by decide
example : check_0e1f08581592_17 "市、县、自治县人民政府渔业行政主管部门" "提出申请" true true none = false := by decide
example : check_0e1f08581592_17 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_0e1f08581592_17 "市、县、自治县人民政府渔业行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第十九条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_3a76c6a7c110_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_3a76c6a7c110_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3a76c6a7c110_19 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3a76c6a7c110_19, and_assoc]
example : check_3a76c6a7c110_19 "省人民政府" "批准" true true (some true) = true := by decide
example : check_3a76c6a7c110_19 "省人民政府" "批准" true true (some false) = false := by decide
example : check_3a76c6a7c110_19 "省人民政府" "批准" true true none = false := by decide
example : check_3a76c6a7c110_19 "另一机关" "批准" true true (some true) = false := by decide
example : check_3a76c6a7c110_19 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《海南省无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e0d5fcd3f9b
原文节选
第二十三条（节选）　经省人民政府批准
经指定机关办理的程序前提
-/
def check_3a76c6a7c110_23 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "省人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_3a76c6a7c110_23 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_3a76c6a7c110_23 who act same scope status = true ↔ who = "省人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_3a76c6a7c110_23, and_assoc]
example : check_3a76c6a7c110_23 "省人民政府" "批准" true true (some true) = true := by decide
example : check_3a76c6a7c110_23 "省人民政府" "批准" true true (some false) = false := by decide
example : check_3a76c6a7c110_23 "省人民政府" "批准" true true none = false := by decide
example : check_3a76c6a7c110_23 "另一机关" "批准" true true (some true) = false := by decide
example : check_3a76c6a7c110_23 "省人民政府" "另一环节" true true (some true) = false := by decide

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第三十四条（节选）　向上级主管部门报告
向特定机关报告或申请
-/
def check_b74b4ce88ee8_34 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "上级主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_b74b4ce88ee8_34 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b74b4ce88ee8_34 who act same scope status = true ↔ who = "上级主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_b74b4ce88ee8_34, and_assoc]
example : check_b74b4ce88ee8_34 "上级主管部门" "报告" true true (some true) = true := by decide
example : check_b74b4ce88ee8_34 "上级主管部门" "报告" true true (some false) = false := by decide
example : check_b74b4ce88ee8_34 "上级主管部门" "报告" true true none = false := by decide
example : check_b74b4ce88ee8_34 "另一机关" "报告" true true (some true) = false := by decide
example : check_b74b4ce88ee8_34 "上级主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
