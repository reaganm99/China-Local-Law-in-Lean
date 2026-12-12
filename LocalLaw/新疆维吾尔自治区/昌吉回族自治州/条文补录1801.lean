import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《昌吉回族自治州全民参与公益活动条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5
原文节选
第十一条（节选）　自治州各级人民政府应当根据季节特点、社会需求、中心工作和阶段性工作需要，设置主题，
根据实际情况办理
-/
def check_503b1aa3c4d5_11 : Rule := ⟨"自治州各级人民政府", .circumstance, "根据季节特点、社会需求、中心工作和阶段性工作需要", "设置主题"⟩
theorem rule_503b1aa3c4d5_11 (e : Evidence) :
    review check_503b1aa3c4d5_11 e = .missing ↔ gap check_503b1aa3c4d5_11 e :=
  gap_iff check_503b1aa3c4d5_11 e
example : tests check_503b1aa3c4d5_11 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
