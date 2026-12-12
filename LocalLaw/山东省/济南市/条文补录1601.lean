import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第七条（节选）　市和县、区人民政府应当将市民服务热线工作所需经费列入同级财政预算。
纳入或列入事项
-/
def check_55188a4fd589_7 : Rule := ⟨.includeIn "同级财政预算", "市和县、区人民政府", "市民服务热线工作所需经费"⟩
theorem rule_55188a4fd589_7 (e : Evidence) :
    review check_55188a4fd589_7 e = .missing ↔ gap check_55188a4fd589_7 e :=
  gap_iff check_55188a4fd589_7 e
example : tests check_55188a4fd589_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第四十五条（节选）　企业与企业职工一方应当建立平等协商制度。
建立或设立事项
-/
def check_441b8cf717e2_45 : Rule := ⟨.establish, "企业与企业职工一方", "平等协商制度"⟩
theorem rule_441b8cf717e2_45 (e : Evidence) :
    review check_441b8cf717e2_45 e = .missing ↔ gap check_441b8cf717e2_45 e :=
  gap_iff check_441b8cf717e2_45 e
example : tests check_441b8cf717e2_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第四条（节选）　市、区县人民政府应当健全优化营商环境工作机构，
健全或完善事项
-/
def check_3f81740941e3_4 : Rule := ⟨.improve, "市、区县人民政府", "优化营商环境工作机构"⟩
theorem rule_3f81740941e3_4 (e : Evidence) :
    review check_3f81740941e3_4 e = .missing ↔ gap check_3f81740941e3_4 e :=
  gap_iff check_3f81740941e3_4 e
example : tests check_3f81740941e3_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第十八条（节选）　人力资源社会保障部门应当建立完善统一的数字化人力资源信息平台，
建立与健全事项
-/
def check_3f81740941e3_18 : Rule := ⟨.both, "人力资源社会保障部门", "统一的数字化人力资源信息平台"⟩
theorem rule_3f81740941e3_18 (e : Evidence) :
    review check_3f81740941e3_18 e = .missing ↔ gap check_3f81740941e3_18 e :=
  gap_iff check_3f81740941e3_18 e
example : tests check_3f81740941e3_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c525c3089b
原文节选
第六十四条（节选）　市、区县人民政府应当建立优化营商环境工作奖惩机制，
建立或设立事项
-/
def check_3f81740941e3_64 : Rule := ⟨.establish, "市、区县人民政府", "优化营商环境工作奖惩机制"⟩
theorem rule_3f81740941e3_64 (e : Evidence) :
    review check_3f81740941e3_64 e = .missing ↔ gap check_3f81740941e3_64 e :=
  gap_iff check_3f81740941e3_64 e
example : tests check_3f81740941e3_64 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第十七条（节选）　市、区县人民政府及其有关部门应当建立健全科技创新成果转化激励机制，
建立与健全事项
-/
def check_0a7fa5f7b162_17 : Rule := ⟨.both, "市、区县人民政府及其有关部门", "科技创新成果转化激励机制"⟩
theorem rule_0a7fa5f7b162_17 (e : Evidence) :
    review check_0a7fa5f7b162_17 e = .missing ↔ gap check_0a7fa5f7b162_17 e :=
  gap_iff check_0a7fa5f7b162_17 e
example : tests check_0a7fa5f7b162_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第二十七条（节选）　市、区县人民政府应当建立健全知识产权风险预警机制。
建立与健全事项
-/
def check_0a7fa5f7b162_27 : Rule := ⟨.both, "市、区县人民政府", "知识产权风险预警机制"⟩
theorem rule_0a7fa5f7b162_27 (e : Evidence) :
    review check_0a7fa5f7b162_27 e = .missing ↔ gap check_0a7fa5f7b162_27 e :=
  gap_iff check_0a7fa5f7b162_27 e
example : tests check_0a7fa5f7b162_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第九条（节选）　市、区县人民政府和有关部门应当健全覆盖全人群和全生命周期的残疾预防体系，
健全或完善事项
-/
def check_1f90cda263ef_9 : Rule := ⟨.improve, "市、区县人民政府和有关部门", "覆盖全人群和全生命周期的残疾预防体系"⟩
theorem rule_1f90cda263ef_9 (e : Evidence) :
    review check_1f90cda263ef_9 e = .missing ↔ gap check_1f90cda263ef_9 e :=
  gap_iff check_1f90cda263ef_9 e
