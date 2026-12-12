import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第十四条（节选）　乡村建设规划许可应当明确建设地块位置、用地范围、建筑面积、建筑高度、建筑立面、建筑安全要求等内容。
明确事项核对
-/
def check_772b33a82ed0_14 : Rule := ⟨"乡村建设规划许可", .specify, none, "明确", "建设地块位置、用地范围、建筑面积、建筑高度、建筑立面、建筑安全要求等内容", []⟩
theorem rule_772b33a82ed0_14 (e : Evidence) :
    review check_772b33a82ed0_14 e = .unmet ↔ deficient check_772b33a82ed0_14 e :=
  gap_iff check_772b33a82ed0_14 e
example : tests check_772b33a82ed0_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
