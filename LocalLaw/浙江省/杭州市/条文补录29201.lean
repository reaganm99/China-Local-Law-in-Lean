import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第二十一条（节选）　向相关主管部门报告
向特定机关报告或申请
-/
def check_1173fc86e5ae_21 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "相关主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_1173fc86e5ae_21 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_1173fc86e5ae_21 who act same scope status = true ↔ who = "相关主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_1173fc86e5ae_21, and_assoc]
example : check_1173fc86e5ae_21 "相关主管部门" "报告" true true (some true) = true := by decide
example : check_1173fc86e5ae_21 "相关主管部门" "报告" true true (some false) = false := by decide
example : check_1173fc86e5ae_21 "相关主管部门" "报告" true true none = false := by decide
example : check_1173fc86e5ae_21 "另一机关" "报告" true true (some true) = false := by decide
example : check_1173fc86e5ae_21 "相关主管部门" "另一环节" true true (some true) = false := by decide

/- 《杭州市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd566c3e5d
原文节选
第九条（节选）　报区、县（市）人民政府批准
报请办理环节与受文机关
-/
def check_77609b694217_9 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "区、县（市）人民政府" && phase == "报送批准" && sameMatter && scope && onRecord == some true
theorem rule_77609b694217_9 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_77609b694217_9 who act same scope status = true ↔ who = "区、县（市）人民政府" ∧ act = "报送批准" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_77609b694217_9, and_assoc]
example : check_77609b694217_9 "区、县（市）人民政府" "报送批准" true true (some true) = true := by decide
example : check_77609b694217_9 "区、县（市）人民政府" "报送批准" true true (some false) = false := by decide
example : check_77609b694217_9 "区、县（市）人民政府" "报送批准" true true none = false := by decide
example : check_77609b694217_9 "另一机关" "报送批准" true true (some true) = false := by decide
example : check_77609b694217_9 "区、县（市）人民政府" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
