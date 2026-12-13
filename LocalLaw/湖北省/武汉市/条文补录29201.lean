import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十二条（节选）　经主席团通过
经指定机关办理的程序前提
-/
def check_17f5b6d06518_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "通过" && sameMatter && scope && onRecord == some true
theorem rule_17f5b6d06518_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_17f5b6d06518_12 who act same scope status = true ↔ who = "主席团" ∧ act = "通过" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_17f5b6d06518_12, and_assoc]
example : check_17f5b6d06518_12 "主席团" "通过" true true (some true) = true := by decide
example : check_17f5b6d06518_12 "主席团" "通过" true true (some false) = false := by decide
example : check_17f5b6d06518_12 "主席团" "通过" true true none = false := by decide
example : check_17f5b6d06518_12 "另一机关" "通过" true true (some true) = false := by decide
example : check_17f5b6d06518_12 "主席团" "另一环节" true true (some true) = false := by decide

/- 《武汉市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128057bb8471f
原文节选
第十六条（节选）　市、区人民代表大会常务委员会听取和审议
机关与会议行为对应
-/
def check_2017ff9a155f_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市、区人民代表大会常务委员会" && phase == "听取和审议" && sameMatter && scope && onRecord == some true
theorem rule_2017ff9a155f_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2017ff9a155f_16 who act same scope status = true ↔ who = "市、区人民代表大会常务委员会" ∧ act = "听取和审议" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2017ff9a155f_16, and_assoc]
example : check_2017ff9a155f_16 "市、区人民代表大会常务委员会" "听取和审议" true true (some true) = true := by decide
example : check_2017ff9a155f_16 "市、区人民代表大会常务委员会" "听取和审议" true true (some false) = false := by decide
example : check_2017ff9a155f_16 "市、区人民代表大会常务委员会" "听取和审议" true true none = false := by decide
example : check_2017ff9a155f_16 "另一机关" "听取和审议" true true (some true) = false := by decide
example : check_2017ff9a155f_16 "市、区人民代表大会常务委员会" "另一环节" true true (some true) = false := by decide

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第八条（节选）　向工商行政管理部门申请
向特定机关报告或申请
-/
def check_22888001b60e_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "工商行政管理部门" && phase == "申请" && sameMatter && scope && onRecord == some true
theorem rule_22888001b60e_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_22888001b60e_8 who act same scope status = true ↔ who = "工商行政管理部门" ∧ act = "申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_22888001b60e_8, and_assoc]
example : check_22888001b60e_8 "工商行政管理部门" "申请" true true (some true) = true := by decide
example : check_22888001b60e_8 "工商行政管理部门" "申请" true true (some false) = false := by decide
example : check_22888001b60e_8 "工商行政管理部门" "申请" true true none = false := by decide
example : check_22888001b60e_8 "另一机关" "申请" true true (some true) = false := by decide
example : check_22888001b60e_8 "工商行政管理部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
