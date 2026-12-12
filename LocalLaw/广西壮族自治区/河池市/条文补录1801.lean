import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第十九条（节选）　市、县（区）人民政府应当结合实际，支持和鼓励非物质文化遗产保护性利用，
结合特定情况办理
-/
def check_7554250bfca3_19 : Rule := ⟨"市、县（区）人民政府", .consider, "结合实际", "支持和鼓励非物质文化遗产保护性利用"⟩
theorem rule_7554250bfca3_19 (e : Evidence) :
    review check_7554250bfca3_19 e = .missing ↔ gap check_7554250bfca3_19 e :=
  gap_iff check_7554250bfca3_19 e
example : tests check_7554250bfca3_19 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
