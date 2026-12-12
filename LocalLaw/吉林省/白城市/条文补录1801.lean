import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十九条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处和村民委员会应当根据有关规定，做好辖区内道路的养护工作。
依明示要求办理
-/
def check_b649b4c03e2e_19 : Rule := ⟨"县（市、区）人民政府、乡（镇）人民政府、街道办事处和村民委员会", .instruction, "根据有关规定", "做好辖区内道路的养护工作"⟩
theorem rule_b649b4c03e2e_19 (e : Evidence) :
    review check_b649b4c03e2e_19 e = .missing ↔ gap check_b649b4c03e2e_19 e :=
  gap_iff check_b649b4c03e2e_19 e
example : tests check_b649b4c03e2e_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第九条（节选）　农村派出所应当按照有关规定，加强辖区内车辆和驾驶人源头管理，
依明示要求办理
-/
def check_909a72c6ec99_9 : Rule := ⟨"农村派出所", .instruction, "按照有关规定", "加强辖区内车辆和驾驶人源头管理"⟩
theorem rule_909a72c6ec99_9 (e : Evidence) :
    review check_909a72c6ec99_9 e = .missing ↔ gap check_909a72c6ec99_9 e :=
  gap_iff check_909a72c6ec99_9 e
example : tests check_909a72c6ec99_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十七条（节选）　公安、住建、城管、卫生、交通运输等有关行政主管部门应当根据文明行为促进工作需要，制定完善具体办法，
根据实际情况办理
-/
def check_54c40e0d3ebe_37 : Rule := ⟨"公安、住建、城管、卫生、交通运输等有关行政主管部门", .circumstance, "根据文明行为促进工作需要", "制定完善具体办法"⟩
theorem rule_54c40e0d3ebe_37 (e : Evidence) :
    review check_54c40e0d3ebe_37 e = .missing ↔ gap check_54c40e0d3ebe_37 e :=
  gap_iff check_54c40e0d3ebe_37 e
example : tests check_54c40e0d3ebe_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
