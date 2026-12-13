import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《玉树藏族自治州无废城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8
原文节选
第二十四条（节选）　各有关部门应当按照职责分工，做好行业指导和评价工作。
依明示要求办理
-/
def check_6fea64d53765_24 : Rule := ⟨"各有关部门", .instruction, "按照职责分工", "做好行业指导和评价工作"⟩
theorem rule_6fea64d53765_24 (e : Evidence) :
    review check_6fea64d53765_24 e = .missing ↔ gap check_6fea64d53765_24 e :=
  gap_iff check_6fea64d53765_24 e
example : tests check_6fea64d53765_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
