import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第六条（节选）　自然资源和规划、发展改革、工业和信息化、住房城乡建设、交通运输、水行政、农业农村、城市管理、市场监管、应急管理等有关部门，应当按照各自的职责，协同做好古黄河、马陵河、西民便河水环境保护工作。
依明示要求办理
-/
def check_5dc8c9ed18b2_6 : Rule := ⟨"自然资源和规划、发展改革、工业和信息化、住房城乡建设、交通运输、水行政、农业农村、城市管理、市场监管、应急管理等有关部门，", .instruction, "按照各自的职责", "协同做好古黄河、马陵河、西民便河水环境保护工作"⟩
theorem rule_5dc8c9ed18b2_6 (e : Evidence) :
    review check_5dc8c9ed18b2_6 e = .missing ↔ gap check_5dc8c9ed18b2_6 e :=
  gap_iff check_5dc8c9ed18b2_6 e
example : tests check_5dc8c9ed18b2_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第二十四条（节选）　市、有关县（区）人民政府应当根据水环境保护的需要，确定古黄河、马陵河、西民便河的保洁、清淤以及截污等责任单位。
根据实际情况办理
-/
def check_5dc8c9ed18b2_24 : Rule := ⟨"市、有关县（区）人民政府", .circumstance, "根据水环境保护的需要", "确定古黄河、马陵河、西民便河的保洁、清淤以及截污等责任单位"⟩
theorem rule_5dc8c9ed18b2_24 (e : Evidence) :
    review check_5dc8c9ed18b2_24 e = .missing ↔ gap check_5dc8c9ed18b2_24 e :=
  gap_iff check_5dc8c9ed18b2_24 e
example : tests check_5dc8c9ed18b2_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第九条（节选）　市、县自然资源和规划主管部门应当根据国土空间规划，组织编制管线综合规划，
依明示要求办理
-/
def check_2321b96cf4fd_9 : Rule := ⟨"市、县自然资源和规划主管部门", .instruction, "根据国土空间规划", "组织编制管线综合规划"⟩
theorem rule_2321b96cf4fd_9 (e : Evidence) :
    review check_2321b96cf4fd_9 e = .missing ↔ gap check_2321b96cf4fd_9 e :=
  gap_iff check_2321b96cf4fd_9 e
example : tests check_2321b96cf4fd_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当按照国家和省有关规定，规范设置大运河文化遗产保护标识和界桩。
依明示要求办理
-/
def check_d5a0f0e57234_14 : Rule := ⟨"市、县（区）人民政府及其有关部门", .instruction, "按照国家和省有关规定", "规范设置大运河文化遗产保护标识和界桩"⟩
theorem rule_d5a0f0e57234_14 (e : Evidence) :
    review check_d5a0f0e57234_14 e = .missing ↔ gap check_d5a0f0e57234_14 e :=
  gap_iff check_d5a0f0e57234_14 e
example : tests check_d5a0f0e57234_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十四条（节选）　外卖平台、剧本娱乐、电竞酒店等新兴行业、领域的生产经营单位应当根据本行业、领域的特点，建立健全并落实全员安全生产责任制，
根据实际情况办理
-/
def check_e7605cb52c4c_34 : Rule := ⟨"外卖平台、剧本娱乐、电竞酒店等新兴行业、领域的生产经营单位", .circumstance, "根据本行业、领域的特点", "建立健全并落实全员安全生产责任制"⟩
theorem rule_e7605cb52c4c_34 (e : Evidence) :
    review check_e7605cb52c4c_34 e = .missing ↔ gap check_e7605cb52c4c_34 e :=
  gap_iff check_e7605cb52c4c_34 e
example : tests check_e7605cb52c4c_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第五条（节选）　开发区（园区）、旅游度假区管理机构应当按照市、县（区）人民政府规定的职责，做好本区域内的扬尘污染防治工作。
依明示要求办理
-/
def check_b1c05b6a9296_5 : Rule := ⟨"开发区（园区）、旅游度假区管理机构", .instruction, "按照市、县（区）人民政府规定的职责", "做好本区域内的扬尘污染防治工作"⟩
theorem rule_b1c05b6a9296_5 (e : Evidence) :
    review check_b1c05b6a9296_5 e = .missing ↔ gap check_b1c05b6a9296_5 e :=
  gap_iff check_b1c05b6a9296_5 e
example : tests check_b1c05b6a9296_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第六条（节选）　有关部门、人民团体和具有管理公共事务职能的组织应当按照各自职责，共同做好文明行为促进工作。
依明示要求办理
-/
def check_8c9cd573149f_6 : Rule := ⟨"有关部门、人民团体和具有管理公共事务职能的组织", .instruction, "按照各自职责", "共同做好文明行为促进工作"⟩
theorem rule_8c9cd573149f_6 (e : Evidence) :
    review check_8c9cd573149f_6 e = .missing ↔ gap check_8c9cd573149f_6 e :=
  gap_iff check_8c9cd573149f_6 e
