import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《亳州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcc4d61b8c
原文节选
第十一条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_e7a6107746f6_11 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_e7a6107746f6_11 (e : Evidence) :
    review check_e7a6107746f6_11 e = .missing ↔ gap check_e7a6107746f6_11 e :=
  gap_iff check_e7a6107746f6_11 e
example : tests check_e7a6107746f6_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三十条（节选）　市物业管理主管部门应当结合实际，适时调整专项维修资金交存标准，
结合特定情况办理
-/
def check_fc821af5943a_30 : Rule := ⟨"市物业管理主管部门", .consider, "结合实际", "适时调整专项维修资金交存标准"⟩
theorem rule_fc821af5943a_30 (e : Evidence) :
    review check_fc821af5943a_30 e = .missing ↔ gap check_fc821af5943a_30 e :=
  gap_iff check_fc821af5943a_30 e
example : tests check_fc821af5943a_30 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第六条（节选）　公安机关交通管理、住房城乡建设等相关部门应当根据城市道路实际，科学合理设置辅道。
根据实际情况办理
-/
def check_cec91aac5cfd_6 : Rule := ⟨"公安机关交通管理、住房城乡建设等相关部门", .circumstance, "根据城市道路实际", "科学合理设置辅道"⟩
theorem rule_cec91aac5cfd_6 (e : Evidence) :
    review check_cec91aac5cfd_6 e = .missing ↔ gap check_cec91aac5cfd_6 e :=
  gap_iff check_cec91aac5cfd_6 e
example : tests check_cec91aac5cfd_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《亳州市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560aef4893e8f
原文节选
第十八条（节选）　市、县（区）人民政府应当根据城市道路通行、停放设施资源、公众出行需求等情况，建立互联网租赁非机动车投放、运行监管机制，
根据实际情况办理
-/
def check_cec91aac5cfd_18 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据城市道路通行、停放设施资源、公众出行需求等情况", "建立互联网租赁非机动车投放、运行监管机制"⟩
theorem rule_cec91aac5cfd_18 (e : Evidence) :
    review check_cec91aac5cfd_18 e = .missing ↔ gap check_cec91aac5cfd_18 e :=
  gap_iff check_cec91aac5cfd_18 e
example : tests check_cec91aac5cfd_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第五条（节选）　发展改革、财政、自然资源和规划、住房城乡建设、人力资源社会保障、医疗保障、教育、市场监管、应急管理、文化旅游体育、消防救援等部门和人民团体、企业事业单位、社会组织应当按照各自职责，做好居家养老服务相关工作。
依明示要求办理
-/
def check_6008dd937911_5 : Rule := ⟨"发展改革、财政、自然资源和规划、住房城乡建设、人力资源社会保障、医疗保障、教育、市场监管、应急管理、文化旅游体育、消防救援等部门和人民团体、企业事业单位、社会组织", .instruction, "按照各自职责", "做好居家养老服务相关工作"⟩
theorem rule_6008dd937911_5 (e : Evidence) :
    review check_6008dd937911_5 e = .missing ↔ gap check_6008dd937911_5 e :=
  gap_iff check_6008dd937911_5 e
example : tests check_6008dd937911_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《亳州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d640f14136c
原文节选
第十五条（节选）　市、县（区）人民政府应当按照国家和省有关规定，开展养老服务需求评估，
依明示要求办理
-/
def check_6008dd937911_15 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家和省有关规定", "开展养老服务需求评估"⟩
theorem rule_6008dd937911_15 (e : Evidence) :
    review check_6008dd937911_15 e = .missing ↔ gap check_6008dd937911_15 e :=
  gap_iff check_6008dd937911_15 e
example : tests check_6008dd937911_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《亳州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d2b4fcdb503ad
原文节选
第五条（节选）　市、县（区）旅游主管部门负责本行政区域内促进旅游业发展统筹协调、指导服务、产业发展、监督管理等工作，其他有关部门应当按照各自职责，做好促进旅游业发展工作。
依明示要求办理
-/
def check_a488190405c7_5 : Rule := ⟨"市、县（区）旅游主管部门负责本行政区域内促进旅游业发展统筹协调、指导服务、产业发展、监督管理等工作，其他有关部门", .instruction, "按照各自职责", "做好促进旅游业发展工作"⟩
theorem rule_a488190405c7_5 (e : Evidence) :
    review check_a488190405c7_5 e = .missing ↔ gap check_a488190405c7_5 e :=
  gap_iff check_a488190405c7_5 e
example : tests check_a488190405c7_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
