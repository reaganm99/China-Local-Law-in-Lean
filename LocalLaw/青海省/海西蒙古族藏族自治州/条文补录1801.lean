import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第十条（节选）　州人民代表大会各专门委员会和常务委员会法制工作委员会应当按照工作职责，督促有关单位按照通知要求申报立法建议。
依明示要求办理
-/
def check_8d757626c2e2_10 : Rule := ⟨"州人民代表大会各专门委员会和常务委员会法制工作委员会", .instruction, "按照工作职责", "督促有关单位按照通知要求申报立法建议"⟩
theorem rule_8d757626c2e2_10 (e : Evidence) :
    review check_8d757626c2e2_10 e = .missing ↔ gap check_8d757626c2e2_10 e :=
  gap_iff check_8d757626c2e2_10 e
example : tests check_8d757626c2e2_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第三十三条（节选）　有关机关、组织应当根据专门委员会的要求，派人说明情况。
依明示要求办理
-/
def check_8d757626c2e2_33 : Rule := ⟨"有关机关、组织", .instruction, "根据专门委员会的要求", "派人说明情况"⟩
theorem rule_8d757626c2e2_33 (e : Evidence) :
    review check_8d757626c2e2_33 e = .missing ↔ gap check_8d757626c2e2_33 e :=
  gap_iff check_8d757626c2e2_33 e
example : tests check_8d757626c2e2_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
