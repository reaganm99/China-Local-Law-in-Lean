import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十七条（节选）　常务委员会法制工作机构和有关的专门委员会应当按照常务委员会的要求，督促立法规划和年度立法计划的落实。
依明示要求办理
-/
def check_66e50e816a9c_17 : Rule := ⟨"常务委员会法制工作机构和有关的专门委员会", .instruction, "按照常务委员会的要求", "督促立法规划和年度立法计划的落实"⟩
theorem rule_66e50e816a9c_17 (e : Evidence) :
    review check_66e50e816a9c_17 e = .missing ↔ gap check_66e50e816a9c_17 e :=
  gap_iff check_66e50e816a9c_17 e
example : tests check_66e50e816a9c_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当根据红色资源保护与传承工作的实际需要，加强专业人才培养和队伍建设，
根据实际情况办理
-/
def check_5de7790272c4_29 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据红色资源保护与传承工作的实际需要", "加强专业人才培养和队伍建设"⟩
theorem rule_5de7790272c4_29 (e : Evidence) :
    review check_5de7790272c4_29 e = .missing ↔ gap check_5de7790272c4_29 e :=
  gap_iff check_5de7790272c4_29 e
example : tests check_5de7790272c4_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