example : tests check_1f90cda263ef_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第十条（节选）　卫生健康部门和残疾人联合会应当建立残疾筛查、残疾预防干预信息共享制度。
建立或设立事项
-/
def check_1f90cda263ef_10 : Rule := ⟨.establish, "卫生健康部门和残疾人联合会", "残疾筛查、残疾预防干预信息共享制度"⟩
theorem rule_1f90cda263ef_10 (e : Evidence) :
    review check_1f90cda263ef_10 e = .missing ↔ gap check_1f90cda263ef_10 e :=
  gap_iff check_1f90cda263ef_10 e
example : tests check_1f90cda263ef_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市保障残疾人合法权益的若干规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4efb6fc7b07
原文节选
第三十一条（节选）　市、区县人民政府应当建立无障碍环境建设信息公示制度，
建立或设立事项
-/
def check_1f90cda263ef_31 : Rule := ⟨.establish, "市、区县人民政府", "无障碍环境建设信息公示制度"⟩
theorem rule_1f90cda263ef_31 (e : Evidence) :
    review check_1f90cda263ef_31 e = .missing ↔ gap check_1f90cda263ef_31 e :=
  gap_iff check_1f90cda263ef_31 e
example : tests check_1f90cda263ef_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市保障老年人合法权益若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b39cb0a0e
原文节选
第四条（节选）　各级人民政府应当将老年事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_a7c6648bb08a_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "各级人民政府", "老年事业"⟩
theorem rule_a7c6648bb08a_4 (e : Evidence) :
    review check_a7c6648bb08a_4 e = .missing ↔ gap check_a7c6648bb08a_4 e :=
  gap_iff check_a7c6648bb08a_4 e
example : tests check_a7c6648bb08a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第四条（节选）　市和县（市、区）人民政府应当将农村公路发展纳入本级国民经济和社会发展规划；
纳入或列入事项
-/
def check_52e8080f99df_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市和县（市、区）人民政府", "农村公路发展"⟩
theorem rule_52e8080f99df_4 (e : Evidence) :
    review check_52e8080f99df_4 e = .missing ↔ gap check_52e8080f99df_4 e :=
  gap_iff check_52e8080f99df_4 e
example : tests check_52e8080f99df_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第十九条（节选）　县（市、区）农村公路主管部门应当建立健全农村公路管理档案，
建立与健全事项
-/
def check_52e8080f99df_19 : Rule := ⟨.both, "县（市、区）农村公路主管部门", "农村公路管理档案"⟩
theorem rule_52e8080f99df_19 (e : Evidence) :
    review check_52e8080f99df_19 e = .missing ↔ gap check_52e8080f99df_19 e :=
  gap_iff check_52e8080f99df_19 e
example : tests check_52e8080f99df_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1666f8c8321ca
原文节选
第二十五条（节选）　经营者应当建立便捷、高效的投诉处理机制，
建立或设立事项
-/
def check_d69e5555fb81_25 : Rule := ⟨.establish, "经营者", "便捷、高效的投诉处理机制"⟩
theorem rule_d69e5555fb81_25 (e : Evidence) :
    review check_d69e5555fb81_25 e = .missing ↔ gap check_d69e5555fb81_25 e :=
  gap_iff check_d69e5555fb81_25 e
example : tests check_d69e5555fb81_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第七条（节选）　市、县（区）人民政府应当将历史文化名城保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_bf198918c95b_7 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "历史文化名城保护工作"⟩
theorem rule_bf198918c95b_7 (e : Evidence) :
    review check_bf198918c95b_7 e = .missing ↔ gap check_bf198918c95b_7 e :=
  gap_iff check_bf198918c95b_7 e
example : tests check_bf198918c95b_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第四条（节选）　市、有关区县人民政府应当将名泉保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c423a8a4710f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、有关区县人民政府", "名泉保护"⟩
theorem rule_c423a8a4710f_4 (e : Evidence) :
    review check_c423a8a4710f_4 e = .missing ↔ gap check_c423a8a4710f_4 e :=
  gap_iff check_c423a8a4710f_4 e
example : tests check_c423a8a4710f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市名泉保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a917c26c20
原文节选
第三十七条（节选）　市、有关区县人民政府应当建立名泉保护监督检查机制。
建立或设立事项
-/
def check_c423a8a4710f_37 : Rule := ⟨.establish, "市、有关区县人民政府", "名泉保护监督检查机制"⟩
theorem rule_c423a8a4710f_37 (e : Evidence) :
    review check_c423a8a4710f_37 e = .missing ↔ gap check_c423a8a4710f_37 e :=
  gap_iff check_c423a8a4710f_37 e
