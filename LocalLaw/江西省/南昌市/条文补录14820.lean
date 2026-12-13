import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第十七条（节选）　工程建设项目的基本建设投资中应当包括2%至3%的配套绿化建设资金。
明确事项核对
-/
def check_a6ecceefda9d_17 : Rule := ⟨"工程建设项目的基本建设投资中", .specify, none, "包括", "2%至3%的配套绿化建设资金", []⟩
theorem rule_a6ecceefda9d_17 (e : Evidence) :
    review check_a6ecceefda9d_17 e = .unmet ↔ deficient check_a6ecceefda9d_17 e :=
  gap_iff check_a6ecceefda9d_17 e
example : tests check_a6ecceefda9d_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
