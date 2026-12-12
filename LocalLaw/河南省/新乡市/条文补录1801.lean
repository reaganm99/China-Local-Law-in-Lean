import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文节选
第八条（节选）　市、县（市）人民政府应当按照国家和省有关规定，科学确定城区中小学校、幼儿园的服务半径、建设数量及规模。
依明示要求办理
-/
def check_bc5d833a08e2_8 : Rule := ⟨"市、县（市）人民政府", .instruction, "按照国家和省有关规定", "科学确定城区中小学校、幼儿园的服务半径、建设数量及规模"⟩
theorem rule_bc5d833a08e2_8 (e : Evidence) :
    review check_bc5d833a08e2_8 e = .missing ↔ gap check_bc5d833a08e2_8 e :=
  gap_iff check_bc5d833a08e2_8 e
example : tests check_bc5d833a08e2_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第十五条（节选）　北部矿山所在地县级人民政府林业部门应当根据生态保护要求，确定适宜进行封山育林的区域，
依明示要求办理
-/
def check_01f1c77c94f8_15 : Rule := ⟨"北部矿山所在地县级人民政府林业部门", .instruction, "根据生态保护要求", "确定适宜进行封山育林的区域"⟩
theorem rule_01f1c77c94f8_15 (e : Evidence) :
    review check_01f1c77c94f8_15 e = .missing ↔ gap check_01f1c77c94f8_15 e :=
  gap_iff check_01f1c77c94f8_15 e
example : tests check_01f1c77c94f8_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十四条（节选）　市、北部矿山所在地县级人民政府应当按照属地管理、分级负责、全面覆盖、职责到人的原则，建立和完善市、县、乡、村四级网格化监管机制，
依明示要求办理
-/
def check_01f1c77c94f8_24 : Rule := ⟨"市、北部矿山所在地县级人民政府", .instruction, "按照属地管理、分级负责、全面覆盖、职责到人的原则", "建立和完善市、县、乡、村四级网格化监管机制"⟩
theorem rule_01f1c77c94f8_24 (e : Evidence) :
    review check_01f1c77c94f8_24 e = .missing ↔ gap check_01f1c77c94f8_24 e :=
  gap_iff check_01f1c77c94f8_24 e
example : tests check_01f1c77c94f8_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十一条（节选）　生态环境、自然资源和规划、水利等有关部门，应当按照卫河水生态环境保护规划，编制本行政区域卫河水生态环境保护实施方案，
依明示要求办理
-/
def check_83843349cb10_21 : Rule := ⟨"生态环境、自然资源和规划、水利等有关部门，", .instruction, "按照卫河水生态环境保护规划", "编制本行政区域卫河水生态环境保护实施方案"⟩
theorem rule_83843349cb10_21 (e : Evidence) :
    review check_83843349cb10_21 e = .missing ↔ gap check_83843349cb10_21 e :=
  gap_iff check_83843349cb10_21 e
example : tests check_83843349cb10_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十八条（节选）　市、卫河流域县级人民政府应当按照卫河水生态环境保护规划，制定卫河农村生活污水治理专项规划。
依明示要求办理
-/
def check_83843349cb10_28 : Rule := ⟨"市、卫河流域县级人民政府", .instruction, "按照卫河水生态环境保护规划", "制定卫河农村生活污水治理专项规划"⟩
theorem rule_83843349cb10_28 (e : Evidence) :
    review check_83843349cb10_28 e = .missing ↔ gap check_83843349cb10_28 e :=
  gap_iff check_83843349cb10_28 e
example : tests check_83843349cb10_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十九条（节选）　市、卫河流域县级人民政府农业农村部门和其他有关部门应当根据流域内农业生产需要，加大科技投入，
根据实际情况办理
-/
def check_83843349cb10_29 : Rule := ⟨"市、卫河流域县级人民政府农业农村部门和其他有关部门", .circumstance, "根据流域内农业生产需要", "加大科技投入"⟩
theorem rule_83843349cb10_29 (e : Evidence) :
    review check_83843349cb10_29 e = .missing ↔ gap check_83843349cb10_29 e :=
  gap_iff check_83843349cb10_29 e