example : tests check_c423a8a4710f_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第八十条（节选）　城市管理行政执法部门、国土资源主管部门等依法承担查处违法建设职责的部门应当建立健全日常巡查制度，
建立与健全事项
-/
def check_e171b07aa5df_80 : Rule := ⟨.both, "城市管理行政执法部门、国土资源主管部门等依法承担查处违法建设职责的部门", "日常巡查制度"⟩
theorem rule_e171b07aa5df_80 (e : Evidence) :
    review check_e171b07aa5df_80 e = .missing ↔ gap check_e171b07aa5df_80 e :=
  gap_iff check_e171b07aa5df_80 e
example : tests check_e171b07aa5df_80 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第五条（节选）　市和县、区人民政府应当将城市公共供水事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_9af1d8333214_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市和县、区人民政府", "城市公共供水事业"⟩
theorem rule_9af1d8333214_5 (e : Evidence) :
    review check_9af1d8333214_5 e = .missing ↔ gap check_9af1d8333214_5 e :=
  gap_iff check_9af1d8333214_5 e
example : tests check_9af1d8333214_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a3a1f34ee3
原文节选
第四十六条（节选）　供水主管部门和综合行政执法部门应当建立日常巡查制度，
建立或设立事项
-/
def check_9af1d8333214_46 : Rule := ⟨.establish, "供水主管部门和综合行政执法部门", "日常巡查制度"⟩
theorem rule_9af1d8333214_46 (e : Evidence) :
    review check_9af1d8333214_46 e = .missing ↔ gap check_9af1d8333214_46 e :=
  gap_iff check_9af1d8333214_46 e
example : tests check_9af1d8333214_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第十八条（节选）　城建档案管理机构应当建立健全保管制度，
建立与健全事项
-/
def check_5c7b1c73ca37_18 : Rule := ⟨.both, "城建档案管理机构", "保管制度"⟩
theorem rule_5c7b1c73ca37_18 (e : Evidence) :
    review check_5c7b1c73ca37_18 e = .missing ↔ gap check_5c7b1c73ca37_18 e :=
  gap_iff check_5c7b1c73ca37_18 e
example : tests check_5c7b1c73ca37_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第九条（节选）　市、区县人民政府应当编制大气环境质量限期达标规划，
编制文件
-/
def check_c779bbecc27a_9 : Rule := ⟨.compile, "市、区县人民政府", "大气环境质量限期达标规划"⟩
theorem rule_c779bbecc27a_9 (e : Evidence) :
    review check_c779bbecc27a_9 e = .missing ↔ gap check_c779bbecc27a_9 e :=
  gap_iff check_c779bbecc27a_9 e
example : tests check_c779bbecc27a_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a5c3b74ef7
原文节选
第二十六条（节选）　可能产生扬尘污染的单位，应当制定扬尘污染防治责任制度和防治措施，
制定文件
-/
def check_c779bbecc27a_26 : Rule := ⟨.formulate, "可能产生扬尘污染的单位，", "扬尘污染防治责任制度和防治措施"⟩
theorem rule_c779bbecc27a_26 (e : Evidence) :
    review check_c779bbecc27a_26 e = .missing ↔ gap check_c779bbecc27a_26 e :=
  gap_iff check_c779bbecc27a_26 e
example : tests check_c779bbecc27a_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第三条（节选）　市、县（市、区）人民政府应当制定本行政区域的妇女发展规划，
制定文件
-/
def check_579dbfe4c4c3_3 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "本行政区域的妇女发展规划"⟩
theorem rule_579dbfe4c4c3_3 (e : Evidence) :
    review check_579dbfe4c4c3_3 e = .missing ↔ gap check_579dbfe4c4c3_3 e :=
  gap_iff check_579dbfe4c4c3_3 e
example : tests check_579dbfe4c4c3_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十五条（节选）　山体修复治理应当编制修复治理方案。
编制文件
-/
def check_f1add642c296_25 : Rule := ⟨.compile, "山体修复治理", "修复治理方案"⟩
theorem rule_f1add642c296_25 (e : Evidence) :
    review check_f1add642c296_25 e = .missing ↔ gap check_f1add642c296_25 e :=
  gap_iff check_f1add642c296_25 e
example : tests check_f1add642c296_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第二十八条（节选）　市、县、区人民政府应当建立联合执法检查机制，
建立或设立事项
-/
def check_f1add642c296_28 : Rule := ⟨.establish, "市、县、区人民政府", "联合执法检查机制"⟩
theorem rule_f1add642c296_28 (e : Evidence) :
    review check_f1add642c296_28 e = .missing ↔ gap check_f1add642c296_28 e :=
  gap_iff check_f1add642c296_28 e