example : tests check_8c9cd573149f_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第三十四条（节选）　市、县（区）人民政府应当根据文明行为促进工作的实际需要和有关部门的职责，建立由各有关部门共同参与、协同配合的违法行为信息共享和执法合作工作机制。
依明示要求办理
-/
def check_8c9cd573149f_34 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据文明行为促进工作的实际需要和有关部门的职责", "建立由各有关部门共同参与、协同配合的违法行为信息共享和执法合作工作机制"⟩
theorem rule_8c9cd573149f_34 (e : Evidence) :
    review check_8c9cd573149f_34 e = .missing ↔ gap check_8c9cd573149f_34 e :=
  gap_iff check_8c9cd573149f_34 e
example : tests check_8c9cd573149f_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第六条（节选）　市、县（区）人民政府应当按照地下水保护利用工作要求，依法落实生态环境保护目标责任制和考核评价制度。
依明示要求办理
-/
def check_ec398fad8ef5_6 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照地下水保护利用工作要求", "依法落实生态环境保护目标责任制和考核评价制度"⟩
theorem rule_ec398fad8ef5_6 (e : Evidence) :
    review check_ec398fad8ef5_6 e = .missing ↔ gap check_ec398fad8ef5_6 e :=
  gap_iff check_ec398fad8ef5_6 e
example : tests check_ec398fad8ef5_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当根据本区域内湿地保护需要，配合有关部门开展湿地巡护工作，
根据实际情况办理
-/
def check_9c2b30aeec61_29 : Rule := ⟨"乡镇人民政府、街道办事处", .circumstance, "根据本区域内湿地保护需要", "配合有关部门开展湿地巡护工作"⟩
theorem rule_9c2b30aeec61_29 (e : Evidence) :
    review check_9c2b30aeec61_29 e = .missing ↔ gap check_9c2b30aeec61_29 e :=
  gap_iff check_9c2b30aeec61_29 e
example : tests check_9c2b30aeec61_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第二十条（节选）　农业农村、商务、市场监督管理等部门应当按照职责，加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理，
依明示要求办理
-/
def check_3d363891cc18_20 : Rule := ⟨"农业农村、商务、市场监督管理等部门", .instruction, "按照职责", "加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理"⟩
theorem rule_3d363891cc18_20 (e : Evidence) :
    review check_3d363891cc18_20 e = .missing ↔ gap check_3d363891cc18_20 e :=
  gap_iff check_3d363891cc18_20 e
example : tests check_3d363891cc18_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当按照长三角区域一体化发展、淮海经济区协同发展等重大战略要求，加强区域电子商务产业发展的交流合作，
依明示要求办理
-/
def check_6b46de890ed9_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", .instruction, "按照长三角区域一体化发展、淮海经济区协同发展等重大战略要求", "加强区域电子商务产业发展的交流合作"⟩
theorem rule_6b46de890ed9_6 (e : Evidence) :
    review check_6b46de890ed9_6 e = .missing ↔ gap check_6b46de890ed9_6 e :=
  gap_iff check_6b46de890ed9_6 e
example : tests check_6b46de890ed9_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十六条（节选）　公共信用信息提供单位、市场信用信息提供单位和公共信用信息工作机构应当按照国家和省有关规定，建立健全和严格执行保障信息安全的规章制度，
依明示要求办理
-/
def check_5079ded6f420_26 : Rule := ⟨"公共信用信息提供单位、市场信用信息提供单位和公共信用信息工作机构", .instruction, "按照国家和省有关规定", "建立健全和严格执行保障信息安全的规章制度"⟩
theorem rule_5079ded6f420_26 (e : Evidence) :
    review check_5079ded6f420_26 e = .missing ↔ gap check_5079ded6f420_26 e :=
  gap_iff check_5079ded6f420_26 e
example : tests check_5079ded6f420_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第二十六条（节选）　生态环境、水行政、农业农村等主管部门应当按照各自职责，建立健全骆马湖水环境风险预警机制，
依明示要求办理
-/
def check_2c8c98e524ed_26 : Rule := ⟨"生态环境、水行政、农业农村等主管部门", .instruction, "按照各自职责", "建立健全骆马湖水环境风险预警机制"⟩
theorem rule_2c8c98e524ed_26 (e : Evidence) :
    review check_2c8c98e524ed_26 e = .missing ↔ gap check_2c8c98e524ed_26 e :=
  gap_iff check_2c8c98e524ed_26 e
example : tests check_2c8c98e524ed_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
