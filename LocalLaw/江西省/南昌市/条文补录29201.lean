import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十八条（节选）　市人民代表大会会议选举
机关与会议行为对应
-/
def check_04048ecbfdd0_38 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "市人民代表大会" && phase == "会议选举" && sameMatter && scope && onRecord == some true
theorem rule_04048ecbfdd0_38 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_04048ecbfdd0_38 who act same scope status = true ↔ who = "市人民代表大会" ∧ act = "会议选举" ∧
      same = true ∧ scope = true ∧ status = some true := by
  simp [check_04048ecbfdd0_38, and_assoc]
example : check_04048ecbfdd0_38 "市人民代表大会" "会议选举" true true (some true) = true := by decide
example : check_04048ecbfdd0_38 "市人民代表大会" "会议选举" true true (some false) = false := by decide
example : check_04048ecbfdd0_38 "市人民代表大会" "会议选举" true true none = false := by decide
example : check_04048ecbfdd0_38 "另一机关" "会议选举" true true (some true) = false := by decide
example : check_04048ecbfdd0_38 "市人民代表大会" "另一环节" true true (some true) = false := by decide

end LocalLaw.Supplement
