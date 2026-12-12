import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十四条（节选）　县（市、区）人民政府、乡（镇）人民政府、街道办事处应当根据有关规定，做好辖区内道路的养护工作。
依明示要求办理
-/
def check_e42f7b6b9aee_14 : Rule := ⟨"县（市、区）人民政府、乡（镇）人民政府、街道办事处", .instruction, "根据有关规定", "做好辖区内道路的养护工作"⟩
theorem rule_e42f7b6b9aee_14 (e : Evidence) :
    review check_e42f7b6b9aee_14 e = .missing ↔ gap check_e42f7b6b9aee_14 e :=
  gap_iff check_e42f7b6b9aee_14 e
example : tests check_e42f7b6b9aee_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第二十五条（节选）　县（市、区）人民政府应当根据乡村的人口密度、自然环境、污水产生规模，科学确定农村生活污水处理模式，
根据实际情况办理
-/
def check_e42f7b6b9aee_25 : Rule := ⟨"县（市、区）人民政府", .circumstance, "根据乡村的人口密度、自然环境、污水产生规模", "科学确定农村生活污水处理模式"⟩
theorem rule_e42f7b6b9aee_25 (e : Evidence) :
    review check_e42f7b6b9aee_25 e = .missing ↔ gap check_e42f7b6b9aee_25 e :=
  gap_iff check_e42f7b6b9aee_25 e
example : tests check_e42f7b6b9aee_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十二条（节选）　县（市、区）人民政府草原行政主管部门应当依据国家草原载畜量标准，定期核定并公布本行政区域内草地载畜量。
依明示要求办理
-/
def check_a749ce24d6e2_12 : Rule := ⟨"县（市、区）人民政府草原行政主管部门", .instruction, "依据国家草原载畜量标准", "定期核定并公布本行政区域内草地载畜量"⟩
theorem rule_a749ce24d6e2_12 (e : Evidence) :
    review check_a749ce24d6e2_12 e = .missing ↔ gap check_a749ce24d6e2_12 e :=
  gap_iff check_a749ce24d6e2_12 e
example : tests check_a749ce24d6e2_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十五条（节选）　对退化、沙化和水土流失的草甸，市、县（市、区）人民政府应当按照亚高山草甸保护、利用规划，划定治理区，
依明示要求办理
-/
def check_a749ce24d6e2_15 : Rule := ⟨"对退化、沙化和水土流失的草甸，市、县（市、区）人民政府", .instruction, "按照亚高山草甸保护、利用规划", "划定治理区"⟩
theorem rule_a749ce24d6e2_15 (e : Evidence) :
    review check_a749ce24d6e2_15 e = .missing ↔ gap check_a749ce24d6e2_15 e :=
  gap_iff check_a749ce24d6e2_15 e
example : tests check_a749ce24d6e2_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第六条（节选）　市、县（市、区）人民政府发展和改革、科学技术、财政、自然资源、生态环境、交通运输、水行政、农业农村、应急管理，以及林业和草原、畜牧兽医、农机等部门应当按照各自职责，做好有机旱作农业发展的统筹、协调、指导和服务等工作。
依明示要求办理
-/
def check_f9ee8a9e03da_6 : Rule := ⟨"市、县（市、区）人民政府发展和改革、科学技术、财政、自然资源、生态环境、交通运输、水行政、农业农村、应急管理，以及林业和草原、畜牧兽医、农机等部门", .instruction, "按照各自职责", "做好有机旱作农业发展的统筹、协调、指导和服务等工作"⟩
theorem rule_f9ee8a9e03da_6 (e : Evidence) :
    review check_f9ee8a9e03da_6 e = .missing ↔ gap check_f9ee8a9e03da_6 e :=
  gap_iff check_f9ee8a9e03da_6 e
