import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第二十八条（节选）　学校、幼儿园、托儿所应当明确一名负责人分管未成年人安全和保护工作。
明确事项核对
-/
def check_a2efe1393b67_28 : Rule := ⟨"学校、幼儿园、托儿所", .specify, none, "明确", "一名负责人分管未成年人安全和保护工作", []⟩
theorem rule_a2efe1393b67_28 (e : Evidence) :
    review check_a2efe1393b67_28 e = .unmet ↔ deficient check_a2efe1393b67_28 e :=
  gap_iff check_a2efe1393b67_28 e
example : tests check_a2efe1393b67_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