example : tests check_f1add642c296_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第三十条（节选）　各级人民政府与同级工会应当建立工会对政府涉及职工利益工作的民主参与制度，
建立或设立事项
-/
def check_8565113714bb_30 : Rule := ⟨.establish, "各级人民政府与同级工会", "工会对政府涉及职工利益工作的民主参与制度"⟩
theorem rule_8565113714bb_30 (e : Evidence) :
    review check_8565113714bb_30 e = .missing ↔ gap check_8565113714bb_30 e :=
  gap_iff check_8565113714bb_30 e
example : tests check_8565113714bb_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第四条（节选）　市、县（市）人民政府应当将市政设施发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1d68ba7b3e30_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "市政设施发展"⟩
theorem rule_1d68ba7b3e30_4 (e : Evidence) :
    review check_1d68ba7b3e30_4 e = .missing ↔ gap check_1d68ba7b3e30_4 e :=
  gap_iff check_1d68ba7b3e30_4 e
example : tests check_1d68ba7b3e30_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第五十八条（节选）　因工程建设需要拆除、改动城市排水设施的，建设单位应当制定拆除、改动方案，
制定文件
-/
def check_1d68ba7b3e30_58 : Rule := ⟨.formulate, "因工程建设需要拆除、改动城市排水设施的，建设单位", "拆除、改动方案"⟩
theorem rule_1d68ba7b3e30_58 (e : Evidence) :
    review check_1d68ba7b3e30_58 e = .missing ↔ gap check_1d68ba7b3e30_58 e :=
  gap_iff check_1d68ba7b3e30_58 e
example : tests check_1d68ba7b3e30_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第四条（节选）　市和县（市、区）应当建立志愿服务工作委员会，
建立或设立事项
-/
def check_11dc18d790f9_4 : Rule := ⟨.establish, "市和县（市、区）", "志愿服务工作委员会"⟩
theorem rule_11dc18d790f9_4 (e : Evidence) :
    review check_11dc18d790f9_4 e = .missing ↔ gap check_11dc18d790f9_4 e :=
  gap_iff check_11dc18d790f9_4 e
example : tests check_11dc18d790f9_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f79253265156
原文节选
第五十八条（节选）　市、区县人民政府应当建立数字经济发展考核评价体系。
建立或设立事项
-/
def check_bc4d8377eac5_58 : Rule := ⟨.establish, "市、区县人民政府", "数字经济发展考核评价体系"⟩
theorem rule_bc4d8377eac5_58 (e : Evidence) :
    review check_bc4d8377eac5_58 e = .missing ↔ gap check_bc4d8377eac5_58 e :=
  gap_iff check_bc4d8377eac5_58 e
example : tests check_bc4d8377eac5_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十九条（节选）　公安、综合行政执法、农业农村、市场监督管理部门应当建立执法协作机制，
建立或设立事项
-/
def check_d8558067ceb3_39 : Rule := ⟨.establish, "公安、综合行政执法、农业农村、市场监督管理部门", "执法协作机制"⟩
theorem rule_d8558067ceb3_39 (e : Evidence) :
    review check_d8558067ceb3_39 e = .missing ↔ gap check_d8558067ceb3_39 e :=
  gap_iff check_d8558067ceb3_39 e
example : tests check_d8558067ceb3_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文物保护纳入本级国民经济和社会发展规划、土地利用总体规划、城乡建设规划，
纳入或列入事项
-/
def check_6c4074b13540_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、土地利用总体规划、城乡建设规划", "市、县（市、区）人民政府", "文物保护"⟩
theorem rule_6c4074b13540_4 (e : Evidence) :
    review check_6c4074b13540_4 e = .missing ↔ gap check_6c4074b13540_4 e :=
  gap_iff check_6c4074b13540_4 e
example : tests check_6c4074b13540_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二十九条（节选）　市、县级文物行政管理部门应当建立文物保护监督检查制度，
建立或设立事项
-/
def check_6c4074b13540_29 : Rule := ⟨.establish, "市、县级文物行政管理部门", "文物保护监督检查制度"⟩
theorem rule_6c4074b13540_29 (e : Evidence) :
    review check_6c4074b13540_29 e = .missing ↔ gap check_6c4074b13540_29 e :=
  gap_iff check_6c4074b13540_29 e
