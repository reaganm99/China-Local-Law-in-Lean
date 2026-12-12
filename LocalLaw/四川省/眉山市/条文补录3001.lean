import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第五十六条（节选）　市人民政府报送备案的资料，应当包括备案报告、规章正式文本和说明、论证、听证等相关资料，
明确事项核对
-/
def check_6fd0924362eb_56 : Rule := ⟨"市人民政府报送备案的资料，", .specify, none, "包括", "备案报告、规章正式文本和说明、论证、听证等相关资料", []⟩
theorem rule_6fd0924362eb_56 (e : Evidence) :
    review check_6fd0924362eb_56 e = .unmet ↔ deficient check_6fd0924362eb_56 e :=
  gap_iff check_6fd0924362eb_56 e
example : tests check_6fd0924362eb_56 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
