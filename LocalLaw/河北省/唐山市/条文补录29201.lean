import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十八条（节选）　经市文化行政管理部门审核同意
经指定机关办理的程序前提
-/
def check_c63d367dcba8_18 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市文化行政管理部门" && phase == "审核同意" && sameMatter && scope && onRecord == some true
theorem rule_c63d367dcba8_18 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_c63d367dcba8_18 who act same scope status = true ↔ who = "市文化行政管理部门" ∧ act = "审核同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_c63d367dcba8_18, and_assoc]
example : check_c63d367dcba8_18 "市文化行政管理部门" "审核同意" true true (some true) = true := by decide
example : check_c63d367dcba8_18 "市文化行政管理部门" "审核同意" true true (some false) = false := by decide
example : check_c63d367dcba8_18 "市文化行政管理部门" "审核同意" true true none = false := by decide
example : check_c63d367dcba8_18 "另一机关" "审核同意" true true (some true) = false := by decide
example : check_c63d367dcba8_18 "市文化行政管理部门" "另一环节" true true (some true) = false := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十三条（节选）　报国务院、省人民政府地震工作主管部门备案
报请办理环节与受文机关
-/
def check_514c960d3cd1_33 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "国务院、省人民政府地震工作主管部门" && phase == "报送备案" && sameMatter && scope && onRecord == some true
theorem rule_514c960d3cd1_33 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_514c960d3cd1_33 who act same scope status = true ↔ who = "国务院、省人民政府地震工作主管部门" ∧ act = "报送备案" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_514c960d3cd1_33, and_assoc]
example : check_514c960d3cd1_33 "国务院、省人民政府地震工作主管部门" "报送备案" true true (some true) = true := by decide
example : check_514c960d3cd1_33 "国务院、省人民政府地震工作主管部门" "报送备案" true true (some false) = false := by decide
example : check_514c960d3cd1_33 "国务院、省人民政府地震工作主管部门" "报送备案" true true none = false := by decide
example : check_514c960d3cd1_33 "另一机关" "报送备案" true true (some true) = false := by decide
example : check_514c960d3cd1_33 "国务院、省人民政府地震工作主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
