import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第七条（节选）　编制绿心规划应当依据莆田市国土空间总体规划，坚持山、水、林、田、湖、草、湿地系统治理和城乡协调建设的原则，
依明示要求办理
-/
def check_f705b891eeef_7 : Rule := ⟨"编制绿心规划", .instruction, "依据莆田市国土空间总体规划", "坚持山、水、林、田、湖、草、湿地系统治理和城乡协调建设的原则"⟩
theorem rule_f705b891eeef_7 (e : Evidence) :
    review check_f705b891eeef_7 e = .missing ↔ gap check_f705b891eeef_7 e :=
  gap_iff check_f705b891eeef_7 e
example : tests check_f705b891eeef_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第十条（节选）　河湖林田长制成员单位应当按照谁主管谁监管、谁审批谁监管的原则，加强日常监管和协同配合，
依明示要求办理
-/
def check_684c6c0030a3_10 : Rule := ⟨"河湖林田长制成员单位", .instruction, "按照谁主管谁监管、谁审批谁监管的原则", "加强日常监管和协同配合"⟩
theorem rule_684c6c0030a3_10 (e : Evidence) :
    review check_684c6c0030a3_10 e = .missing ↔ gap check_684c6c0030a3_10 e :=
  gap_iff check_684c6c0030a3_10 e
example : tests check_684c6c0030a3_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
