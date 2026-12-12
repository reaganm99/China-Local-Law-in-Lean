import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第十五条（节选）　县（区）人民政府应当根据生活污水处理设施、生活垃圾处理设施、卫生公厕等乡村清洁设施的建设、配备情况，做好村庄保洁、公厕维护、设施维修公益性岗位设置及人员选聘工作。
根据实际情况办理
-/
def check_5a0cacbf064b_15 : Rule := ⟨"县（区）人民政府", .circumstance, "根据生活污水处理设施、生活垃圾处理设施、卫生公厕等乡村清洁设施的建设、配备情况", "做好村庄保洁、公厕维护、设施维修公益性岗位设置及人员选聘工作"⟩
theorem rule_5a0cacbf064b_15 (e : Evidence) :
    review check_5a0cacbf064b_15 e = .missing ↔ gap check_5a0cacbf064b_15 e :=
  gap_iff check_5a0cacbf064b_15 e
example : tests check_5a0cacbf064b_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
