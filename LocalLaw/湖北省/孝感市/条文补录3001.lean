import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第三十九条（节选）　分期建设计划应当包括分期建设的批次、用地范围、建设规模和配套设施等内容，
明确事项核对
-/
def check_1e8de67a4b4a_39 : Rule := ⟨"分期建设计划", .specify, none, "包括", "分期建设的批次、用地范围、建设规模和配套设施等内容", []⟩
theorem rule_1e8de67a4b4a_39 (e : Evidence) :
    review check_1e8de67a4b4a_39 e = .unmet ↔ deficient check_1e8de67a4b4a_39 e :=
  gap_iff check_1e8de67a4b4a_39 e
example : tests check_1e8de67a4b4a_39 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
