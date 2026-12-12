import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第十条（节选）　公共汽车客运发展规划，应当包括公共汽车在公共交通方式中的构成比例，
明确事项核对
-/
def check_3ef4a50c3a1c_10 : Rule := ⟨"公共汽车客运发展规划，", .specify, none, "包括", "公共汽车在公共交通方式中的构成比例", []⟩
theorem rule_3ef4a50c3a1c_10 (e : Evidence) :
    review check_3ef4a50c3a1c_10 e = .unmet ↔ deficient check_3ef4a50c3a1c_10 e :=
  gap_iff check_3ef4a50c3a1c_10 e
example : tests check_3ef4a50c3a1c_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
