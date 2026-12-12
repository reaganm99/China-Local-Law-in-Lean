import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第四十四条（节选）　公告应当载明制定机关、批准机关，
明示记载内容核对
-/
def check_ea03e2b1a720_44 : Rule := ⟨"公告", .record, none, "载明", "制定机关", ["批准机关"]⟩
theorem rule_ea03e2b1a720_44 (e : Evidence) :
    review check_ea03e2b1a720_44 e = .unmet ↔ deficient check_ea03e2b1a720_44 e :=
  gap_iff check_ea03e2b1a720_44 e
example : tests check_ea03e2b1a720_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