example : tests check_83843349cb10_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第三十八条（节选）　市、卫河流域县级人民政府自然资源和规划部门应当按照国家、省有关规定，依法做好河道管理范围的确权登记工作。
依明示要求办理
-/
def check_83843349cb10_38 : Rule := ⟨"市、卫河流域县级人民政府自然资源和规划部门", .instruction, "按照国家、省有关规定", "依法做好河道管理范围的确权登记工作"⟩
theorem rule_83843349cb10_38 (e : Evidence) :
    review check_83843349cb10_38 e = .missing ↔ gap check_83843349cb10_38 e :=
  gap_iff check_83843349cb10_38 e
example : tests check_83843349cb10_38 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十条（节选）　编制城市绿地系统规划应当根据本市、县（市）城市特点，确定城市绿化目标和布局，
根据实际情况办理
-/
def check_bb090d543ca6_10 : Rule := ⟨"编制城市绿地系统规划", .circumstance, "根据本市、县（市）城市特点", "确定城市绿化目标和布局"⟩
theorem rule_bb090d543ca6_10 (e : Evidence) :
    review check_bb090d543ca6_10 e = .missing ↔ gap check_bb090d543ca6_10 e :=
  gap_iff check_bb090d543ca6_10 e
example : tests check_bb090d543ca6_10 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第十一条（节选）　市、县（市、区）人民政府应当根据城市绿地系统规划，编制年度建设计划，
依明示要求办理
-/
def check_bb090d543ca6_11 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据城市绿地系统规划", "编制年度建设计划"⟩
theorem rule_bb090d543ca6_11 (e : Evidence) :
    review check_bb090d543ca6_11 e = .missing ↔ gap check_bb090d543ca6_11 e :=
  gap_iff check_bb090d543ca6_11 e
example : tests check_bb090d543ca6_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当根据实际需要，组织开展以除尘清洁为主要内容的城市清洁活动，
根据实际情况办理
-/
def check_91996095d3f3_31 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据实际需要", "组织开展以除尘清洁为主要内容的城市清洁活动"⟩
theorem rule_91996095d3f3_31 (e : Evidence) :
    review check_91996095d3f3_31 e = .missing ↔ gap check_91996095d3f3_31 e :=
  gap_iff check_91996095d3f3_31 e
example : tests check_91996095d3f3_31 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778
原文节选
第二十二条（节选）　市、县（市）、区精神文明建设指导委员会办事机构应当根据不文明行为重点治理清单制定工作方案，协调相关部门建立治理协作联动机制，
依明示要求办理
-/
def check_7455332e5ef5_22 : Rule := ⟨"市、县（市）、区精神文明建设指导委员会办事机构", .instruction, "根据不文明行为重点治理清单制定工作方案", "协调相关部门建立治理协作联动机制"⟩
theorem rule_7455332e5ef5_22 (e : Evidence) :
    review check_7455332e5ef5_22 e = .missing ↔ gap check_7455332e5ef5_22 e :=
  gap_iff check_7455332e5ef5_22 e
example : tests check_7455332e5ef5_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十五条（节选）　新乡市和卫辉市人民政府应当按照上级流域管理机构、防汛抗旱指挥机构的要求，加强对良相坡、柳围坡蓄滞洪区安全建设工作的领导，
依明示要求办理
-/
def check_1804721f0bae_25 : Rule := ⟨"新乡市和卫辉市人民政府", .instruction, "按照上级流域管理机构、防汛抗旱指挥机构的要求", "加强对良相坡、柳围坡蓄滞洪区安全建设工作的领导"⟩
theorem rule_1804721f0bae_25 (e : Evidence) :
    review check_1804721f0bae_25 e = .missing ↔ gap check_1804721f0bae_25 e :=
  gap_iff check_1804721f0bae_25 e
example : tests check_1804721f0bae_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
