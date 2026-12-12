import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第二十二条（节选）　保护管理机构应当按照左江花山岩画文化景观保护要求，合理确定左江花山岩画文化景观保护区域游客容量和旅游设施规模，
依明示要求办理
-/
def check_99fabc6ed951_22 : Rule := ⟨"保护管理机构", .instruction, "按照左江花山岩画文化景观保护要求", "合理确定左江花山岩画文化景观保护区域游客容量和旅游设施规模"⟩
theorem rule_99fabc6ed951_22 (e : Evidence) :
    review check_99fabc6ed951_22 e = .missing ↔ gap check_99fabc6ed951_22 e :=
  gap_iff check_99fabc6ed951_22 e
example : tests check_99fabc6ed951_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
