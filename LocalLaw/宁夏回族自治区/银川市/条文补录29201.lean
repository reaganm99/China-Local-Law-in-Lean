import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二十八条（节选）　未经公园管理机构同意
未经批准等前提的核验
-/
def check_136b1c01fea5_28 (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "公园管理机构" && phase == "同意" && sameMatter && scope && onRecord == some false
theorem rule_136b1c01fea5_28 (who act : String) (same scope : Bool) (status : Option Bool) :
    check_136b1c01fea5_28 who act same scope status = true ↔ who = "公园管理机构" ∧ act = "同意" ∧
      same = true ∧ scope = true ∧ status = some false := by
  simp [check_136b1c01fea5_28, and_assoc]
example : check_136b1c01fea5_28 "公园管理机构" "同意" true true (some false) = true := by decide
example : check_136b1c01fea5_28 "公园管理机构" "同意" true true (some true) = false := by decide
example : check_136b1c01fea5_28 "公园管理机构" "同意" true true none = false := by decide
example : check_136b1c01fea5_28 "另一机关" "同意" true true (some false) = false := by decide
example : check_136b1c01fea5_28 "公园管理机构" "另一环节" true true (some false) = false := by decide

end LocalLaw.Supplement
