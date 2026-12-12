import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十九条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_a86f31bf00d7_29 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_a86f31bf00d7_29 (e : Evidence) :
    review check_a86f31bf00d7_29 e = .missing ↔ gap check_a86f31bf00d7_29 e :=
  gap_iff check_a86f31bf00d7_29 e
example : tests check_a86f31bf00d7_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十九条（节选）　畜禽养殖场（小区）、养殖专业户应当根据养殖规模和污染防治要求，实行雨水、污水分流，
依明示要求办理
-/
def check_7a56283a42de_19 : Rule := ⟨"畜禽养殖场（小区）、养殖专业户", .instruction, "根据养殖规模和污染防治要求", "实行雨水、污水分流"⟩
theorem rule_7a56283a42de_19 (e : Evidence) :
    review check_7a56283a42de_19 e = .missing ↔ gap check_7a56283a42de_19 e :=
  gap_iff check_7a56283a42de_19 e
example : tests check_7a56283a42de_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《广安市西溪河岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088
原文节选
第二十七条（节选）　西溪河各级各段河长应当依照相关规定，负责责任河段岸线保护工作，
依明示要求办理
-/
def check_35c5acb87b53_27 : Rule := ⟨"西溪河各级各段河长", .instruction, "依照相关规定", "负责责任河段岸线保护工作"⟩
theorem rule_35c5acb87b53_27 (e : Evidence) :
    review check_35c5acb87b53_27 e = .missing ↔ gap check_35c5acb87b53_27 e :=
  gap_iff check_35c5acb87b53_27 e
example : tests check_35c5acb87b53_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
