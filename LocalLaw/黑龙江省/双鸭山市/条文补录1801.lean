import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第八条（节选）　新建、改建、扩建建设工程，应当按照配套建设指标、设计规范、建设标准和程序，配套建设停车设施。
依明示要求办理
-/
def check_f8e95ad0b481_8 : Rule := ⟨"新建、改建、扩建建设工程，", .instruction, "按照配套建设指标、设计规范、建设标准和程序", "配套建设停车设施"⟩
theorem rule_f8e95ad0b481_8 (e : Evidence) :
    review check_f8e95ad0b481_8 e = .missing ↔ gap check_f8e95ad0b481_8 e :=
  gap_iff check_f8e95ad0b481_8 e
example : tests check_f8e95ad0b481_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
