import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第二十条（节选）　市、区人民政府应当根据山体保护专项规划要求，实施生态保护修复工程，
依明示要求办理
-/
def check_351d3dfb8959_20 : Rule := ⟨"市、区人民政府", .instruction, "根据山体保护专项规划要求", "实施生态保护修复工程"⟩
theorem rule_351d3dfb8959_20 (e : Evidence) :
    review check_351d3dfb8959_20 e = .missing ↔ gap check_351d3dfb8959_20 e :=
  gap_iff check_351d3dfb8959_20 e
example : tests check_351d3dfb8959_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第三十四条（节选）　有关机关、组织应当根据代表团的要求，派人介绍情况。
依明示要求办理
-/
def check_27c17fb32b75_34 : Rule := ⟨"有关机关、组织", .instruction, "根据代表团的要求", "派人介绍情况"⟩
theorem rule_27c17fb32b75_34 (e : Evidence) :
    review check_27c17fb32b75_34 e = .missing ↔ gap check_27c17fb32b75_34 e :=
  gap_iff check_27c17fb32b75_34 e
example : tests check_27c17fb32b75_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第三十二条（节选）　市、县（区）人民政府应当根据保护规划，制定具体实施方案，
依明示要求办理
-/
def check_05671ee0ffd9_32 : Rule := ⟨"市、县（区）人民政府", .instruction, "根据保护规划", "制定具体实施方案"⟩
theorem rule_05671ee0ffd9_32 (e : Evidence) :
    review check_05671ee0ffd9_32 e = .missing ↔ gap check_05671ee0ffd9_32 e :=
  gap_iff check_05671ee0ffd9_32 e
example : tests check_05671ee0ffd9_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十条（节选）　机场、车站、码头等交通集散点和大型商场、农贸市场、文化体育场、广场、城市公园、旅游景点以及其他人流集散场所，应当按照环境卫生设施设置标准，配套设置环境卫生设施。
依明示要求办理
-/
def check_e4c724de63d9_40 : Rule := ⟨"机场、车站、码头等交通集散点和大型商场、农贸市场、文化体育场、广场、城市公园、旅游景点以及其他人流集散场所，", .instruction, "按照环境卫生设施设置标准", "配套设置环境卫生设施"⟩
theorem rule_e4c724de63d9_40 (e : Evidence) :
    review check_e4c724de63d9_40 e = .missing ↔ gap check_e4c724de63d9_40 e :=
  gap_iff check_e4c724de63d9_40 e
example : tests check_e4c724de63d9_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十一条（节选）　新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他公用设施建设，建设单位应当按照规划设计要求和环境卫生设施设置标准，配套建设环境卫生设施，
依明示要求办理
-/
def check_e4c724de63d9_41 : Rule := ⟨"新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他公用设施建设，建设单位", .instruction, "按照规划设计要求和环境卫生设施设置标准", "配套建设环境卫生设施"⟩
theorem rule_e4c724de63d9_41 (e : Evidence) :
    review check_e4c724de63d9_41 e = .missing ↔ gap check_e4c724de63d9_41 e :=
  gap_iff check_e4c724de63d9_41 e
example : tests check_e4c724de63d9_41 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
原文节选
第八条（节选）　市、县（区）人民政府应当按照国民经济和社会发展规划及国土空间规划的要求，组织编制本行政区域文化旅游发展规划；
依明示要求办理
-/
def check_7794bf47bbd3_8 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国民经济和社会发展规划及国土空间规划的要求", "组织编制本行政区域文化旅游发展规划"⟩
theorem rule_7794bf47bbd3_8 (e : Evidence) :
    review check_7794bf47bbd3_8 e = .missing ↔ gap check_7794bf47bbd3_8 e :=
  gap_iff check_7794bf47bbd3_8 e
example : tests check_7794bf47bbd3_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第二十二条（节选）　工会、共青团、妇联和残联等群团组织应当根据各自章程规定，组织开展关爱困难家庭、空巢老人、留守儿童以及残疾人等社会公益活动。
依明示要求办理
-/
def check_7271edafc76c_22 : Rule := ⟨"工会、共青团、妇联和残联等群团组织", .instruction, "根据各自章程规定", "组织开展关爱困难家庭、空巢老人、留守儿童以及残疾人等社会公益活动"⟩
theorem rule_7271edafc76c_22 (e : Evidence) :
    review check_7271edafc76c_22 e = .missing ↔ gap check_7271edafc76c_22 e :=
  gap_iff check_7271edafc76c_22 e
example : tests check_7271edafc76c_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
