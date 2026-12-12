import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第十八条（节选）　耕地使用者应当依照有关法律、行政法规和国家有关强制性标准、国务院农业行政主管部门的规定，科学合理使用农药、肥料、农用薄膜、土壤改良剂等农业投入品。
依明示要求办理
-/
def check_c8a1bde6f8be_18 : Rule := ⟨"耕地使用者", .instruction, "依照有关法律、行政法规和国家有关强制性标准、国务院农业行政主管部门的规定", "科学合理使用农药、肥料、农用薄膜、土壤改良剂等农业投入品"⟩
theorem rule_c8a1bde6f8be_18 (e : Evidence) :
    review check_c8a1bde6f8be_18 e = .missing ↔ gap check_c8a1bde6f8be_18 e :=
  gap_iff check_c8a1bde6f8be_18 e
example : tests check_c8a1bde6f8be_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
