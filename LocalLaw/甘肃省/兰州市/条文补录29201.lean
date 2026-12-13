import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三十七条（节选）　经市政设施行政主管部门同意
经指定机关办理的程序前提
-/
def check_2d08586e9de8_37 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市政设施行政主管部门" && phase == "同意" && sameMatter && scope && onRecord == some true
theorem rule_2d08586e9de8_37 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2d08586e9de8_37 who act same scope status = true ↔ who = "市政设施行政主管部门" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2d08586e9de8_37, and_assoc]
example : check_2d08586e9de8_37 "市政设施行政主管部门" "同意" true true (some true) = true := by decide
example : check_2d08586e9de8_37 "市政设施行政主管部门" "同意" true true (some false) = false := by decide
example : check_2d08586e9de8_37 "市政设施行政主管部门" "同意" true true none = false := by decide
example : check_2d08586e9de8_37 "另一机关" "同意" true true (some true) = false := by decide
example : check_2d08586e9de8_37 "市政设施行政主管部门" "另一环节" true true (some true) = false := by decide

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第五十五条（节选）　向市交通运输主管部门报告
向特定机关报告或申请
-/
def check_2472ad7ec116_55 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市交通运输主管部门" && phase == "报告" && sameMatter && scope && onRecord == some true
theorem rule_2472ad7ec116_55 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_2472ad7ec116_55 who act same scope status = true ↔ who = "市交通运输主管部门" ∧ act = "报告" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_2472ad7ec116_55, and_assoc]
example : check_2472ad7ec116_55 "市交通运输主管部门" "报告" true true (some true) = true := by decide
example : check_2472ad7ec116_55 "市交通运输主管部门" "报告" true true (some false) = false := by decide
example : check_2472ad7ec116_55 "市交通运输主管部门" "报告" true true none = false := by decide
example : check_2472ad7ec116_55 "另一机关" "报告" true true (some true) = false := by decide
example : check_2472ad7ec116_55 "市交通运输主管部门" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
