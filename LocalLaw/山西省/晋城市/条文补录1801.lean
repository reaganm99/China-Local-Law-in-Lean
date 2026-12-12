import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第九条（节选）　市、县（市）人民政府在组织编制和调整国民经济和社会发展规划、城乡总体规划、土地利用总体规划时，应当结合公众出行需求，统筹城乡公共交通发展布局、功能分区和用地配置。
结合特定情况办理
-/
def check_efc1c5e5ae5d_9 : Rule := ⟨"市、县（市）人民政府在组织编制和调整国民经济和社会发展规划、城乡总体规划、土地利用总体规划时，", .consider, "结合公众出行需求", "统筹城乡公共交通发展布局、功能分区和用地配置"⟩
theorem rule_efc1c5e5ae5d_9 (e : Evidence) :
    review check_efc1c5e5ae5d_9 e = .missing ↔ gap check_efc1c5e5ae5d_9 e :=
  gap_iff check_efc1c5e5ae5d_9 e
example : tests check_efc1c5e5ae5d_9 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当根据城市发展规模，同步加强步行、自行车等城市慢行系统规划和建设，
根据实际情况办理
-/
def check_efc1c5e5ae5d_21 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据城市发展规模", "同步加强步行、自行车等城市慢行系统规划和建设"⟩
theorem rule_efc1c5e5ae5d_21 (e : Evidence) :
    review check_efc1c5e5ae5d_21 e = .missing ↔ gap check_efc1c5e5ae5d_21 e :=
  gap_iff check_efc1c5e5ae5d_21 e
example : tests check_efc1c5e5ae5d_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第四十六条（节选）　县（市、区）人民政府应当按照国家和省、市的有关规定，健全完善经济困难的高龄和失能老年人补贴制度，
依明示要求办理
-/
def check_63739f6a5d7f_46 : Rule := ⟨"县（市、区）人民政府", .instruction, "按照国家和省、市的有关规定", "健全完善经济困难的高龄和失能老年人补贴制度"⟩
theorem rule_63739f6a5d7f_46 (e : Evidence) :
    review check_63739f6a5d7f_46 e = .missing ↔ gap check_63739f6a5d7f_46 e :=
  gap_iff check_63739f6a5d7f_46 e
example : tests check_63739f6a5d7f_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第九条（节选）　县（市、区）人民政府应当根据国土空间规划，统筹安排农村自建房的布局和风貌，
依明示要求办理
-/
def check_f22978287496_9 : Rule := ⟨"县（市、区）人民政府", .instruction, "根据国土空间规划", "统筹安排农村自建房的布局和风貌"⟩
theorem rule_f22978287496_9 (e : Evidence) :
    review check_f22978287496_9 e = .missing ↔ gap check_f22978287496_9 e :=
  gap_iff check_f22978287496_9 e
example : tests check_f22978287496_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第三十二条（节选）　有关机关、组织应当根据代表团的要求，派人介绍有关情况。
依明示要求办理
-/
def check_a4984693d1e8_32 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍有关情况"⟩
theorem rule_a4984693d1e8_32 (e : Evidence) :
    review check_a4984693d1e8_32 e = .missing ↔ gap check_a4984693d1e8_32 e :=
  gap_iff check_a4984693d1e8_32 e
example : tests check_a4984693d1e8_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第十六条（节选）　市、县（市、区）人民政府城市绿化主管部门应当根据本地气候、土壤等自然条件，编制树种规划。
根据实际情况办理
-/
def check_2d6f0502d85c_16 : Rule := ⟨"市、县（市、区）人民政府城市绿化主管部门", .circumstance, "根据本地气候、土壤等自然条件", "编制树种规划"⟩
theorem rule_2d6f0502d85c_16 (e : Evidence) :
    review check_2d6f0502d85c_16 e = .missing ↔ gap check_2d6f0502d85c_16 e :=
  gap_iff check_2d6f0502d85c_16 e
example : tests check_2d6f0502d85c_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市民宿促进与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196ad88f07f354b
原文节选
第十八条（节选）　开办民宿应当按照国家和本省有关规定，依法办理营业执照、特种行业许可证和卫生许可证。
依明示要求办理
-/
def check_2f93ba61a67d_18 : Rule := ⟨"开办民宿", .instruction, "按照国家和本省有关规定", "依法办理营业执照、特种行业许可证和卫生许可证"⟩
theorem rule_2f93ba61a67d_18 (e : Evidence) :
    review check_2f93ba61a67d_18 e = .missing ↔ gap check_2f93ba61a67d_18 e :=
  gap_iff check_2f93ba61a67d_18 e
