import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其相关部门应当根据红色文化资源保护利用的实际需要，加强红色文化资源保护利用的人才培养和队伍建设。
根据实际情况办理
-/
def check_baf2b0814e43_32 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .circumstance, "根据红色文化资源保护利用的实际需要", "加强红色文化资源保护利用的人才培养和队伍建设"⟩
theorem rule_baf2b0814e43_32 (e : Evidence) :
    review check_baf2b0814e43_32 e = .missing ↔ gap check_baf2b0814e43_32 e :=
  gap_iff check_baf2b0814e43_32 e
example : tests check_baf2b0814e43_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
