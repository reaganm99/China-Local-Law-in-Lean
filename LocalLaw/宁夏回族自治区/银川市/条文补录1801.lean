import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
原文节选
第十二条（节选）　市自然资源主管部门应当根据国土空间规划，组织编制建筑物配建停车泊位标准，
依明示要求办理
-/
def check_ed070bb04c60_12 : Rule := ⟨"市自然资源主管部门", .instruction, "根据国土空间规划", "组织编制建筑物配建停车泊位标准"⟩
theorem rule_ed070bb04c60_12 (e : Evidence) :
    review check_ed070bb04c60_12 e = .missing ↔ gap check_ed070bb04c60_12 e :=
  gap_iff check_ed070bb04c60_12 e
example : tests check_ed070bb04c60_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第七条（节选）　首府绿化委员会办公室应当按照林业发展规划，编制全民义务植树规划，
依明示要求办理
-/
def check_dee6175aa738_7 : Rule := ⟨"首府绿化委员会办公室", .instruction, "按照林业发展规划", "编制全民义务植树规划"⟩
theorem rule_dee6175aa738_7 (e : Evidence) :
    review check_dee6175aa738_7 e = .missing ↔ gap check_dee6175aa738_7 e :=
  gap_iff check_dee6175aa738_7 e
example : tests check_dee6175aa738_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第二十条（节选）　市、县（市）区人民政府应当按照国家和自治区有关规定，建设全民健身活动中心、公共体育场、体育公园、健身广场等，
依明示要求办理
-/
def check_4e84499d2e10_20 : Rule := ⟨"市、县（市）区人民政府", .instruction, "按照国家和自治区有关规定", "建设全民健身活动中心、公共体育场、体育公园、健身广场等"⟩
theorem rule_4e84499d2e10_20 (e : Evidence) :
    review check_4e84499d2e10_20 e = .missing ↔ gap check_4e84499d2e10_20 e :=
  gap_iff check_4e84499d2e10_20 e
example : tests check_4e84499d2e10_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十九条（节选）　市、县（市）区人民政府应当根据保护规划要求，促进历史文化街区和传统村落发展多样化特色产业，
依明示要求办理
-/
def check_c0619fd4103b_29 : Rule := ⟨"市、县（市）区人民政府", .instruction, "根据保护规划要求", "促进历史文化街区和传统村落发展多样化特色产业"⟩
theorem rule_c0619fd4103b_29 (e : Evidence) :
    review check_c0619fd4103b_29 e = .missing ↔ gap check_c0619fd4103b_29 e :=
  gap_iff check_c0619fd4103b_29 e
example : tests check_c0619fd4103b_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十二条（节选）　新建、改建、扩建建设项目，建设单位应当根据工程建设内容制定节水措施方案，配套建设节水设施。
依明示要求办理
-/
def check_148f56f02fb0_42 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", .instruction, "根据工程建设内容制定节水措施方案", "配套建设节水设施"⟩
theorem rule_148f56f02fb0_42 (e : Evidence) :
    review check_148f56f02fb0_42 e = .missing ↔ gap check_148f56f02fb0_42 e :=
  gap_iff check_148f56f02fb0_42 e
example : tests check_148f56f02fb0_42 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十三条（节选）　车站、机场、广场、大型商场、公园、旅游景点、文化体育娱乐场所，城市、高速公路和其他道路两侧的加油（气）站、充（换）电站等公共场所，应当按照环境卫生设施标准，配套建设公共厕所和其他环境卫生设施。
依明示要求办理
-/
def check_0375b653bad7_33 : Rule := ⟨"车站、机场、广场、大型商场、公园、旅游景点、文化体育娱乐场所，城市、高速公路和其他道路两侧的加油（气）站、充（换）电站等公共场所，", .instruction, "按照环境卫生设施标准", "配套建设公共厕所和其他环境卫生设施"⟩
theorem rule_0375b653bad7_33 (e : Evidence) :
    review check_0375b653bad7_33 e = .missing ↔ gap check_0375b653bad7_33 e :=
  gap_iff check_0375b653bad7_33 e
