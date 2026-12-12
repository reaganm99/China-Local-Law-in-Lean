import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第二十三条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_79f67560119f_23 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_79f67560119f_23 (e : Evidence) :
    review check_79f67560119f_23 e = .missing ↔ gap check_79f67560119f_23 e :=
  gap_iff check_79f67560119f_23 e
example : tests check_79f67560119f_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第三十八条（节选）　有关机关、组织应当根据专门委员会的要求，派人说明情况。
依明示要求办理
-/
def check_79f67560119f_38 : Rule := ⟨"有关机关、组织", .instruction, "根据专门委员会的要求", "派人说明情况"⟩
theorem rule_79f67560119f_38 (e : Evidence) :
    review check_79f67560119f_38 e = .missing ↔ gap check_79f67560119f_38 e :=
  gap_iff check_79f67560119f_38 e
example : tests check_79f67560119f_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三十八条（节选）　规划建设部门应当根据国土空间规划、控制性详细规划，审查批准和验收城乡社区生活设施建设，
依明示要求办理
-/
def check_d296dc6e4d52_38 : Rule := ⟨"规划建设部门", .instruction, "根据国土空间规划、控制性详细规划", "审查批准和验收城乡社区生活设施建设"⟩
theorem rule_d296dc6e4d52_38 (e : Evidence) :
    review check_d296dc6e4d52_38 e = .missing ↔ gap check_d296dc6e4d52_38 e :=
  gap_iff check_d296dc6e4d52_38 e
example : tests check_d296dc6e4d52_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
