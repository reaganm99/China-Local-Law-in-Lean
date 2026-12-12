import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第九条（节选）　市城市绿化主管部门和自然资源主管部门应当按照城市绿地系统规划，共同划定城市绿线，
依明示要求办理
-/
def check_bf6d1108ee5d_9 : Rule := ⟨"市城市绿化主管部门和自然资源主管部门", .instruction, "按照城市绿地系统规划", "共同划定城市绿线"⟩
theorem rule_bf6d1108ee5d_9 (e : Evidence) :
    review check_bf6d1108ee5d_9 e = .missing ↔ gap check_bf6d1108ee5d_9 e :=
  gap_iff check_bf6d1108ee5d_9 e
example : tests check_bf6d1108ee5d_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二十三条（节选）　建筑施工工地应当按照国家、自治区有关规定，采取防尘措施。
依明示要求办理
-/
def check_d3d6930a6fa9_23 : Rule := ⟨"建筑施工工地", .instruction, "按照国家、自治区有关规定", "采取防尘措施"⟩
theorem rule_d3d6930a6fa9_23 (e : Evidence) :
    review check_d3d6930a6fa9_23 e = .missing ↔ gap check_d3d6930a6fa9_23 e :=
  gap_iff check_d3d6930a6fa9_23 e
example : tests check_d3d6930a6fa9_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
