import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《舟山市海岛民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0
原文节选
第五条（节选）　发展改革、公安、司法行政、人力资源和社会保障、资源规划、生态环境、住建、交通运输、农业农村、商务、文化旅游、卫生健康、应急管理、市场监管、消防救援等部门和机构，应当按照各自职责，做好海岛民宿业的监督管理与发展促进工作。
依明示要求办理
-/
def check_2c5f88ec1d8a_5 : Rule := ⟨"发展改革、公安、司法行政、人力资源和社会保障、资源规划、生态环境、住建、交通运输、农业农村、商务、文化旅游、卫生健康、应急管理、市场监管、消防救援等部门和机构，", .instruction, "按照各自职责", "做好海岛民宿业的监督管理与发展促进工作"⟩
theorem rule_2c5f88ec1d8a_5 (e : Evidence) :
    review check_2c5f88ec1d8a_5 e = .missing ↔ gap check_2c5f88ec1d8a_5 e :=
  gap_iff check_2c5f88ec1d8a_5 e
example : tests check_2c5f88ec1d8a_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第九条（节选）　市科技行政主管部门应当根据本市科技创新发展规划，编制科技创新发展指南，
依明示要求办理
-/
def check_f721f1f9ba54_9 : Rule := ⟨"市科技行政主管部门", .instruction, "根据本市科技创新发展规划", "编制科技创新发展指南"⟩
theorem rule_f721f1f9ba54_9 (e : Evidence) :
    review check_f721f1f9ba54_9 e = .missing ↔ gap check_f721f1f9ba54_9 e :=
  gap_iff check_f721f1f9ba54_9 e
example : tests check_f721f1f9ba54_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
