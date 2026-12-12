import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第三十四条（节选）　常务委员会会议第一次审议地方性法规案，全体会议听取提案人的说明和有关委员会的审议意见的报告，有关委员会应当提供法规草案建议修改稿。
文书及材料核对
-/
def check_c0867edde735_34 : Rule := ⟨"常务委员会会议第一次审议地方性法规案，全体会议听取提案人的说明和有关委员会的审议意见的报告，有关委员会", .submit, none, "提供", "法规草案建议修改稿", []⟩
theorem rule_c0867edde735_34 (e : Evidence) :
    review check_c0867edde735_34 e = .unmet ↔ deficient check_c0867edde735_34 e :=
  gap_iff check_c0867edde735_34 e
example : tests check_c0867edde735_34 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
