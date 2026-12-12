import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四十五条（节选）　公告应当注明制定机关、通过时间、批准机关、批准时间和施行日期。
明示记载内容核对
-/
def check_1a654801c6bd_45 : Rule := ⟨"公告", .record, none, "注明", "制定机关、通过时间、批准机关、批准时间和施行日期", []⟩
theorem rule_1a654801c6bd_45 (e : Evidence) :
    review check_1a654801c6bd_45 e = .unmet ↔ deficient check_1a654801c6bd_45 e :=
  gap_iff check_1a654801c6bd_45 e
example : tests check_1a654801c6bd_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
