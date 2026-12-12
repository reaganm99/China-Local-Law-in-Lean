import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十一条（节选）　起草地方性法规草案应当明确起草工作责任，
明确事项核对
-/
def check_64a97f9c26ef_51 : Rule := ⟨"起草地方性法规草案", .specify, none, "明确", "起草工作责任", []⟩
theorem rule_64a97f9c26ef_51 (e : Evidence) :
    review check_64a97f9c26ef_51 e = .unmet ↔ deficient check_64a97f9c26ef_51 e :=
  gap_iff check_64a97f9c26ef_51 e
example : tests check_64a97f9c26ef_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第五十三条（节选）　地方性法规标题的题注应当载明制定机关、通过日期和批准机关、批准日期。
明示记载内容核对
-/
def check_64a97f9c26ef_53 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期和批准机关、批准日期", []⟩
theorem rule_64a97f9c26ef_53 (e : Evidence) :
    review check_64a97f9c26ef_53 e = .unmet ↔ deficient check_64a97f9c26ef_53 e :=
  gap_iff check_64a97f9c26ef_53 e
example : tests check_64a97f9c26ef_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
原文节选
第九条（节选）　年度地质灾害预防和治理方案应当标明辖区内主要灾害点的分布，
明示记载内容核对
-/
def check_90613f378254_9 : Rule := ⟨"年度地质灾害预防和治理方案", .record, none, "标明", "辖区内主要灾害点的分布", []⟩
theorem rule_90613f378254_9 (e : Evidence) :
    review check_90613f378254_9 e = .unmet ↔ deficient check_90613f378254_9 e :=
  gap_iff check_90613f378254_9 e
example : tests check_90613f378254_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
