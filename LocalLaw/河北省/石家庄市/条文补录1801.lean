import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第十六条（节选）　市人才工作综合主管部门、人力资源和社会保障部门应当根据经济社会发展需要，定期发布急需紧缺人才需求目录，
根据实际情况办理
-/
def check_39923fbda589_16 : Rule := ⟨"市人才工作综合主管部门、人力资源和社会保障部门", .circumstance, "根据经济社会发展需要", "定期发布急需紧缺人才需求目录"⟩
theorem rule_39923fbda589_16 (e : Evidence) :
    review check_39923fbda589_16 e = .missing ↔ gap check_39923fbda589_16 e :=
  gap_iff check_39923fbda589_16 e
example : tests check_39923fbda589_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7
原文节选
第五条（节选）　已建成使用的分散燃煤、燃气锅炉，应当按照市、县（市、区）人民政府计划，有序进行低碳热源替代，
依明示要求办理
-/
def check_9320edbd03ef_5 : Rule := ⟨"已建成使用的分散燃煤、燃气锅炉，", .instruction, "按照市、县（市、区）人民政府计划", "有序进行低碳热源替代"⟩
theorem rule_9320edbd03ef_5 (e : Evidence) :
    review check_9320edbd03ef_5 e = .missing ↔ gap check_9320edbd03ef_5 e :=
  gap_iff check_9320edbd03ef_5 e
example : tests check_9320edbd03ef_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第十二条（节选）　市、县（市、区）自然资源和规划、体育主管部门应当根据国家和省、市有关规定，制定居民住宅区公共体育设施规划设计要求和建设指导意见。
依明示要求办理
-/
def check_538ab0144956_12 : Rule := ⟨"市、县（市、区）自然资源和规划、体育主管部门", .instruction, "根据国家和省、市有关规定", "制定居民住宅区公共体育设施规划设计要求和建设指导意见"⟩
theorem rule_538ab0144956_12 (e : Evidence) :
    review check_538ab0144956_12 e = .missing ↔ gap check_538ab0144956_12 e :=
  gap_iff check_538ab0144956_12 e
example : tests check_538ab0144956_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十一条（节选）　市、县（市、区）人民政府体育主管部门应当按照全民健身实施计划，支持举办徒步、骑行、球类、武术、广场舞、马拉松、龙舟、冰雪等运动，
依明示要求办理
-/
def check_538ab0144956_21 : Rule := ⟨"市、县（市、区）人民政府体育主管部门", .instruction, "按照全民健身实施计划", "支持举办徒步、骑行、球类、武术、广场舞、马拉松、龙舟、冰雪等运动"⟩
theorem rule_538ab0144956_21 (e : Evidence) :
    review check_538ab0144956_21 e = .missing ↔ gap check_538ab0144956_21 e :=
  gap_iff check_538ab0144956_21 e
example : tests check_538ab0144956_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十四条（节选）　市、县（市、区）工会、共青团、妇联、残联等社会团体，应当结合各自实际，组织举办职工、老年人、青少年儿童、妇女、残疾人等群体的全民健身活动。
结合特定情况办理
-/
def check_538ab0144956_24 : Rule := ⟨"市、县（市、区）工会、共青团、妇联、残联等社会团体，", .consider, "结合各自实际", "组织举办职工、老年人、青少年儿童、妇女、残疾人等群体的全民健身活动"⟩
theorem rule_538ab0144956_24 (e : Evidence) :
    review check_538ab0144956_24 e = .missing ↔ gap check_538ab0144956_24 e :=
  gap_iff check_538ab0144956_24 e
example : tests check_538ab0144956_24 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十七条（节选）　举办大型全民健身活动，应当按照国家和省、市有关规定，制定安全保障措施以及突发事件应急预案。
依明示要求办理
-/
def check_538ab0144956_27 : Rule := ⟨"举办大型全民健身活动，", .instruction, "按照国家和省、市有关规定", "制定安全保障措施以及突发事件应急预案"⟩
theorem rule_538ab0144956_27 (e : Evidence) :
    review check_538ab0144956_27 e = .missing ↔ gap check_538ab0144956_27 e :=
  gap_iff check_538ab0144956_27 e
example : tests check_538ab0144956_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第九条（节选）　常务委员会法制工作机构编制立法规划和年度立法计划草案，应当根据本市经济社会发展和民主法治建设的需要，认真研究市人民代表大会代表议案和各方建议，
根据实际情况办理
-/
def check_9c707c404940_9 : Rule := ⟨"常务委员会法制工作机构编制立法规划和年度立法计划草案，", .circumstance, "根据本市经济社会发展和民主法治建设的需要", "认真研究市人民代表大会代表议案和各方建议"⟩
theorem rule_9c707c404940_9 (e : Evidence) :
    review check_9c707c404940_9 e = .missing ↔ gap check_9c707c404940_9 e :=
  gap_iff check_9c707c404940_9 e