example : tests check_0375b653bad7_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第六条（节选）　市、县（区、市）人民政府编制城市详细规划、镇详细规划，应当按照建筑节能的要求，确定建筑的布局、形状和朝向，
依明示要求办理
-/
def check_7a9044e63150_6 : Rule := ⟨"市、县（区、市）人民政府编制城市详细规划、镇详细规划，", .instruction, "按照建筑节能的要求", "确定建筑的布局、形状和朝向"⟩
theorem rule_7a9044e63150_6 (e : Evidence) :
    review check_7a9044e63150_6 e = .missing ↔ gap check_7a9044e63150_6 e :=
  gap_iff check_7a9044e63150_6 e
example : tests check_7a9044e63150_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第十二条（节选）　市、县（市、区）人民政府水行政、生态环境、自然资源、城市管理等主管部门应当依照职责分工，建立实时监测信息管理系统，
依明示要求办理
-/
def check_7a952116babf_12 : Rule := ⟨"市、县（市、区）人民政府水行政、生态环境、自然资源、城市管理等主管部门", .instruction, "依照职责分工", "建立实时监测信息管理系统"⟩
theorem rule_7a952116babf_12 (e : Evidence) :
    review check_7a952116babf_12 e = .missing ↔ gap check_7a952116babf_12 e :=
  gap_iff check_7a952116babf_12 e
example : tests check_7a952116babf_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当根据地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准，合理确定本行政区域内地下水取水工程布局。
依明示要求办理
-/
def check_7a952116babf_27 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据地下水取水总量控制指标、地下水水位控制指标和国家相关技术标准", "合理确定本行政区域内地下水取水工程布局"⟩
theorem rule_7a952116babf_27 (e : Evidence) :
    review check_7a952116babf_27 e = .missing ↔ gap check_7a952116babf_27 e :=
  gap_iff check_7a952116babf_27 e
example : tests check_7a952116babf_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第十九条（节选）　公共交通场所的电梯、使用年限超过十五年的电梯，使用单位和维护保养单位应当根据电梯运行的实际状况，增加维护保养频次和维护保养项目。
根据实际情况办理
-/
def check_5d1210f9f77a_19 : Rule := ⟨"公共交通场所的电梯、使用年限超过十五年的电梯，使用单位和维护保养单位", .circumstance, "根据电梯运行的实际状况", "增加维护保养频次和维护保养项目"⟩
theorem rule_5d1210f9f77a_19 (e : Evidence) :
    review check_5d1210f9f77a_19 e = .missing ↔ gap check_5d1210f9f77a_19 e :=
  gap_iff check_5d1210f9f77a_19 e
example : tests check_5d1210f9f77a_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十三条（节选）　行政执法主体应当根据相关法律、法规的规定，明确执法岗位和执法人员的执法责任。
依明示要求办理
-/
def check_2ce60144cea6_13 : Rule := ⟨"行政执法主体", .instruction, "根据相关法律、法规的规定", "明确执法岗位和执法人员的执法责任"⟩
theorem rule_2ce60144cea6_13 (e : Evidence) :
    review check_2ce60144cea6_13 e = .missing ↔ gap check_2ce60144cea6_13 e :=
  gap_iff check_2ce60144cea6_13 e
example : tests check_2ce60144cea6_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第六条（节选）　县（市、区）人民政府应当根据本辖区餐厨垃圾治理实际，给予政策和资金支持。
根据实际情况办理
-/
def check_9ae426393193_6 : Rule := ⟨"县（市、区）人民政府", .circumstance, "根据本辖区餐厨垃圾治理实际", "给予政策和资金支持"⟩
theorem rule_9ae426393193_6 (e : Evidence) :
    review check_9ae426393193_6 e = .missing ↔ gap check_9ae426393193_6 e :=
  gap_iff check_9ae426393193_6 e
example : tests check_9ae426393193_6 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第四条（节选）　开发区管委会应当按照精简、效能的原则，设置必要的职能机构。
依明示要求办理
-/
def check_d8d1d272783e_4 : Rule := ⟨"开发区管委会", .instruction, "按照精简、效能的原则", "设置必要的职能机构"⟩
theorem rule_d8d1d272783e_4 (e : Evidence) :
    review check_d8d1d272783e_4 e = .missing ↔ gap check_d8d1d272783e_4 e :=
  gap_iff check_d8d1d272783e_4 e
example : tests check_d8d1d272783e_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
