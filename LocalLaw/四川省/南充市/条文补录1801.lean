import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第三十二条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_d463517bf8b4_32 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_d463517bf8b4_32 (e : Evidence) :
    review check_d463517bf8b4_32 e = .missing ↔ gap check_d463517bf8b4_32 e :=
  gap_iff check_d463517bf8b4_32 e
example : tests check_d463517bf8b4_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第二十八条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_8d200477b451_28 : Rule := ⟨"工会、共青团、妇联等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_8d200477b451_28 (e : Evidence) :
    review check_8d200477b451_28 e = .missing ↔ gap check_8d200477b451_28 e :=
  gap_iff check_8d200477b451_28 e
example : tests check_8d200477b451_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
