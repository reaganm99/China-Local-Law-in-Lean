import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第二十七条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_0ce8f41ab7e1_27 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_0ce8f41ab7e1_27 (e : Evidence) :
    review check_0ce8f41ab7e1_27 e = .missing ↔ gap check_0ce8f41ab7e1_27 e :=
  gap_iff check_0ce8f41ab7e1_27 e
example : tests check_0ce8f41ab7e1_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第十五条（节选）　市场开办者应当按照减量化、资源化和无害化要求，建设垃圾分类收集设施。
依明示要求办理
-/
def check_28c996611771_15 : Rule := ⟨"市场开办者", .instruction, "按照减量化、资源化和无害化要求", "建设垃圾分类收集设施"⟩
theorem rule_28c996611771_15 (e : Evidence) :
    review check_28c996611771_15 e = .missing ↔ gap check_28c996611771_15 e :=
  gap_iff check_28c996611771_15 e
example : tests check_28c996611771_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《内江市石窟石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47
原文节选
第十六条（节选）　市、县（市、区）人民政府文物主管部门应当根据保护需要，组织开展石窟石刻保护范围内生态环境信息采集、整理和保存工作，
根据实际情况办理
-/
def check_6023f0a55c06_16 : Rule := ⟨"市、县（市、区）人民政府文物主管部门", .circumstance, "根据保护需要", "组织开展石窟石刻保护范围内生态环境信息采集、整理和保存工作"⟩
theorem rule_6023f0a55c06_16 (e : Evidence) :
    review check_6023f0a55c06_16 e = .missing ↔ gap check_6023f0a55c06_16 e :=
  gap_iff check_6023f0a55c06_16 e
example : tests check_6023f0a55c06_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
