import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第二十六条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_650a97aa7304_26 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_650a97aa7304_26 (e : Evidence) :
    review check_650a97aa7304_26 e = .missing ↔ gap check_650a97aa7304_26 e :=
  gap_iff check_650a97aa7304_26 e
example : tests check_650a97aa7304_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十三条（节选）　科技特派员应当按照服务协议要求，认真履行服务职责，
依明示要求办理
-/
def check_1337f75b0e61_13 : Rule := ⟨"科技特派员", .instruction, "按照服务协议要求", "认真履行服务职责"⟩
theorem rule_1337f75b0e61_13 (e : Evidence) :
    review check_1337f75b0e61_13 e = .missing ↔ gap check_1337f75b0e61_13 e :=
  gap_iff check_1337f75b0e61_13 e
example : tests check_1337f75b0e61_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十八条（节选）　市、县（市、区）人民政府及相关部门应当按照重点治理方案要求，建立健全综合整治工作机制和查处协调联动机制，
依明示要求办理
-/
def check_f5323bec3bc2_38 : Rule := ⟨"市、县（市、区）人民政府及相关部门", .instruction, "按照重点治理方案要求", "建立健全综合整治工作机制和查处协调联动机制"⟩
theorem rule_f5323bec3bc2_38 (e : Evidence) :
    review check_f5323bec3bc2_38 e = .missing ↔ gap check_f5323bec3bc2_38 e :=
  gap_iff check_f5323bec3bc2_38 e
example : tests check_f5323bec3bc2_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
