import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第十九条（节选）　经市人民政府同意
经指定机关办理的程序前提
-/
def check_61f5ef844891_19 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民政府" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_61f5ef844891_19 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_61f5ef844891_19 who act same scope status = true ↔ who = "市人民政府" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_61f5ef844891_19, and_assoc]
example : check_61f5ef844891_19 "市人民政府" "同意" true true (some true) = true := by decide
example : check_61f5ef844891_19 "市人民政府" "同意" true true (some false) = false := by decide
example : check_61f5ef844891_19 "市人民政府" "同意" true true none = false := by decide
example : check_61f5ef844891_19 "另一机关" "同意" true true (some true) = false := by decide
example : check_61f5ef844891_19 "市人民政府" "另一环节" true true (some true) = false := by decide

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第二十一条（节选）　经市文物行政部门同意
经指定机关办理的程序前提
-/
def check_61f5ef844891_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市文物行政部门" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_61f5ef844891_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_61f5ef844891_21 who act same scope status = true ↔ who = "市文物行政部门" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_61f5ef844891_21, and_assoc]
example : check_61f5ef844891_21 "市文物行政部门" "同意" true true (some true) = true := by decide
example : check_61f5ef844891_21 "市文物行政部门" "同意" true true (some false) = false := by decide
example : check_61f5ef844891_21 "市文物行政部门" "同意" true true none = false := by decide
example : check_61f5ef844891_21 "另一机关" "同意" true true (some true) = false := by decide
example : check_61f5ef844891_21 "市文物行政部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
