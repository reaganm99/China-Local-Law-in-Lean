import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十条（节选）　向设区的市级、县级人民政府和省人民政府文物行政主管部门报告
向特定机关报告或申请
-/
def check_1a48c0d79d73_20 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "设区的市级、县级人民政府和省人民政府文物行政主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_1a48c0d79d73_20 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1a48c0d79d73_20 who act same scope status = true ↔ who = "设区的市级、县级人民政府和省人民政府文物行政主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1a48c0d79d73_20, and_assoc]
example : check_1a48c0d79d73_20 "设区的市级、县级人民政府和省人民政府文物行政主管部门" "报告" true true (some true) = true := by decide
example : check_1a48c0d79d73_20 "设区的市级、县级人民政府和省人民政府文物行政主管部门" "报告" true true (some false) = false := by decide
example : check_1a48c0d79d73_20 "设区的市级、县级人民政府和省人民政府文物行政主管部门" "报告" true true none = false := by decide
example : check_1a48c0d79d73_20 "另一机关" "报告" true true (some true) = false := by decide
example : check_1a48c0d79d73_20 "设区的市级、县级人民政府和省人民政府文物行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十一条（节选）　主席团决定
机关与会议行为对应
-/
def check_5c39907991c8_31 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "主席团" && phase == "决定" && sameMatter && scope && onRecord == some true
theorem rule_5c39907991c8_31 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_5c39907991c8_31 who act same scope status = true ↔ who = "主席团" ∧ act = "决定" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_5c39907991c8_31, and_assoc]
example : check_5c39907991c8_31 "主席团" "决定" true true (some true) = true := by decide
example : check_5c39907991c8_31 "主席团" "决定" true true (some false) = false := by decide
example : check_5c39907991c8_31 "主席团" "决定" true true none = false := by decide
example : check_5c39907991c8_31 "另一机关" "决定" true true (some true) = false := by decide
example : check_5c39907991c8_31 "主席团" "另一环节" true true (some true) = false := by decide

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第九条（节选）　县级以上人民政府批准
机关与会议行为对应
-/
def check_e799d3fb3980_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上人民政府" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_e799d3fb3980_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_e799d3fb3980_9 who act same scope status = true ↔ who = "县级以上人民政府" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_e799d3fb3980_9, and_assoc]
example : check_e799d3fb3980_9 "县级以上人民政府" "批准" true true (some true) = true := by decide
example : check_e799d3fb3980_9 "县级以上人民政府" "批准" true true (some false) = false := by decide
example : check_e799d3fb3980_9 "县级以上人民政府" "批准" true true none = false := by decide
example : check_e799d3fb3980_9 "另一机关" "批准" true true (some true) = false := by decide
example : check_e799d3fb3980_9 "县级以上人民政府" "另一环节" true true (some true) = false := by decide

/- 《福建省招收台湾学生若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287119122f2f
原文节选
第七条（节选）　经县级以上教育行政主管部门批准
经指定机关办理的程序前提
-/
def check_51b8f05c8d4d_7 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "县级以上教育行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some true
theorem rule_51b8f05c8d4d_7 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_51b8f05c8d4d_7 who act same scope status = true ↔ who = "县级以上教育行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_51b8f05c8d4d_7, and_assoc]
example : check_51b8f05c8d4d_7 "县级以上教育行政主管部门" "批准" true true (some true) = true := by decide
example : check_51b8f05c8d4d_7 "县级以上教育行政主管部门" "批准" true true (some false) = false := by decide
example : check_51b8f05c8d4d_7 "县级以上教育行政主管部门" "批准" true true none = false := by decide
example : check_51b8f05c8d4d_7 "另一机关" "批准" true true (some true) = false := by decide
example : check_51b8f05c8d4d_7 "县级以上教育行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第八条（节选）　地方各级人民政府建立
机关与会议行为对应
-/
def check_573f0acfc483_8 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "地方各级人民政府" && phase == "建立" && sameMatter && scope && onRecord == some true
theorem rule_573f0acfc483_8 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_573f0acfc483_8 who act same scope status = true ↔ who = "地方各级人民政府" ∧ act = "建立" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_573f0acfc483_8, and_assoc]
example : check_573f0acfc483_8 "地方各级人民政府" "建立" true true (some true) = true := by decide
example : check_573f0acfc483_8 "地方各级人民政府" "建立" true true (some false) = false := by decide
example : check_573f0acfc483_8 "地方各级人民政府" "建立" true true none = false := by decide
example : check_573f0acfc483_8 "另一机关" "建立" true true (some true) = false := by decide
example : check_573f0acfc483_8 "地方各级人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
