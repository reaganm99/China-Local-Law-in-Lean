import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第十一条（节选）　市、县级人民政府应当根据地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准，合理确定本行政区域内地下水取水工程布局。
依明示要求办理
-/
def check_c03a27a1bde6_11 : Rule := ⟨"市、县级人民政府", .instruction, "根据地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准", "合理确定本行政区域内地下水取水工程布局"⟩
theorem rule_c03a27a1bde6_11 (e : Evidence) :
    review check_c03a27a1bde6_11 e = .missing ↔ gap check_c03a27a1bde6_11 e :=
  gap_iff check_c03a27a1bde6_11 e
example : tests check_c03a27a1bde6_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十五条（节选）　市、县（市、区）人民政府城市供水行政主管部门应当根据城市供水专项规划，编制城市水厂、供水管网等供水设施建设和改造的年度计划，
依明示要求办理
-/
def check_08883c70dd4b_15 : Rule := ⟨"市、县（市、区）人民政府城市供水行政主管部门", .instruction, "根据城市供水专项规划", "编制城市水厂、供水管网等供水设施建设和改造的年度计划"⟩
theorem rule_08883c70dd4b_15 (e : Evidence) :
    review check_08883c70dd4b_15 e = .missing ↔ gap check_08883c70dd4b_15 e :=
  gap_iff check_08883c70dd4b_15 e
example : tests check_08883c70dd4b_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第六条（节选）　市、县（市、区）人民政府应当结合本地实际情况，积极推行环境卫生作业用工制度的改革。
结合特定情况办理
-/
def check_9967c2792ecc_6 : Rule := ⟨"市、县（市、区）人民政府", .consider, "结合本地实际情况", "积极推行环境卫生作业用工制度的改革"⟩
theorem rule_9967c2792ecc_6 (e : Evidence) :
    review check_9967c2792ecc_6 e = .missing ↔ gap check_9967c2792ecc_6 e :=
  gap_iff check_9967c2792ecc_6 e
example : tests check_9967c2792ecc_6 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第三十二条（节选）　新区开发、旧区改造、道路新建、改建，应当按照国家有关规定和城市环境卫生专业规划，配套建设公共厕所及生活废弃物的清扫、收集、运输和处理等环境卫生设施，
依明示要求办理
-/
def check_9967c2792ecc_32 : Rule := ⟨"新区开发、旧区改造、道路新建、改建，", .instruction, "按照国家有关规定和城市环境卫生专业规划", "配套建设公共厕所及生活废弃物的清扫、收集、运输和处理等环境卫生设施"⟩
theorem rule_9967c2792ecc_32 (e : Evidence) :
    review check_9967c2792ecc_32 e = .missing ↔ gap check_9967c2792ecc_32 e :=
  gap_iff check_9967c2792ecc_32 e
example : tests check_9967c2792ecc_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第十五条（节选）　市人民政府应当根据国家和省有关要求，建立海绵城市建设豁免清单制度，
依明示要求办理
-/
def check_a9f786702985_15 : Rule := ⟨"市人民政府", .instruction, "根据国家和省有关要求", "建立海绵城市建设豁免清单制度"⟩
theorem rule_a9f786702985_15 (e : Evidence) :
    review check_a9f786702985_15 e = .missing ↔ gap check_a9f786702985_15 e :=
  gap_iff check_a9f786702985_15 e
example : tests check_a9f786702985_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第十一条（节选）　人民法院审理物业纠纷案件，应当根据自愿合法原则，做好诉前和诉讼中调解工作，
依明示要求办理
-/
def check_56d1cfab6dd6_11 : Rule := ⟨"人民法院审理物业纠纷案件，", .instruction, "根据自愿合法原则", "做好诉前和诉讼中调解工作"⟩
theorem rule_56d1cfab6dd6_11 (e : Evidence) :
    review check_56d1cfab6dd6_11 e = .missing ↔ gap check_56d1cfab6dd6_11 e :=
  gap_iff check_56d1cfab6dd6_11 e
example : tests check_56d1cfab6dd6_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十八条（节选）　工会、共青团、妇联等人民团体应当结合工作特点，加强对职工、青少年、妇女等群体的生态环境教育。
结合特定情况办理
-/
def check_64c2593cbcf4_18 : Rule := ⟨"工会、共青团、妇联等人民团体", .consider, "结合工作特点", "加强对职工、青少年、妇女等群体的生态环境教育"⟩
theorem rule_64c2593cbcf4_18 (e : Evidence) :
    review check_64c2593cbcf4_18 e = .missing ↔ gap check_64c2593cbcf4_18 e :=
  gap_iff check_64c2593cbcf4_18 e
example : tests check_64c2593cbcf4_18 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
