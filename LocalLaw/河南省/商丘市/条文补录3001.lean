import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文节选
第九条（节选）　城区河道综合治理工程应当包括截污纳管、疏浚清淤、护岸改造、景观绿化、生态保护与治理等内容，
明确事项核对
-/
def check_dc52aa856450_9 : Rule := ⟨"城区河道综合治理工程", .specify, none, "包括", "截污纳管、疏浚清淤、护岸改造、景观绿化、生态保护与治理等内容", []⟩
theorem rule_dc52aa856450_9 (e : Evidence) :
    review check_dc52aa856450_9 e = .unmet ↔ deficient check_dc52aa856450_9 e :=
  gap_iff check_dc52aa856450_9 e
example : tests check_dc52aa856450_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
