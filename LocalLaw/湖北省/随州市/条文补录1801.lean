import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当根据城乡污水收集与处理专项规划，加强污水集中处理设施及配套管网建设和改造，
依明示要求办理
-/
def check_df40b98d88bb_31 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据城乡污水收集与处理专项规划", "加强污水集中处理设施及配套管网建设和改造"⟩
theorem rule_df40b98d88bb_31 (e : Evidence) :
    review check_df40b98d88bb_31 e = .missing ↔ gap check_df40b98d88bb_31 e :=
  gap_iff check_df40b98d88bb_31 e
example : tests check_df40b98d88bb_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