example : tests check_6c4074b13540_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第四条（节选）　市、区县人民政府应当将旅游发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ea6bed7598ef_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "旅游发展"⟩
theorem rule_ea6bed7598ef_4 (e : Evidence) :
    review check_ea6bed7598ef_4 e = .missing ↔ gap check_ea6bed7598ef_4 e :=
  gap_iff check_ea6bed7598ef_4 e
example : tests check_ea6bed7598ef_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第三十二条（节选）　市、区县人民政府应当建立健全促进旅游消费机制，
建立与健全事项
-/
def check_ea6bed7598ef_32 : Rule := ⟨.both, "市、区县人民政府", "促进旅游消费机制"⟩
theorem rule_ea6bed7598ef_32 (e : Evidence) :
    review check_ea6bed7598ef_32 e = .missing ↔ gap check_ea6bed7598ef_32 e :=
  gap_iff check_ea6bed7598ef_32 e
example : tests check_ea6bed7598ef_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第五十四条（节选）　旅行社、导游行业组织应当建立健全导游人员信息档案，
建立与健全事项
-/
def check_ea6bed7598ef_54 : Rule := ⟨.both, "旅行社、导游行业组织", "导游人员信息档案"⟩
theorem rule_ea6bed7598ef_54 (e : Evidence) :
    review check_ea6bed7598ef_54 e = .missing ↔ gap check_ea6bed7598ef_54 e :=
  gap_iff check_ea6bed7598ef_54 e
example : tests check_ea6bed7598ef_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第五十八条（节选）　市、区县人民政府应当健全旅游安全工作责任制，
健全或完善事项
-/
def check_ea6bed7598ef_58 : Rule := ⟨.improve, "市、区县人民政府", "旅游安全工作责任制"⟩
theorem rule_ea6bed7598ef_58 (e : Evidence) :
    review check_ea6bed7598ef_58 e = .missing ↔ gap check_ea6bed7598ef_58 e :=
  gap_iff check_ea6bed7598ef_58 e
example : tests check_ea6bed7598ef_58 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第四条（节选）　市、区县人民政府应当建立健全机动车和非道路移动机械排气污染防治监督管理体系和工作协调机制，
建立与健全事项
-/
def check_e93ddb2ef599_4 : Rule := ⟨.both, "市、区县人民政府", "机动车和非道路移动机械排气污染防治监督管理体系和工作协调机制"⟩
theorem rule_e93ddb2ef599_4 (e : Evidence) :
    review check_e93ddb2ef599_4 e = .missing ↔ gap check_e93ddb2ef599_4 e :=
  gap_iff check_e93ddb2ef599_4 e
example : tests check_e93ddb2ef599_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a9a433a9
原文节选
第八条（节选）　市、县（市、区）人民政府有关部门和单位应当建立健全名泉、名湖、名山、名园、古树名木和文物的档案。
建立与健全事项
-/
def check_ccc88742b8a6_8 : Rule := ⟨.both, "市、县（市、区）人民政府有关部门和单位", "名泉、名湖、名山、名园、古树名木和文物的档案"⟩
theorem rule_ccc88742b8a6_8 (e : Evidence) :
    review check_ccc88742b8a6_8 e = .missing ↔ gap check_ccc88742b8a6_8 e :=
  gap_iff check_ccc88742b8a6_8 e
example : tests check_ccc88742b8a6_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第七条（节选）　学校应当把气象灾害防御知识纳入有关课程和课外教育内容，
纳入或列入事项
-/
def check_556720ee47d8_7 : Rule := ⟨.includeIn "有关课程和课外教育内容", "学校", "气象灾害防御知识"⟩
theorem rule_556720ee47d8_7 (e : Evidence) :
    review check_556720ee47d8_7 e = .missing ↔ gap check_556720ee47d8_7 e :=
  gap_iff check_556720ee47d8_7 e
example : tests check_556720ee47d8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第五条（节选）　市、县（市、区）人民政府应当将水土保持规划确定的目标和任务纳入年度国民经济和社会发展计划，
纳入或列入事项
-/
def check_3c9b7394c1ce_5 : Rule := ⟨.includeIn "年度国民经济和社会发展计划", "市、县（市、区）人民政府", "水土保持规划确定的目标和任务"⟩
theorem rule_3c9b7394c1ce_5 (e : Evidence) :
    review check_3c9b7394c1ce_5 e = .missing ↔ gap check_3c9b7394c1ce_5 e :=
  gap_iff check_3c9b7394c1ce_5 e
