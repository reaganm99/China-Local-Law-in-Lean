import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第三十一条（节选）　市、县（市）城市道路行政主管部门应当根据各管线单位的管线敷设计划和城市道路新建、改建、扩建、养护维修计划，组织编制年度城市道路挖掘计划，
依明示要求办理
-/
def check_64044345efd6_31 : Rule := ⟨"市、县（市）城市道路行政主管部门", .instruction, "根据各管线单位的管线敷设计划和城市道路新建、改建、扩建、养护维修计划", "组织编制年度城市道路挖掘计划"⟩
theorem rule_64044345efd6_31 (e : Evidence) :
    review check_64044345efd6_31 e = .missing ↔ gap check_64044345efd6_31 e :=
  gap_iff check_64044345efd6_31 e
example : tests check_64044345efd6_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
