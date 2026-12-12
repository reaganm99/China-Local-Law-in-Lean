import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第九条（节选）　市、县（区）人民政府应当按照水土保持规划，采取封育保护、自然修复等措施，
依明示要求办理
-/
def check_0c516cd0c8c6_9 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照水土保持规划", "采取封育保护、自然修复等措施"⟩
theorem rule_0c516cd0c8c6_9 (e : Evidence) :
    review check_0c516cd0c8c6_9 e = .missing ↔ gap check_0c516cd0c8c6_9 e :=
  gap_iff check_0c516cd0c8c6_9 e
example : tests check_0c516cd0c8c6_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
