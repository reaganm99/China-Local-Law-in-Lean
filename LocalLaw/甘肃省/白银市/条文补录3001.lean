import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第五十一条（节选）　公布修改决定，应当同时公布根据修改决定修正后的新的地方性法规文本。
公示材料内容核对
-/
def check_e4ca6d605263_51 : Rule := ⟨"公布修改决定，", .publish, some "同时", "公布", "根据修改决定修正后的新的地方性法规文本", []⟩
theorem rule_e4ca6d605263_51 (e : Evidence) :
    review check_e4ca6d605263_51 e = .unmet ↔ deficient check_e4ca6d605263_51 e :=
  gap_iff check_e4ca6d605263_51 e
example : tests check_e4ca6d605263_51 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