example : tests check_3c9b7394c1ce_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市水土保持条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163c8bdcdfe6c77
原文节选
第十二条（节选）　开办扰动地表、损坏植被、挖填土石方等可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_3c9b7394c1ce_12 : Rule := ⟨.compile, "开办扰动地表、损坏植被、挖填土石方等可能造成水土流失的生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_3c9b7394c1ce_12 (e : Evidence) :
    review check_3c9b7394c1ce_12 e = .missing ↔ gap check_3c9b7394c1ce_12 e :=
  gap_iff check_3c9b7394c1ce_12 e
example : tests check_3c9b7394c1ce_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第十一条（节选）　开发利用荒山、荒沟、荒丘、荒滩的，应当制定水土流失治理方案，
制定文件
-/
def check_6dd2040e348e_11 : Rule := ⟨.formulate, "开发利用荒山、荒沟、荒丘、荒滩的，", "水土流失治理方案"⟩
theorem rule_6dd2040e348e_11 (e : Evidence) :
    review check_6dd2040e348e_11 e = .missing ↔ gap check_6dd2040e348e_11 e :=
  gap_iff check_6dd2040e348e_11 e
example : tests check_6dd2040e348e_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第四条（节选）　市、区县人民政府应当将水资源的开发、利用、节约、保护和管理纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_c2dd07cbd482_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "水资源的开发、利用、节约、保护和管理"⟩
theorem rule_c2dd07cbd482_4 (e : Evidence) :
    review check_c2dd07cbd482_4 e = .missing ↔ gap check_c2dd07cbd482_4 e :=
  gap_iff check_c2dd07cbd482_4 e
example : tests check_c2dd07cbd482_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第四条（节选）　市、区县人民政府应当将河道管理保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6699a2a37f4b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "河道管理保护"⟩
theorem rule_6699a2a37f4b_4 (e : Evidence) :
    review check_6699a2a37f4b_4 e = .missing ↔ gap check_6699a2a37f4b_4 e :=
  gap_iff check_6699a2a37f4b_4 e
example : tests check_6699a2a37f4b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十二条（节选）　市、区县水行政主管部门应当制定调蓄计划和水量分配方案，
制定文件
-/
def check_6699a2a37f4b_32 : Rule := ⟨.formulate, "市、区县水行政主管部门", "调蓄计划和水量分配方案"⟩
theorem rule_6699a2a37f4b_32 (e : Evidence) :
    review check_6699a2a37f4b_32 e = .missing ↔ gap check_6699a2a37f4b_32 e :=
  gap_iff check_6699a2a37f4b_32 e
example : tests check_6699a2a37f4b_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a022a69f636c0d
原文节选
第三十三条（节选）　市、区县水行政主管部门应当建立日常巡查监督制度，
建立或设立事项
-/
def check_6699a2a37f4b_33 : Rule := ⟨.establish, "市、区县水行政主管部门", "日常巡查监督制度"⟩
theorem rule_6699a2a37f4b_33 (e : Evidence) :
    review check_6699a2a37f4b_33 e = .missing ↔ gap check_6699a2a37f4b_33 e :=
  gap_iff check_6699a2a37f4b_33 e
example : tests check_6699a2a37f4b_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第二十四条（节选）　单位用户还应当建立健全安全管理制度，
建立与健全事项
-/
def check_828f9557fba9_24 : Rule := ⟨.both, "单位用户还", "安全管理制度"⟩
theorem rule_828f9557fba9_24 (e : Evidence) :
    review check_828f9557fba9_24 e = .missing ↔ gap check_828f9557fba9_24 e :=
  gap_iff check_828f9557fba9_24 e
example : tests check_828f9557fba9_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第三十七条（节选）　燃气经营企业应当建立健全燃气安全评估和风险管理体系，
建立与健全事项
-/
def check_828f9557fba9_37 : Rule := ⟨.both, "燃气经营企业", "燃气安全评估和风险管理体系"⟩
theorem rule_828f9557fba9_37 (e : Evidence) :
    review check_828f9557fba9_37 e = .missing ↔ gap check_828f9557fba9_37 e :=
  gap_iff check_828f9557fba9_37 e
example : tests check_828f9557fba9_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十一条（节选）　物业服务人应当健全业主共有部分的管理养护制度，
健全或完善事项
-/
def check_6a0924ef5b6d_71 : Rule := ⟨.improve, "物业服务人", "业主共有部分的管理养护制度"⟩
theorem rule_6a0924ef5b6d_71 (e : Evidence) :
    review check_6a0924ef5b6d_71 e = .missing ↔ gap check_6a0924ef5b6d_71 e :=
  gap_iff check_6a0924ef5b6d_71 e
