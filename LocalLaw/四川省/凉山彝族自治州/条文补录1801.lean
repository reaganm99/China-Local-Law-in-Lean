import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第五条（节选）　自治州立法应当依照法定的权限和程序，维护社会主义法治的统一与尊严。
依明示要求办理
-/
def check_c870e5fa9ef4_5 : Rule := ⟨"自治州立法", .instruction, "依照法定的权限和程序", "维护社会主义法治的统一与尊严"⟩
theorem rule_c870e5fa9ef4_5 (e : Evidence) :
    review check_c870e5fa9ef4_5 e = .missing ↔ gap check_c870e5fa9ef4_5 e :=
  gap_iff check_c870e5fa9ef4_5 e
example : tests check_c870e5fa9ef4_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第八条（节选）　自治州人民代表大会常务委员会（以下简称常务委员会）应当根据自治州经济社会发展和全面深化改革的实际情况和需要，制定代表大会及其常务委员会的立法规划和年度立法计划，
根据实际情况办理
-/
def check_c870e5fa9ef4_8 : Rule := ⟨"自治州人民代表大会常务委员会（以下简称常务委员会）", .circumstance, "根据自治州经济社会发展和全面深化改革的实际情况和需要", "制定代表大会及其常务委员会的立法规划和年度立法计划"⟩
theorem rule_c870e5fa9ef4_8 (e : Evidence) :
    review check_c870e5fa9ef4_8 e = .missing ↔ gap check_c870e5fa9ef4_8 e :=
  gap_iff check_c870e5fa9ef4_8 e
example : tests check_c870e5fa9ef4_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
