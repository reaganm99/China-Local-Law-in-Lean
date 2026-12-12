import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第四十九条（节选）　公布的地方性法规应当标明该地方性法规的制定机关、批准机关和通过、批准及施行日期。
明示记载内容核对
-/
def check_0250b44c6cf1_49 : Rule := ⟨"公布的地方性法规", .record, none, "标明", "该地方性法规的制定机关、批准机关和通过、批准及施行日期", []⟩
theorem rule_0250b44c6cf1_49 (e : Evidence) :
    review check_0250b44c6cf1_49 e = .unmet ↔ deficient check_0250b44c6cf1_49 e :=
  gap_iff check_0250b44c6cf1_49 e
example : tests check_0250b44c6cf1_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
