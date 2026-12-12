import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第五条（节选）　市人民政府应当按照谁产生谁付费和差别化收费的原则，完善生活垃圾处理收费制度，
依明示要求办理
-/
def check_2c29fa8beeac_5 : Rule := ⟨"市人民政府", .instruction, "按照谁产生谁付费和差别化收费的原则", "完善生活垃圾处理收费制度"⟩
theorem rule_2c29fa8beeac_5 (e : Evidence) :
    review check_2c29fa8beeac_5 e = .missing ↔ gap check_2c29fa8beeac_5 e :=
  gap_iff check_2c29fa8beeac_5 e
example : tests check_2c29fa8beeac_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第七条（节选）　专项规划应当结合生活垃圾产生量预测和成分特点，统筹生活垃圾处理流量、流向，
结合特定情况办理
-/
def check_2c29fa8beeac_7 : Rule := ⟨"专项规划", .consider, "结合生活垃圾产生量预测和成分特点", "统筹生活垃圾处理流量、流向"⟩
theorem rule_2c29fa8beeac_7 (e : Evidence) :
    review check_2c29fa8beeac_7 e = .missing ↔ gap check_2c29fa8beeac_7 e :=
  gap_iff check_2c29fa8beeac_7 e
example : tests check_2c29fa8beeac_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
