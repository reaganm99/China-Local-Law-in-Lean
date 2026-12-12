import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十八条（节选）　市、县级人民政府应当根据水土保持规划，组织有关部门和单位，
依明示要求办理
-/
def check_184970c0b804_18 : Rule := ⟨"市、县级人民政府", .instruction, "根据水土保持规划", "组织有关部门和单位"⟩
theorem rule_184970c0b804_18 (e : Evidence) :
    review check_184970c0b804_18 e = .missing ↔ gap check_184970c0b804_18 e :=
  gap_iff check_184970c0b804_18 e
example : tests check_184970c0b804_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十四条（节选）　市、县级人民政府水行政主管部门应当根据水土保持规划，完善水土保持监测网络，
依明示要求办理
-/
def check_184970c0b804_24 : Rule := ⟨"市、县级人民政府水行政主管部门", .instruction, "根据水土保持规划", "完善水土保持监测网络"⟩
theorem rule_184970c0b804_24 (e : Evidence) :
    review check_184970c0b804_24 e = .missing ↔ gap check_184970c0b804_24 e :=
  gap_iff check_184970c0b804_24 e
example : tests check_184970c0b804_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第十七条（节选）　教育、民政、人力资源社会保障、退役军人事务等部门，工会、共青团、妇联、残联等群团组织应当结合行业特点和特定群体需求，加强对特定群体的关爱、帮扶、服务和联合救助，
结合特定情况办理
-/
def check_12aaa2da370d_17 : Rule := ⟨"教育、民政、人力资源社会保障、退役军人事务等部门，工会、共青团、妇联、残联等群团组织", .consider, "结合行业特点和特定群体需求", "加强对特定群体的关爱、帮扶、服务和联合救助"⟩
theorem rule_12aaa2da370d_17 (e : Evidence) :
    review check_12aaa2da370d_17 e = .missing ↔ gap check_12aaa2da370d_17 e :=
  gap_iff check_12aaa2da370d_17 e
example : tests check_12aaa2da370d_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第七条（节选）　各级河长、湖长应当按照河长制、湖长制的有关规定，组织协调饮用水水源的水资源保护、水域岸线管理、水污染防治和水环境治理等工作。
依明示要求办理
-/
def check_a65a7667c67c_7 : Rule := ⟨"各级河长、湖长", .instruction, "按照河长制、湖长制的有关规定", "组织协调饮用水水源的水资源保护、水域岸线管理、水污染防治和水环境治理等工作"⟩
theorem rule_a65a7667c67c_7 (e : Evidence) :
    review check_a65a7667c67c_7 e = .missing ↔ gap check_a65a7667c67c_7 e :=
  gap_iff check_a65a7667c67c_7 e
example : tests check_a65a7667c67c_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