example : tests check_6a0924ef5b6d_71 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第七十二条（节选）　住宅专项维修资金由市、县住房和城乡建设主管部门代行管理的，应当建立公示和查询制度，
建立或设立事项
-/
def check_6a0924ef5b6d_72 : Rule := ⟨.establish, "住宅专项维修资金由市、县住房和城乡建设主管部门代行管理的，", "公示和查询制度"⟩
theorem rule_6a0924ef5b6d_72 (e : Evidence) :
    review check_6a0924ef5b6d_72 e = .missing ↔ gap check_6a0924ef5b6d_72 e :=
  gap_iff check_6a0924ef5b6d_72 e
example : tests check_6a0924ef5b6d_72 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第四十条（节选）　市城市管理部门应当编制生活垃圾源头减量与分类管理年度计划，
编制文件
-/
def check_5792722dfe78_40 : Rule := ⟨.compile, "市城市管理部门", "生活垃圾源头减量与分类管理年度计划"⟩
theorem rule_5792722dfe78_40 (e : Evidence) :
    review check_5792722dfe78_40 e = .missing ↔ gap check_5792722dfe78_40 e :=
  gap_iff check_5792722dfe78_40 e
example : tests check_5792722dfe78_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第四条（节选）　市、区县人民政府应当将矛盾纠纷预防和多元化解工作纳入国民经济和社会发展规划、法治建设专项规划，
纳入或列入事项
-/
def check_dab875d950e5_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、法治建设专项规划", "市、区县人民政府", "矛盾纠纷预防和多元化解工作"⟩
theorem rule_dab875d950e5_4 (e : Evidence) :
    review check_dab875d950e5_4 e = .missing ↔ gap check_dab875d950e5_4 e :=
  gap_iff check_dab875d950e5_4 e
example : tests check_dab875d950e5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第五条（节选）　承担平安建设日常工作的机构应当完善矛盾纠纷预防和多元化解工作机制，
健全或完善事项
-/
def check_dab875d950e5_5 : Rule := ⟨.improve, "承担平安建设日常工作的机构", "矛盾纠纷预防和多元化解工作机制"⟩
theorem rule_dab875d950e5_5 (e : Evidence) :
    review check_dab875d950e5_5 e = .missing ↔ gap check_dab875d950e5_5 e :=
  gap_iff check_dab875d950e5_5 e
example : tests check_dab875d950e5_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第十三条（节选）　市、区县人民政府及其部门应当健全矛盾纠纷排查和预警制度，
健全或完善事项
-/
def check_dab875d950e5_13 : Rule := ⟨.improve, "市、区县人民政府及其部门", "矛盾纠纷排查和预警制度"⟩
theorem rule_dab875d950e5_13 (e : Evidence) :
    review check_dab875d950e5_13 e = .missing ↔ gap check_dab875d950e5_13 e :=
  gap_iff check_dab875d950e5_13 e
example : tests check_dab875d950e5_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019513084da4681f
原文节选
第三十八条（节选）　司法行政部门应当完善人民调解、行政调解、行政裁决、行政复议工作机制；
健全或完善事项
-/
def check_dab875d950e5_38 : Rule := ⟨.improve, "司法行政部门", "人民调解、行政调解、行政裁决、行政复议工作机制"⟩
theorem rule_dab875d950e5_38 (e : Evidence) :
    review check_dab875d950e5_38 e = .missing ↔ gap check_dab875d950e5_38 e :=
  gap_iff check_dab875d950e5_38 e
example : tests check_dab875d950e5_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第六条（节选）　市、县（市、区）应当设立社会治安综合治理委员会，
建立或设立事项
-/
def check_fae13ab59e26_6 : Rule := ⟨.establish, "市、县（市、区）", "社会治安综合治理委员会"⟩
theorem rule_fae13ab59e26_6 (e : Evidence) :
    review check_fae13ab59e26_6 e = .missing ↔ gap check_fae13ab59e26_6 e :=
  gap_iff check_fae13ab59e26_6 e
example : tests check_fae13ab59e26_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五条（节选）　市、区县人民政府应当将绿化事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d875caf8823f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "绿化事业"⟩
theorem rule_d875caf8823f_5 (e : Evidence) :
    review check_d875caf8823f_5 e = .missing ↔ gap check_d875caf8823f_5 e :=
  gap_iff check_d875caf8823f_5 e
