import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第十五条（节选）　在审定通过的品种依法公布的相关信息中应当包括审定意见情况，
明确事项核对
-/
def check_013ccef456ad_15 : Rule := ⟨"在审定通过的品种依法公布的相关信息中", .specify, none, "包括", "审定意见情况", []⟩
theorem rule_013ccef456ad_15 (e : Evidence) :
    review check_013ccef456ad_15 e = .unmet ↔ deficient check_013ccef456ad_15 e :=
  gap_iff check_013ccef456ad_15 e
example : tests check_013ccef456ad_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