example : tests check_9c707c404940_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十八条（节选）　提案人、起草责任单位应当根据年度立法计划，制定起草工作方案，
依明示要求办理
-/
def check_9c707c404940_18 : Rule := ⟨"提案人、起草责任单位", .instruction, "根据年度立法计划", "制定起草工作方案"⟩
theorem rule_9c707c404940_18 (e : Evidence) :
    review check_9c707c404940_18 e = .missing ↔ gap check_9c707c404940_18 e :=
  gap_iff check_9c707c404940_18 e
example : tests check_9c707c404940_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第四十九条（节选）　城市新区开发、旧城改造以及居住区、道路、集贸市场等场所和设施的新建、改建，应当根据环境卫生设施建设有关规定，配套建设垃圾转运站、公共厕所、环境卫生工作用房等设施。
依明示要求办理
-/
def check_8483990dde02_49 : Rule := ⟨"城市新区开发、旧城改造以及居住区、道路、集贸市场等场所和设施的新建、改建，", .instruction, "根据环境卫生设施建设有关规定", "配套建设垃圾转运站、公共厕所、环境卫生工作用房等设施"⟩
theorem rule_8483990dde02_49 (e : Evidence) :
    review check_8483990dde02_49 e = .missing ↔ gap check_8483990dde02_49 e :=
  gap_iff check_8483990dde02_49 e
example : tests check_8483990dde02_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第七条（节选）　公安、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、行政审批、园林绿化等城市管理相关行政主管部门，应当按照各自职责，共同做好城市管理工作。
依明示要求办理
-/
def check_9a37abb5fb9a_7 : Rule := ⟨"公安、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、行政审批、园林绿化等城市管理相关行政主管部门，", .instruction, "按照各自职责", "共同做好城市管理工作"⟩
theorem rule_9a37abb5fb9a_7 (e : Evidence) :
    review check_9a37abb5fb9a_7 e = .missing ↔ gap check_9a37abb5fb9a_7 e :=
  gap_iff check_9a37abb5fb9a_7 e
example : tests check_9a37abb5fb9a_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第六条（节选）　达到国家大气环境质量标准的市、县级人民政府应当按照国家和省、市要求，制定大气环境质量持续改善措施。
依明示要求办理
-/
def check_685506ab50f3_6 : Rule := ⟨"达到国家大气环境质量标准的市、县级人民政府", .instruction, "按照国家和省、市要求", "制定大气环境质量持续改善措施"⟩
theorem rule_685506ab50f3_6 (e : Evidence) :
    review check_685506ab50f3_6 e = .missing ↔ gap check_685506ab50f3_6 e :=
  gap_iff check_685506ab50f3_6 e
example : tests check_685506ab50f3_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十五条（节选）　市、县级人民政府应当根据城乡规划，建设符合环境保护要求的集中煤炭交易市场、型煤加工厂和配送中心，
依明示要求办理
-/
def check_685506ab50f3_25 : Rule := ⟨"市、县级人民政府", .instruction, "根据城乡规划", "建设符合环境保护要求的集中煤炭交易市场、型煤加工厂和配送中心"⟩
theorem rule_685506ab50f3_25 (e : Evidence) :
    review check_685506ab50f3_25 e = .missing ↔ gap check_685506ab50f3_25 e :=
  gap_iff check_685506ab50f3_25 e
example : tests check_685506ab50f3_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第六条（节选）　市、县级人民政府应当按照职责权限把市花纳入城市绿地系统规划，建立统筹协调和激励保护机制，
依明示要求办理
-/
def check_c1e68a807069_6 : Rule := ⟨"市、县级人民政府", .instruction, "按照职责权限把市花纳入城市绿地系统规划", "建立统筹协调和激励保护机制"⟩
theorem rule_c1e68a807069_6 (e : Evidence) :
    review check_c1e68a807069_6 e = .missing ↔ gap check_c1e68a807069_6 e :=
  gap_iff check_c1e68a807069_6 e
example : tests check_c1e68a807069_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第三十二条（节选）　正定县城市管理综合行政执法、市场监督管理、文化旅游等主管部门应当按照国家文明城、国家卫生城等标准要求，加强古城市容环境卫生、市场经营和景点景区管理。
依明示要求办理
-/
def check_705e708effef_32 : Rule := ⟨"正定县城市管理综合行政执法、市场监督管理、文化旅游等主管部门", .instruction, "按照国家文明城、国家卫生城等标准要求", "加强古城市容环境卫生、市场经营和景点景区管理"⟩
theorem rule_705e708effef_32 (e : Evidence) :
    review check_705e708effef_32 e = .missing ↔ gap check_705e708effef_32 e :=
  gap_iff check_705e708effef_32 e
