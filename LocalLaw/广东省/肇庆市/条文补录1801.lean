import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第十五条（节选）　市人民政府民政部门应当根据居家生活照料、生活起居、康复护理等需求，建立居家适老化改造推荐清单制度，
根据实际情况办理
-/
def check_f491f052fffd_15 : Rule := ⟨"市人民政府民政部门", .circumstance, "根据居家生活照料、生活起居、康复护理等需求", "建立居家适老化改造推荐清单制度"⟩
theorem rule_f491f052fffd_15 (e : Evidence) :
    review check_f491f052fffd_15 e = .missing ↔ gap check_f491f052fffd_15 e :=
  gap_iff check_f491f052fffd_15 e
example : tests check_f491f052fffd_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《肇庆市农业水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a206826a914bfb
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其相关部门应当按照规范和标准要求，加强水质监测和污染物溯源，
依明示要求办理
-/
def check_9a6424013e15_21 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .instruction, "按照规范和标准要求", "加强水质监测和污染物溯源"⟩
theorem rule_9a6424013e15_21 (e : Evidence) :
    review check_9a6424013e15_21 e = .missing ↔ gap check_9a6424013e15_21 e :=
  gap_iff check_9a6424013e15_21 e
example : tests check_9a6424013e15_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四条（节选）　乡镇人民政府（街道办事处）应当根据县（市、区）人民政府确定的治理目标，制定本行政区域内的农村人居环境治理方案，
根据实际情况办理
-/
def check_2049b3595901_4 : Rule := ⟨"乡镇人民政府（街道办事处）", .circumstance, "根据县（市、区）人民政府确定的治理目标", "制定本行政区域内的农村人居环境治理方案"⟩
theorem rule_2049b3595901_4 (e : Evidence) :
    review check_2049b3595901_4 e = .missing ↔ gap check_2049b3595901_4 e :=
  gap_iff check_2049b3595901_4 e
example : tests check_2049b3595901_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第十条（节选）　市、县（市、区）人民政府应当根据保护规划，组织制定年度保护计划，
依明示要求办理
-/
def check_89a2459f3a48_10 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据保护规划", "组织制定年度保护计划"⟩
theorem rule_89a2459f3a48_10 (e : Evidence) :
    review check_89a2459f3a48_10 e = .missing ↔ gap check_89a2459f3a48_10 e :=
  gap_iff check_89a2459f3a48_10 e
example : tests check_89a2459f3a48_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第二十四条（节选）　历史文化名城、名镇、名村、历史文化街区、历史地段、传统村落、历史建筑等保护责任人应当根据保护对象的规模和特点，建立防灾减灾、安全管理和应急保障机制，
根据实际情况办理
-/
def check_89a2459f3a48_24 : Rule := ⟨"历史文化名城、名镇、名村、历史文化街区、历史地段、传统村落、历史建筑等保护责任人", .circumstance, "根据保护对象的规模和特点", "建立防灾减灾、安全管理和应急保障机制"⟩
theorem rule_89a2459f3a48_24 (e : Evidence) :
    review check_89a2459f3a48_24 e = .missing ↔ gap check_89a2459f3a48_24 e :=
  gap_iff check_89a2459f3a48_24 e
example : tests check_89a2459f3a48_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当按照地域统筹、设施共享的原则，建立健全生活垃圾集中处理设施跨区域生态补偿的机制。
依明示要求办理
-/
def check_6b16d6615c3e_32 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照地域统筹、设施共享的原则", "建立健全生活垃圾集中处理设施跨区域生态补偿的机制"⟩
theorem rule_6b16d6615c3e_32 (e : Evidence) :
    review check_6b16d6615c3e_32 e = .missing ↔ gap check_6b16d6615c3e_32 e :=
  gap_iff check_6b16d6615c3e_32 e
example : tests check_6b16d6615c3e_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第三十八条（节选）　市、县（市、区）人民政府相关行政主管部门应当依照各自职责，开展文明行为相关法律法规的宣传，
依明示要求办理
-/
def check_72aa8655c830_38 : Rule := ⟨"市、县（市、区）人民政府相关行政主管部门", .instruction, "依照各自职责", "开展文明行为相关法律法规的宣传"⟩
theorem rule_72aa8655c830_38 (e : Evidence) :
    review check_72aa8655c830_38 e = .missing ↔ gap check_72aa8655c830_38 e :=
  gap_iff check_72aa8655c830_38 e
example : tests check_72aa8655c830_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
