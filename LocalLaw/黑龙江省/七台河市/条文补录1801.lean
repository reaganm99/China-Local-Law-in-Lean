import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《七台河市倭肯河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
原文节选
第二十三条（节选）　畜禽养殖场、养殖小区应当按照《畜禽规模养殖污染防治条例》的相关规定，建设污染防治配套设施，
依明示要求办理
-/
def check_4f04aee2ba23_23 : Rule := ⟨"畜禽养殖场、养殖小区", .instruction, "按照《畜禽规模养殖污染防治条例》的相关规定", "建设污染防治配套设施"⟩
theorem rule_4f04aee2ba23_23 (e : Evidence) :
    review check_4f04aee2ba23_23 e = .missing ↔ gap check_4f04aee2ba23_23 e :=
  gap_iff check_4f04aee2ba23_23 e
example : tests check_4f04aee2ba23_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第七条（节选）　有关部门应当结合本地实际，制定冰雪产业人才引进和激励政策，
结合特定情况办理
-/
def check_eddd041e01e6_7 : Rule := ⟨"有关部门", .consider, "结合本地实际", "制定冰雪产业人才引进和激励政策"⟩
theorem rule_eddd041e01e6_7 (e : Evidence) :
    review check_eddd041e01e6_7 e = .missing ↔ gap check_eddd041e01e6_7 e :=
  gap_iff check_eddd041e01e6_7 e
example : tests check_eddd041e01e6_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十一条（节选）　承担防灾避险功能的公园，应当按照《防灾避难场所设计规范》要求，建设应急避护场所和设施，
依明示要求办理
-/
def check_8541475737e4_11 : Rule := ⟨"承担防灾避险功能的公园，", .instruction, "按照《防灾避难场所设计规范》要求", "建设应急避护场所和设施"⟩
theorem rule_8541475737e4_11 (e : Evidence) :
    review check_8541475737e4_11 e = .missing ↔ gap check_8541475737e4_11 e :=
  gap_iff check_8541475737e4_11 e
example : tests check_8541475737e4_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第九条（节选）　市、县（区）人民政府应当依据城市总体规划，组织编制、实施停车设施建设专项规划。
依明示要求办理
-/
def check_db33760e3529_9 : Rule := ⟨"市、县（区）人民政府", .instruction, "依据城市总体规划", "组织编制、实施停车设施建设专项规划"⟩
theorem rule_db33760e3529_9 (e : Evidence) :
    review check_db33760e3529_9 e = .missing ↔ gap check_db33760e3529_9 e :=
  gap_iff check_db33760e3529_9 e
example : tests check_db33760e3529_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
