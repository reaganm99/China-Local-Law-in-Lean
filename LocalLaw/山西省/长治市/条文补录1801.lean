import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第十八条（节选）　县（区）人民政府应当根据区域煤炭消费总量控制目标，制定本地区煤炭消费总量控制计划并组织实施。
根据实际情况办理
-/
def check_7d1c0d672e3e_18 : Rule := ⟨"县（区）人民政府", .circumstance, "根据区域煤炭消费总量控制目标", "制定本地区煤炭消费总量控制计划并组织实施"⟩
theorem rule_7d1c0d672e3e_18 (e : Evidence) :
    review check_7d1c0d672e3e_18 e = .missing ↔ gap check_7d1c0d672e3e_18 e :=
  gap_iff check_7d1c0d672e3e_18 e
example : tests check_7d1c0d672e3e_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第二十一条（节选）　市、县（区）人民政府应当按照主体功能区规划和环境保护要求，制定规划，
依明示要求办理
-/
def check_7d1c0d672e3e_21 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照主体功能区规划和环境保护要求", "制定规划"⟩
theorem rule_7d1c0d672e3e_21 (e : Evidence) :
    review check_7d1c0d672e3e_21 e = .missing ↔ gap check_7d1c0d672e3e_21 e :=
  gap_iff check_7d1c0d672e3e_21 e
example : tests check_7d1c0d672e3e_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第十四条（节选）　漳河流域生态修复与保护规划，应当按照国土空间规划要求，统筹考虑流域水资源和水环境承载能力，
依明示要求办理
-/
def check_c4f8107887d8_14 : Rule := ⟨"漳河流域生态修复与保护规划，", .instruction, "按照国土空间规划要求", "统筹考虑流域水资源和水环境承载能力"⟩
theorem rule_c4f8107887d8_14 (e : Evidence) :
    review check_c4f8107887d8_14 e = .missing ↔ gap check_c4f8107887d8_14 e :=
  gap_iff check_c4f8107887d8_14 e
example : tests check_c4f8107887d8_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十六条（节选）　县（区）人民政府应当按照流域生态修复与保护规划，制定漳河流域农村生活污水治理专项规划和农村生活污水处理设施建设方案，
依明示要求办理
-/
def check_c4f8107887d8_26 : Rule := ⟨"县（区）人民政府", .instruction, "按照流域生态修复与保护规划", "制定漳河流域农村生活污水治理专项规划和农村生活污水处理设施建设方案"⟩
theorem rule_c4f8107887d8_26 (e : Evidence) :
    review check_c4f8107887d8_26 e = .missing ↔ gap check_c4f8107887d8_26 e :=
  gap_iff check_c4f8107887d8_26 e
example : tests check_c4f8107887d8_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十五条（节选）　市、县（区）人民政府应当按照水土保持规划，采取封育保护、植树种草等措施，
依明示要求办理
-/
def check_c4f8107887d8_35 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照水土保持规划", "采取封育保护、植树种草等措施"⟩
theorem rule_c4f8107887d8_35 (e : Evidence) :
    review check_c4f8107887d8_35 e = .missing ↔ gap check_c4f8107887d8_35 e :=
  gap_iff check_c4f8107887d8_35 e
example : tests check_c4f8107887d8_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十七条（节选）　市、县（区）人民政府应当根据市容环境卫生专项规划，制定并组织实施生活垃圾分类收集、运输、处理设施的年度建设计划。
依明示要求办理
-/
def check_49cfae28f287_17 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据市容环境卫生专项规划", "制定并组织实施生活垃圾分类收集、运输、处理设施的年度建设计划"⟩
theorem rule_49cfae28f287_17 (e : Evidence) :
    review check_49cfae28f287_17 e = .missing ↔ gap check_49cfae28f287_17 e :=
  gap_iff check_49cfae28f287_17 e
example : tests check_49cfae28f287_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十九条（节选）　市、县（区）人民政府应当按照市容环境卫生专项规划，统筹组织生活垃圾处理基础设施建设，
依明示要求办理
-/
def check_49cfae28f287_19 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照市容环境卫生专项规划", "统筹组织生活垃圾处理基础设施建设"⟩
theorem rule_49cfae28f287_19 (e : Evidence) :
    review check_49cfae28f287_19 e = .missing ↔ gap check_49cfae28f287_19 e :=
  gap_iff check_49cfae28f287_19 e
example : tests check_49cfae28f287_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第四条（节选）　市、县（区）人民政府应当按照属地管理和谁主管、谁负责的原则，建立健全政府及其相关部门与同级见义勇为主管机构间的协调配合工作机制，
依明示要求办理
-/
def check_510a1c28f8af_4 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照属地管理和谁主管、谁负责的原则", "建立健全政府及其相关部门与同级见义勇为主管机构间的协调配合工作机制"⟩
theorem rule_510a1c28f8af_4 (e : Evidence) :
    review check_510a1c28f8af_4 e = .missing ↔ gap check_510a1c28f8af_4 e :=
  gap_iff check_510a1c28f8af_4 e
example : tests check_510a1c28f8af_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第五条（节选）　财政、民政、人力资源和社会保障、公安、卫生健康、司法行政、教育、住房和城乡建设、文化和旅游、退役军人事务、应急管理、市场监管、税务等有关部门和机构，应当按照各自职责，做好见义勇为人员奖励和保障的相关工作。
依明示要求办理
-/
def check_510a1c28f8af_5 : Rule := ⟨"财政、民政、人力资源和社会保障、公安、卫生健康、司法行政、教育、住房和城乡建设、文化和旅游、退役军人事务、应急管理、市场监管、税务等有关部门和机构，", .instruction, "按照各自职责", "做好见义勇为人员奖励和保障的相关工作"⟩
theorem rule_510a1c28f8af_5 (e : Evidence) :
    review check_510a1c28f8af_5 e = .missing ↔ gap check_510a1c28f8af_5 e :=
  gap_iff check_510a1c28f8af_5 e
example : tests check_510a1c28f8af_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
