import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第五十八条（节选）　地方性法规标题的题注应当载明制定机关、通过日期、批准机关和批准日期。
明示记载内容核对
-/
def check_8cc1596624e5_58 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期、批准机关和批准日期", []⟩
theorem rule_8cc1596624e5_58 (e : Evidence) :
    review check_8cc1596624e5_58 e = .unmet ↔ deficient check_8cc1596624e5_58 e :=
  gap_iff check_8cc1596624e5_58 e
example : tests check_8cc1596624e5_58 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
