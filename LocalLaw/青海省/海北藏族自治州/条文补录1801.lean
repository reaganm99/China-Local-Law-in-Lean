import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第十七条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_8a2adb595eb6_17 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_8a2adb595eb6_17 (e : Evidence) :
    review check_8a2adb595eb6_17 e = .missing ↔ gap check_8a2adb595eb6_17 e :=
  gap_iff check_8a2adb595eb6_17 e
example : tests check_8a2adb595eb6_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第三十一条（节选）　有关机关、组织应当根据州人民代表大会专门委员会的要求，派人说明情况。
依明示要求办理
-/
def check_8a2adb595eb6_31 : Rule := ⟨"有关机关、组织", .instruction, "根据州人民代表大会专门委员会的要求", "派人说明情况"⟩
theorem rule_8a2adb595eb6_31 (e : Evidence) :
    review check_8a2adb595eb6_31 e = .missing ↔ gap check_8a2adb595eb6_31 e :=
  gap_iff check_8a2adb595eb6_31 e
example : tests check_8a2adb595eb6_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第二十四条（节选）　州、县人民政府应当按照宜林则林、宜草则草、宜湿则湿、宜荒则荒的原则，建立健全生态修复制度，
依明示要求办理
-/
def check_5f7d6001e15f_24 : Rule := ⟨"州、县人民政府", .instruction, "按照宜林则林、宜草则草、宜湿则湿、宜荒则荒的原则", "建立健全生态修复制度"⟩
theorem rule_5f7d6001e15f_24 (e : Evidence) :
    review check_5f7d6001e15f_24 e = .missing ↔ gap check_5f7d6001e15f_24 e :=
  gap_iff check_5f7d6001e15f_24 e
example : tests check_5f7d6001e15f_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
