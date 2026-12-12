import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第二十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_210033aa5c82_21 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_210033aa5c82_21 (e : Evidence) :
    review check_210033aa5c82_21 e = .missing ↔ gap check_210033aa5c82_21 e :=
  gap_iff check_210033aa5c82_21 e
example : tests check_210033aa5c82_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第三十一条（节选）　有关机关、组织应当根据专门委员会的要求，派人说明情况。
依明示要求办理
-/
def check_210033aa5c82_31 : Rule := ⟨"有关机关、组织", .instruction, "根据专门委员会的要求", "派人说明情况"⟩
theorem rule_210033aa5c82_31 (e : Evidence) :
    review check_210033aa5c82_31 e = .missing ↔ gap check_210033aa5c82_31 e :=
  gap_iff check_210033aa5c82_31 e
example : tests check_210033aa5c82_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