example : tests check_d875caf8823f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第四十五条（节选）　市、区县人民政府应当建立健全绿化任务目标考核制度，
建立与健全事项
-/
def check_d875caf8823f_45 : Rule := ⟨.both, "市、区县人民政府", "绿化任务目标考核制度"⟩
theorem rule_d875caf8823f_45 (e : Evidence) :
    review check_d875caf8823f_45 e = .missing ↔ gap check_d875caf8823f_45 e :=
  gap_iff check_d875caf8823f_45 e
example : tests check_d875caf8823f_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第四条（节选）　市、区县人民政府应当将节约用水工作纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_284707f7a9b2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市、区县人民政府", "节约用水工作"⟩
theorem rule_284707f7a9b2_4 (e : Evidence) :
    review check_284707f7a9b2_4 e = .missing ↔ gap check_284707f7a9b2_4 e :=
  gap_iff check_284707f7a9b2_4 e
example : tests check_284707f7a9b2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二十八条（节选）　市、区县政府应当将再生水、雨水、矿坑水等非常规水源纳入水资源统一管理，
纳入或列入事项
-/
def check_284707f7a9b2_28 : Rule := ⟨.includeIn "水资源统一管理", "市、区县政府", "再生水、雨水、矿坑水等非常规水源"⟩
theorem rule_284707f7a9b2_28 (e : Evidence) :
    review check_284707f7a9b2_28 e = .missing ↔ gap check_284707f7a9b2_28 e :=
  gap_iff check_284707f7a9b2_28 e
example : tests check_284707f7a9b2_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1f7fa20e7
原文节选
第四条（节选）　市、县（市、区）人民政府应当将道路交通安全工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4e3e1f2a03cc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "道路交通安全工作"⟩
theorem rule_4e3e1f2a03cc_4 (e : Evidence) :
    review check_4e3e1f2a03cc_4 e = .missing ↔ gap check_4e3e1f2a03cc_4 e :=
  gap_iff check_4e3e1f2a03cc_4 e
example : tests check_4e3e1f2a03cc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第三十三条（节选）　科协、科技等组织和部门应当将防震减灾科技知识纳入科普规划，
纳入或列入事项
-/
def check_6130f85cc416_33 : Rule := ⟨.includeIn "科普规划", "科协、科技等组织和部门", "防震减灾科技知识"⟩
theorem rule_6130f85cc416_33 (e : Evidence) :
    review check_6130f85cc416_33 e = .missing ↔ gap check_6130f85cc416_33 e :=
  gap_iff check_6130f85cc416_33 e
example : tests check_6130f85cc416_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第十三条（节选）　急救网络医院应当建立急救医师、护士岗位培训制度，
建立或设立事项
-/
def check_cbf5d8cc7190_13 : Rule := ⟨.establish, "急救网络医院", "急救医师、护士岗位培训制度"⟩
theorem rule_cbf5d8cc7190_13 (e : Evidence) :
    review check_cbf5d8cc7190_13 e = .missing ↔ gap check_cbf5d8cc7190_13 e :=
  gap_iff check_cbf5d8cc7190_13 e
example : tests check_cbf5d8cc7190_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第六条（节选）　市、区县人民政府应当将现代水网建设纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_52433873a7c3_6 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、区县人民政府", "现代水网建设"⟩
theorem rule_52433873a7c3_6 (e : Evidence) :
    review check_52433873a7c3_6 e = .missing ↔ gap check_52433873a7c3_6 e :=
  gap_iff check_52433873a7c3_6 e
example : tests check_52433873a7c3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第九条（节选）　市、区县人民政府应当建立水资源承载能力监测预警机制，
建立或设立事项
-/
def check_52433873a7c3_9 : Rule := ⟨.establish, "市、区县人民政府", "水资源承载能力监测预警机制"⟩
theorem rule_52433873a7c3_9 (e : Evidence) :
    review check_52433873a7c3_9 e = .missing ↔ gap check_52433873a7c3_9 e :=
  gap_iff check_52433873a7c3_9 e
example : tests check_52433873a7c3_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《济南市黄河流域水资源节约集约利用规定》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11a84145c09
原文节选
第十七条（节选）　市、区县人民政府应当建立完善区域性水权交易机制，
建立与健全事项
-/
def check_52433873a7c3_17 : Rule := ⟨.both, "市、区县人民政府", "区域性水权交易机制"⟩
theorem rule_52433873a7c3_17 (e : Evidence) :
    review check_52433873a7c3_17 e = .missing ↔ gap check_52433873a7c3_17 e :=
  gap_iff check_52433873a7c3_17 e
example : tests check_52433873a7c3_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
