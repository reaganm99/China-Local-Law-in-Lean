import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第十六条（节选）　基本养老服务清单应当包含上级人民政府基本养老服务清单事项，
明确事项核对
-/
def check_31f37b2dcf2a_16 : Rule := ⟨"基本养老服务清单", .specify, none, "包含", "上级人民政府基本养老服务清单事项", []⟩
theorem rule_31f37b2dcf2a_16 (e : Evidence) :
    review check_31f37b2dcf2a_16 e = .unmet ↔ deficient check_31f37b2dcf2a_16 e :=
  gap_iff check_31f37b2dcf2a_16 e
example : tests check_31f37b2dcf2a_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