example : tests check_2f93ba61a67d_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第十七条（节选）　沁河流域生态保护与修复规划应当按照国土空间规划要求，统筹考虑流域水资源和水环境承载能力，
依明示要求办理
-/
def check_597826c4111f_17 : Rule := ⟨"沁河流域生态保护与修复规划", .instruction, "按照国土空间规划要求", "统筹考虑流域水资源和水环境承载能力"⟩
theorem rule_597826c4111f_17 (e : Evidence) :
    review check_597826c4111f_17 e = .missing ↔ gap check_597826c4111f_17 e :=
  gap_iff check_597826c4111f_17 e
example : tests check_597826c4111f_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第四十条（节选）　市、县（市、区）人民政府应当按照水土保持规划，采取封育保护、植树种草等措施，
依明示要求办理
-/
def check_597826c4111f_40 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照水土保持规划", "采取封育保护、植树种草等措施"⟩
theorem rule_597826c4111f_40 (e : Evidence) :
    review check_597826c4111f_40 e = .missing ↔ gap check_597826c4111f_40 e :=
  gap_iff check_597826c4111f_40 e
example : tests check_597826c4111f_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第七条（节选）　发展和改革、财政、生态环境、商务、教育、住房和城乡建设、规划和自然资源、农业农村、市场监督、卫生健康、文化和旅游等部门应当按照职责分工，协同做好生活垃圾分类管理相关工作。
依明示要求办理
-/
def check_f9da8cd4ec11_7 : Rule := ⟨"发展和改革、财政、生态环境、商务、教育、住房和城乡建设、规划和自然资源、农业农村、市场监督、卫生健康、文化和旅游等部门", .instruction, "按照职责分工", "协同做好生活垃圾分类管理相关工作"⟩
theorem rule_f9da8cd4ec11_7 (e : Evidence) :
    review check_f9da8cd4ec11_7 e = .missing ↔ gap check_f9da8cd4ec11_7 e :=
  gap_iff check_f9da8cd4ec11_7 e
example : tests check_f9da8cd4ec11_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据生活垃圾治理专项规划，制定并组织实施生活垃圾分类收集、转运、处理设施的年度建设计划。
依明示要求办理
-/
def check_f9da8cd4ec11_14 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据生活垃圾治理专项规划", "制定并组织实施生活垃圾分类收集、转运、处理设施的年度建设计划"⟩
theorem rule_f9da8cd4ec11_14 (e : Evidence) :
    review check_f9da8cd4ec11_14 e = .missing ↔ gap check_f9da8cd4ec11_14 e :=
  gap_iff check_f9da8cd4ec11_14 e
example : tests check_f9da8cd4ec11_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第十六条（节选）　市、县（市、区）人民政府应当按照生活垃圾治理专项规划，统筹组织建设生活垃圾收集、转运、处理基础设施，
依明示要求办理
-/
def check_f9da8cd4ec11_16 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照生活垃圾治理专项规划", "统筹组织建设生活垃圾收集、转运、处理基础设施"⟩
theorem rule_f9da8cd4ec11_16 (e : Evidence) :
    review check_f9da8cd4ec11_16 e = .missing ↔ gap check_f9da8cd4ec11_16 e :=
  gap_iff check_f9da8cd4ec11_16 e
example : tests check_f9da8cd4ec11_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《晋城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f733dcad0f08
原文节选
第二十条（节选）　其他居住区应当根据实际需要，配套建设符合生活垃圾分类要求的垃圾房，
根据实际情况办理
-/
def check_f9da8cd4ec11_20 : Rule := ⟨"其他居住区", .circumstance, "根据实际需要", "配套建设符合生活垃圾分类要求的垃圾房"⟩
theorem rule_f9da8cd4ec11_20 (e : Evidence) :
    review check_f9da8cd4ec11_20 e = .missing ↔ gap check_f9da8cd4ec11_20 e :=
  gap_iff check_f9da8cd4ec11_20 e
example : tests check_f9da8cd4ec11_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
