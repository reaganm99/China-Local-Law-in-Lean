import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《嘉兴市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3
原文节选
第五条（节选）　工会、共青团、妇联、科协、文联、残联等群团组织应当根据各自职能和特点，协同做好儿童友好城市建设促进相关工作。
根据实际情况办理
-/
def check_7c267787f2b9_5 : Rule := ⟨"工会、共青团、妇联、科协、文联、残联等群团组织", .circumstance, "根据各自职能和特点", "协同做好儿童友好城市建设促进相关工作"⟩
theorem rule_7c267787f2b9_5 (e : Evidence) :
    review check_7c267787f2b9_5 e = .missing ↔ gap check_7c267787f2b9_5 e :=
  gap_iff check_7c267787f2b9_5 e
example : tests check_7c267787f2b9_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第五条（节选）　工会、共青团、妇联、残联等团体应当根据各自职能和特点，组织开展全民健身活动，
根据实际情况办理
-/
def check_fa5b38d0eb39_5 : Rule := ⟨"工会、共青团、妇联、残联等团体", .circumstance, "根据各自职能和特点", "组织开展全民健身活动"⟩
theorem rule_fa5b38d0eb39_5 (e : Evidence) :
    review check_fa5b38d0eb39_5 e = .missing ↔ gap check_fa5b38d0eb39_5 e :=
  gap_iff check_fa5b38d0eb39_5 e
example : tests check_fa5b38d0eb39_5 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
