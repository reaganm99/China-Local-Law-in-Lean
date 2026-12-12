import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十八条（节选）　市、县（区）人民政府应当按照有关规定，制定信用服务业发展规划和产业发展政策，
依明示要求办理
-/
def check_409d5a319aa2_48 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照有关规定", "制定信用服务业发展规划和产业发展政策"⟩
theorem rule_409d5a319aa2_48 (e : Evidence) :
    review check_409d5a319aa2_48 e = .missing ↔ gap check_409d5a319aa2_48 e :=
  gap_iff check_409d5a319aa2_48 e
example : tests check_409d5a319aa2_48 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
