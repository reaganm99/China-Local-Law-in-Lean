import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
原文节选
第二十条（节选）　建设单位应当按照山体保护复绿治理相关要求，落实复绿治理责任。
依明示要求办理
-/
def check_aa4f062b9e25_20 : Rule := ⟨"建设单位", .instruction, "按照山体保护复绿治理相关要求", "落实复绿治理责任"⟩
theorem rule_aa4f062b9e25_20 (e : Evidence) :
    review check_aa4f062b9e25_20 e = .missing ↔ gap check_aa4f062b9e25_20 e :=
  gap_iff check_aa4f062b9e25_20 e
example : tests check_aa4f062b9e25_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
原文节选
第十二条（节选）　乡级人民政府应当按照因地制宜、节约用地、有利生产的原则，组织编制梵净山内的村寨规划，
依明示要求办理
-/
def check_8ecb6571db9f_12 : Rule := ⟨"乡级人民政府", .instruction, "按照因地制宜、节约用地、有利生产的原则", "组织编制梵净山内的村寨规划"⟩
theorem rule_8ecb6571db9f_12 (e : Evidence) :
    review check_8ecb6571db9f_12 e = .missing ↔ gap check_8ecb6571db9f_12 e :=
  gap_iff check_8ecb6571db9f_12 e
example : tests check_8ecb6571db9f_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