example : tests check_705e708effef_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源和规划、生态环境、住房城乡建设、城市管理综合行政执法、交通运输、农业农村、市场监督管理、行政审批、税务等部门应当按照职责分工，做好本行政区域内水资源开发、利用、节约和保护等相关工作。
依明示要求办理
-/
def check_c434f227a4e4_5 : Rule := ⟨"县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源和规划、生态环境、住房城乡建设、城市管理综合行政执法、交通运输、农业农村、市场监督管理、行政审批、税务等部门", .instruction, "按照职责分工", "做好本行政区域内水资源开发、利用、节约和保护等相关工作"⟩
theorem rule_c434f227a4e4_5 (e : Evidence) :
    review check_c434f227a4e4_5 e = .missing ↔ gap check_c434f227a4e4_5 e :=
  gap_iff check_c434f227a4e4_5 e
example : tests check_c434f227a4e4_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第四条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、林业、文化和旅游、应急管理、行政审批、园林等部门应当按照各自职责，做好河道管理的相关工作。
依明示要求办理
-/
def check_9f9076951686_4 : Rule := ⟨"发展改革、公安、财政、自然资源和规划、生态环境、住房和城乡建设、城市管理、交通运输、农业农村、林业、文化和旅游、应急管理、行政审批、园林等部门", .instruction, "按照各自职责", "做好河道管理的相关工作"⟩
theorem rule_9f9076951686_4 (e : Evidence) :
    review check_9f9076951686_4 e = .missing ↔ gap check_9f9076951686_4 e :=
  gap_iff check_9f9076951686_4 e
example : tests check_9f9076951686_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第十二条（节选）　市、县级水行政主管部门应当根据河道专业规划和河道实际状况，制定河道年度治理计划，
根据实际情况办理
-/
def check_9f9076951686_12 : Rule := ⟨"市、县级水行政主管部门", .circumstance, "根据河道专业规划和河道实际状况", "制定河道年度治理计划"⟩
theorem rule_9f9076951686_12 (e : Evidence) :
    review check_9f9076951686_12 e = .missing ↔ gap check_9f9076951686_12 e :=
  gap_iff check_9f9076951686_12 e
example : tests check_9f9076951686_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第十三条（节选）　生活垃圾分类处理设施建设应当结合生活垃圾产生量预测和成分特点，统筹生活垃圾分类处置流量、流向，
结合特定情况办理
-/
def check_675c1008128c_13 : Rule := ⟨"生活垃圾分类处理设施建设", .consider, "结合生活垃圾产生量预测和成分特点", "统筹生活垃圾分类处置流量、流向"⟩
theorem rule_675c1008128c_13 (e : Evidence) :
    review check_675c1008128c_13 e = .missing ↔ gap check_675c1008128c_13 e :=
  gap_iff check_675c1008128c_13 e
example : tests check_675c1008128c_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第十九条（节选）　市发展和改革、财政、工业和信息化、市场监督管理、商务、文化旅游、农业农村、机关事务管理等部门应当根据各自职责，制定符合行业特点的生活垃圾减量政策和措施。
依明示要求办理
-/
def check_675c1008128c_19 : Rule := ⟨"市发展和改革、财政、工业和信息化、市场监督管理、商务、文化旅游、农业农村、机关事务管理等部门", .instruction, "根据各自职责", "制定符合行业特点的生活垃圾减量政策和措施"⟩
theorem rule_675c1008128c_19 (e : Evidence) :
    review check_675c1008128c_19 e = .missing ↔ gap check_675c1008128c_19 e :=
  gap_iff check_675c1008128c_19 e
example : tests check_675c1008128c_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第六条（节选）　自然资源和规划、公安、交通运输、住房建设、市场监督管理、生态环境和林业等有关部门，应当按照各自职责，做好西柏坡红色旅游区保护管理相关工作。
依明示要求办理
-/
def check_529e4f948d9e_6 : Rule := ⟨"自然资源和规划、公安、交通运输、住房建设、市场监督管理、生态环境和林业等有关部门，", .instruction, "按照各自职责", "做好西柏坡红色旅游区保护管理相关工作"⟩
theorem rule_529e4f948d9e_6 (e : Evidence) :
    review check_529e4f948d9e_6 e = .missing ↔ gap check_529e4f948d9e_6 e :=
  gap_iff check_529e4f948d9e_6 e
example : tests check_529e4f948d9e_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
