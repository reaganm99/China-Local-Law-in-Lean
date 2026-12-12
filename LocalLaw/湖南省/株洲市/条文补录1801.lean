import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第十二条（节选）　畜禽养殖户应当根据养殖规模和污染防治要求，建设相应的畜禽粪便、污水和雨水分流设施，
依明示要求办理
-/
def check_824367abfa9d_12 : Rule := ⟨"畜禽养殖户", .instruction, "根据养殖规模和污染防治要求", "建设相应的畜禽粪便、污水和雨水分流设施"⟩
theorem rule_824367abfa9d_12 (e : Evidence) :
    review check_824367abfa9d_12 e = .missing ↔ gap check_824367abfa9d_12 e :=
  gap_iff check_824367abfa9d_12 e
example : tests check_824367abfa9d_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
