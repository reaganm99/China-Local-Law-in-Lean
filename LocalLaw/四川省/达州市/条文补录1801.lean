import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第十三条（节选）　市、县级人民政府应当根据道路条件及实际交通需求，优先设置城市公共汽车专用车道，
根据实际情况办理
-/
def check_a1349aab887a_13 : Rule := ⟨"市、县级人民政府", .circumstance, "根据道路条件及实际交通需求", "优先设置城市公共汽车专用车道"⟩
theorem rule_a1349aab887a_13 (e : Evidence) :
    review check_a1349aab887a_13 e = .missing ↔ gap check_a1349aab887a_13 e :=
  gap_iff check_a1349aab887a_13 e
example : tests check_a1349aab887a_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
