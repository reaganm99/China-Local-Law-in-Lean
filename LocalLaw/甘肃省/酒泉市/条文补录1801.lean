import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第十五条（节选）　市、县（市、区）人民政府应当根据经济社会发展和饮用水水源地保护的实际需要，制定饮用水水源保护区、保护范围调整方案，
根据实际情况办理
-/
def check_0d34ae0a35ec_15 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据经济社会发展和饮用水水源地保护的实际需要", "制定饮用水水源保护区、保护范围调整方案"⟩
theorem rule_0d34ae0a35ec_15 (e : Evidence) :
    review check_0d34ae0a35ec_15 e = .missing ↔ gap check_0d34ae0a35ec_15 e :=
  gap_iff check_0d34ae0a35ec_15 e
example : tests check_0d34ae0a35ec_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
