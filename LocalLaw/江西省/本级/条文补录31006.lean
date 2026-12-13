import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十五条（节选）　未经水行政主管部门批准
未经批准等前提的核验
-/
def check_b5d1a5ca8b9e_15 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "水行政主管部门" && phase == "批准" && sameMatter && scope && onRecord == some false
theorem rule_b5d1a5ca8b9e_15 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_b5d1a5ca8b9e_15 who act same scope status = true ↔ who = "水行政主管部门" ∧ act = "批准" ∧
      same = true ∧ scope = true ∧ status = some false := by
  simp [check_b5d1a5ca8b9e_15, and_assoc]
example : check_b5d1a5ca8b9e_15 "水行政主管部门" "批准" true true (some false) = true := by decide
example : check_b5d1a5ca8b9e_15 "水行政主管部门" "批准" true true (some true) = false := by decide
example : check_b5d1a5ca8b9e_15 "水行政主管部门" "批准" true true none = false := by decide
example : check_b5d1a5ca8b9e_15 "另一机关" "批准" true true (some false) = false := by decide
example : check_b5d1a5ca8b9e_15 "水行政主管部门" "另一环节" true true (some false) = false := by decide

end LocalLaw.Supplement
