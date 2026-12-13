import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十九条（节选）　向市园林行政主管部门备案
向特定机关报告或申请
-/
def check_22daefde6d10_39 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市园林行政主管部门" && phase == "备案" && sameMatter && scope && onRecord == some true
theorem rule_22daefde6d10_39 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_22daefde6d10_39 who act same scope status = true ↔ who = "市园林行政主管部门" ∧ act = "备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_22daefde6d10_39, and_assoc]
example : check_22daefde6d10_39 "市园林行政主管部门" "备案" true true (some true) = true := by decide
example : check_22daefde6d10_39 "市园林行政主管部门" "备案" true true (some false) = false := by decide
example : check_22daefde6d10_39 "市园林行政主管部门" "备案" true true none = false := by decide
example : check_22daefde6d10_39 "另一机关" "备案" true true (some true) = false := by decide
example : check_22daefde6d10_39 "市园林行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第四条（节选）　市、县（市、区）人民政府设立
机关与会议行为对应
-/
def check_79e935a19015_4 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市、县（市、区）人民政府" && phase == "设立" && sameMatter && scope && onRecord == some true
theorem rule_79e935a19015_4 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_79e935a19015_4 who act same scope status = true ↔ who = "市、县（市、区）人民政府" ∧ act = "设立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_79e935a19015_4, and_assoc]
example : check_79e935a19015_4 "市、县（市、区）人民政府" "设立" true true (some true) = true := by decide
example : check_79e935a19015_4 "市、县（市、区）人民政府" "设立" true true (some false) = false := by decide
example : check_79e935a19015_4 "市、县（市、区）人民政府" "设立" true true none = false := by decide
example : check_79e935a19015_4 "另一机关" "设立" true true (some true) = false := by decide
example : check_79e935a19015_4 "市、县（市、区）人民政府" "另一环节" true true (some true) = false := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十二条（节选）　向所在地县（市、区）林业主管部门提出申请
向特定机关报告或申请
-/
def check_79e935a19015_12 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "所在地县（市、区）林业主管部门" && phase == "提出申请" && sameMatter && scope && onRecord == some true
theorem rule_79e935a19015_12 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_79e935a19015_12 who act same scope status = true ↔ who = "所在地县（市、区）林业主管部门" ∧ act = "提出申请" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_79e935a19015_12, and_assoc]
example : check_79e935a19015_12 "所在地县（市、区）林业主管部门" "提出申请" true true (some true) = true := by decide
example : check_79e935a19015_12 "所在地县（市、区）林业主管部门" "提出申请" true true (some false) = false := by decide
example : check_79e935a19015_12 "所在地县（市、区）林业主管部门" "提出申请" true true none = false := by decide
example : check_79e935a19015_12 "另一机关" "提出申请" true true (some true) = false := by decide
example : check_79e935a19015_12 "所在地县（市、区）林业主管部门" "另一环节" true true (some true) = false := by decide

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十六条（节选）　经县（市、区）人民政府批准
经指定机关办理的程序前提
-/
def check_79e935a19015_16 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县（市、区）人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_79e935a19015_16 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_79e935a19015_16 who act same scope status = true ↔ who = "县（市、区）人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_79e935a19015_16, and_assoc]
example : check_79e935a19015_16 "县（市、区）人民政府" "批准" true true (some true) = true := by decide
example : check_79e935a19015_16 "县（市、区）人民政府" "批准" true true (some false) = false := by decide
example : check_79e935a19015_16 "县（市、区）人民政府" "批准" true true none = false := by decide
example : check_79e935a19015_16 "另一机关" "批准" true true (some true) = false := by decide
example : check_79e935a19015_16 "县（市、区）人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