example : tests check_f9ee8a9e03da_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市杂粮产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0
原文节选
第六条（节选）　市、县（市、区）人民政府发展和改革、科学技术、工业和信息化、财政、自然资源、生态环境、水利、农业农村、市场监督等部门应当按照各自职责，做好统筹、协调、指导和服务等工作，
依明示要求办理
-/
def check_b000d7eace51_6 : Rule := ⟨"市、县（市、区）人民政府发展和改革、科学技术、工业和信息化、财政、自然资源、生态环境、水利、农业农村、市场监督等部门", .instruction, "按照各自职责", "做好统筹、协调、指导和服务等工作"⟩
theorem rule_b000d7eace51_6 (e : Evidence) :
    review check_b000d7eace51_6 e = .missing ↔ gap check_b000d7eace51_6 e :=
  gap_iff check_b000d7eace51_6 e
example : tests check_b000d7eace51_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市法兰产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e
原文节选
第九条（节选）　相关县（市、区）人民政府各有关部门应当根据法兰产业发展规划，优化资源配置，
依明示要求办理
-/
def check_30a8bf37de5d_9 : Rule := ⟨"相关县（市、区）人民政府各有关部门", .instruction, "根据法兰产业发展规划", "优化资源配置"⟩
theorem rule_30a8bf37de5d_9 (e : Evidence) :
    review check_30a8bf37de5d_9 e = .missing ↔ gap check_30a8bf37de5d_9 e :=
  gap_iff check_30a8bf37de5d_9 e
example : tests check_30a8bf37de5d_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市温泉康养产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490
原文节选
第六条（节选）　市、相关县（市、区）人民政府文化旅游、发展改革、规划和自然资源、水利、卫健、农业农村、交通运输、市场监管、体育、公安、应急、金融等部门应当按照各自职责，做好促进温泉康养产业发展的相关工作。
依明示要求办理
-/
def check_f3026c79a05e_6 : Rule := ⟨"市、相关县（市、区）人民政府文化旅游、发展改革、规划和自然资源、水利、卫健、农业农村、交通运输、市场监管、体育、公安、应急、金融等部门", .instruction, "按照各自职责", "做好促进温泉康养产业发展的相关工作"⟩
theorem rule_f3026c79a05e_6 (e : Evidence) :
    review check_f3026c79a05e_6 e = .missing ↔ gap check_f3026c79a05e_6 e :=
  gap_iff check_f3026c79a05e_6 e
example : tests check_f3026c79a05e_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9
原文节选
第三十四条（节选）　车站、广场、公园、体育场馆、农贸市场、商场、医院、学校等公共场所应当按照有关规定和标准，配套建设电动车停放场所和充电设施。
依明示要求办理
-/
def check_b9a31a5a3abc_34 : Rule := ⟨"车站、广场、公园、体育场馆、农贸市场、商场、医院、学校等公共场所", .instruction, "按照有关规定和标准", "配套建设电动车停放场所和充电设施"⟩
theorem rule_b9a31a5a3abc_34 (e : Evidence) :
    review check_b9a31a5a3abc_34 e = .missing ↔ gap check_b9a31a5a3abc_34 e :=
  gap_iff check_b9a31a5a3abc_34 e
example : tests check_b9a31a5a3abc_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据水资源条件，科学配置地表水，
根据实际情况办理
-/
def check_7661bf7ace8c_9 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据水资源条件", "科学配置地表水"⟩
theorem rule_7661bf7ace8c_9 (e : Evidence) :
    review check_7661bf7ace8c_9 e = .missing ↔ gap check_7661bf7ace8c_9 e :=
  gap_iff check_7661bf7ace8c_9 e
example : tests check_7661bf7ace8c_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《忻州市食品小作坊小经营店和小摊点服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72
原文节选
第十条（节选）　县级行政审批部门应当按照有关规定优化审批流程、简化审批程序，加强服务指导，
依明示要求办理
-/
def check_c120e6d173dc_10 : Rule := ⟨"县级行政审批部门", .instruction, "按照有关规定优化审批流程、简化审批程序", "加强服务指导"⟩
theorem rule_c120e6d173dc_10 (e : Evidence) :
    review check_c120e6d173dc_10 e = .missing ↔ gap check_c120e6d173dc_10 e :=
  gap_iff check_c120e6d173dc_10 e
example : tests check_c120e6d173dc_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
