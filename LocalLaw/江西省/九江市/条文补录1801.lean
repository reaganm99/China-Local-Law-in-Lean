import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第五条（节选）　发展改革、教育、工业和信息化、公安、民政、交通运输、商务、文广新旅、卫生健康、应急管理、体育、市场监督管理、城市管理等部门和单位应当按照各自职责，做好城市居住区配套设施管理相关工作。
依明示要求办理
-/
def check_dc5044daa8a9_5 : Rule := ⟨"发展改革、教育、工业和信息化、公安、民政、交通运输、商务、文广新旅、卫生健康、应急管理、体育、市场监督管理、城市管理等部门和单位", .instruction, "按照各自职责", "做好城市居住区配套设施管理相关工作"⟩
theorem rule_dc5044daa8a9_5 (e : Evidence) :
    review check_dc5044daa8a9_5 e = .missing ↔ gap check_dc5044daa8a9_5 e :=
  gap_iff check_dc5044daa8a9_5 e
example : tests check_dc5044daa8a9_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十二条（节选）　市、区人民政府应当依据城市总体规划编制城市停车设施建设专项规划，有序推进城市停车设施建设。
依明示要求办理
-/
def check_61f000019b6e_32 : Rule := ⟨"市、区人民政府", .instruction, "依据城市总体规划编制城市停车设施建设专项规划", "有序推进城市停车设施建设"⟩
theorem rule_61f000019b6e_32 (e : Evidence) :
    review check_61f000019b6e_32 e = .missing ↔ gap check_61f000019b6e_32 e :=
  gap_iff check_61f000019b6e_32 e
example : tests check_61f000019b6e_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《九江市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01909b7113bd3db3
原文节选
第十条（节选）　市、县（市、区）人民政府（管委会）水行政主管部门应当依照国家和本省有关规定，及时提出国有水利工程管理范围和保护范围划定方案，
依明示要求办理
-/
def check_100dfc0d8cc8_10 : Rule := ⟨"市、县（市、区）人民政府（管委会）水行政主管部门", .instruction, "依照国家和本省有关规定", "及时提出国有水利工程管理范围和保护范围划定方案"⟩
theorem rule_100dfc0d8cc8_10 (e : Evidence) :
    review check_100dfc0d8cc8_10 e = .missing ↔ gap check_100dfc0d8cc8_10 e :=
  gap_iff check_100dfc0d8cc8_10 e
example : tests check_100dfc0d8cc8_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
