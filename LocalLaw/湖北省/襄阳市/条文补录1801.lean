import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第十八条（节选）　纳入保护名录的历史建筑、传统民居、纪念性设施、保护性建筑等的修缮活动，应当按照襄阳古城保护利用相关规划要求和相关技术规范，制定修缮方案，
依明示要求办理
-/
def check_afa446c5bbe6_18 : Rule := ⟨"纳入保护名录的历史建筑、传统民居、纪念性设施、保护性建筑等的修缮活动，", .instruction, "按照襄阳古城保护利用相关规划要求和相关技术规范", "制定修缮方案"⟩
theorem rule_afa446c5bbe6_18 (e : Evidence) :
    review check_afa446c5bbe6_18 e = .missing ↔ gap check_afa446c5bbe6_18 e :=
  gap_iff check_afa446c5bbe6_18 e
example : tests check_afa446c5bbe6_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十条（节选）　保洁员应当按照村（社区）生活垃圾管理制度，履行农村生活垃圾收集和公共区域保洁职责；
依明示要求办理
-/
def check_3b262f58a21a_10 : Rule := ⟨"保洁员", .instruction, "按照村（社区）生活垃圾管理制度", "履行农村生活垃圾收集和公共区域保洁职责"⟩
theorem rule_3b262f58a21a_10 (e : Evidence) :
    review check_3b262f58a21a_10 e = .missing ↔ gap check_3b262f58a21a_10 e :=
  gap_iff check_3b262f58a21a_10 e
example : tests check_3b262f58a21a_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
