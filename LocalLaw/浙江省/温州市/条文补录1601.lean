import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立健全政府性融资担保体系，
建立与健全事项
-/
def check_9fe79acee7f5_11 : Rule := ⟨.both, "市、县（市、区）人民政府", "政府性融资担保体系"⟩
theorem rule_9fe79acee7f5_11 (e : Evidence) :
    review check_9fe79acee7f5_11 e = .missing ↔ gap check_9fe79acee7f5_11 e :=
  gap_iff check_9fe79acee7f5_11 e
example : tests check_9fe79acee7f5_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当完善政府联系服务企业以及政府负责人服务企业领办制度，
健全或完善事项
-/
def check_9fe79acee7f5_25 : Rule := ⟨.improve, "市、县（市、区）人民政府", "政府联系服务企业以及政府负责人服务企业领办制度"⟩
theorem rule_9fe79acee7f5_25 (e : Evidence) :
    review check_9fe79acee7f5_25 e = .missing ↔ gap check_9fe79acee7f5_25 e :=
  gap_iff check_9fe79acee7f5_25 e
example : tests check_9fe79acee7f5_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《温州市“两个健康”先行区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de153cb322efd
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立健全政企恳谈机制，
建立与健全事项
-/
def check_9fe79acee7f5_27 : Rule := ⟨.both, "市、县（市、区）人民政府", "政企恳谈机制"⟩
theorem rule_9fe79acee7f5_27 (e : Evidence) :
    review check_9fe79acee7f5_27 e = .missing ↔ gap check_9fe79acee7f5_27 e :=
  gap_iff check_9fe79acee7f5_27 e
example : tests check_9fe79acee7f5_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立健全儿童友好城市建设多元投入机制，
建立与健全事项
-/
def check_004aaa24975e_5 : Rule := ⟨.both, "市、县（市、区）人民政府", "儿童友好城市建设多元投入机制"⟩
theorem rule_004aaa24975e_5 (e : Evidence) :
    review check_004aaa24975e_5 e = .missing ↔ gap check_004aaa24975e_5 e :=
  gap_iff check_004aaa24975e_5 e
example : tests check_004aaa24975e_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第十一条（节选）　市、县（市、区）人民政府及其有关部门和单位应当建立健全儿童参与公共活动和公共事务机制，
建立与健全事项
-/
def check_004aaa24975e_11 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门和单位", "儿童参与公共活动和公共事务机制"⟩
theorem rule_004aaa24975e_11 (e : Evidence) :
    review check_004aaa24975e_11 e = .missing ↔ gap check_004aaa24975e_11 e :=
  gap_iff check_004aaa24975e_11 e
example : tests check_004aaa24975e_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第十条（节选）　市、县（市、区）人民政府应当将体育公园纳入城市绿地系统，
纳入或列入事项
-/
def check_3a8e44e9d056_10 : Rule := ⟨.includeIn "城市绿地系统", "市、县（市、区）人民政府", "体育公园"⟩
theorem rule_3a8e44e9d056_10 (e : Evidence) :
    review check_3a8e44e9d056_10 e = .missing ↔ gap check_3a8e44e9d056_10 e :=
  gap_iff check_3a8e44e9d056_10 e
example : tests check_3a8e44e9d056_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6165831c016168af353d0073
原文节选
第四条（节选）　市、县(市、区)人民政府应当将城市绿化事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ef31bf28e3d3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县(市、区)人民政府", "城市绿化事业"⟩
theorem rule_ef31bf28e3d3_4 (e : Evidence) :
    review check_ef31bf28e3d3_4 e = .missing ↔ gap check_ef31bf28e3d3_4 e :=
  gap_iff check_ef31bf28e3d3_4 e
example : tests check_ef31bf28e3d3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立健全居家养老服务人才引进和激励评价机制。
建立与健全事项
-/
def check_bbae76bc49ab_32 : Rule := ⟨.both, "市、县（市、区）人民政府", "居家养老服务人才引进和激励评价机制"⟩
theorem rule_bbae76bc49ab_32 (e : Evidence) :
    review check_bbae76bc49ab_32 e = .missing ↔ gap check_bbae76bc49ab_32 e :=
  gap_iff check_bbae76bc49ab_32 e
example : tests check_bbae76bc49ab_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十四条（节选）　因工程建设等确需改动城镇功能照明设施的，建设单位应当制定城镇功能照明临时解决方案和施工安全防护方案，
制定文件
-/
def check_dc034aa30139_34 : Rule := ⟨.formulate, "因工程建设等确需改动城镇功能照明设施的，建设单位", "城镇功能照明临时解决方案和施工安全防护方案"⟩
theorem rule_dc034aa30139_34 (e : Evidence) :
    review check_dc034aa30139_34 e = .missing ↔ gap check_dc034aa30139_34 e :=
  gap_iff check_dc034aa30139_34 e
example : tests check_dc034aa30139_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第三条（节选）　市、县（市、区）人民政府应当将教育设施布局纳入国土空间规划，
纳入或列入事项
-/
def check_3a601538e98a_3 : Rule := ⟨.includeIn "国土空间规划", "市、县（市、区）人民政府", "教育设施布局"⟩
theorem rule_3a601538e98a_3 (e : Evidence) :
    review check_3a601538e98a_3 e = .missing ↔ gap check_3a601538e98a_3 e :=
  gap_iff check_3a601538e98a_3 e
example : tests check_3a601538e98a_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第十二条（节选）　市、县（市）人民政府应当将本行政区域内流动人口随迁子女相关教育需求纳入教育设施布局专项规划，
纳入或列入事项
-/
def check_3a601538e98a_12 : Rule := ⟨.includeIn "教育设施布局专项规划", "市、县（市）人民政府", "本行政区域内流动人口随迁子女相关教育需求"⟩
theorem rule_3a601538e98a_12 (e : Evidence) :
    review check_3a601538e98a_12 e = .missing ↔ gap check_3a601538e98a_12 e :=
  gap_iff check_3a601538e98a_12 e
example : tests check_3a601538e98a_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立健全政府举办的闲置教育设施处置利用机制。
建立与健全事项
-/
def check_3a601538e98a_26 : Rule := ⟨.both, "市、县（市、区）人民政府", "政府举办的闲置教育设施处置利用机制"⟩
theorem rule_3a601538e98a_26 (e : Evidence) :
    review check_3a601538e98a_26 e = .missing ↔ gap check_3a601538e98a_26 e :=
  gap_iff check_3a601538e98a_26 e
example : tests check_3a601538e98a_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立文明行为记录制度，
建立或设立事项
-/
def check_32d176ff7408_21 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文明行为记录制度"⟩
theorem rule_32d176ff7408_21 (e : Evidence) :
    review check_32d176ff7408_21 e = .missing ↔ gap check_32d176ff7408_21 e :=
  gap_iff check_32d176ff7408_21 e
example : tests check_32d176ff7408_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb08180168129dddc4014b
原文节选
第二十三条（节选）　市、县（市、区）精神文明建设工作指导机构应当将文明行为促进工作纳入城市文明程度指数测评和文明单位评选测评指标体系，
纳入或列入事项
-/
def check_32d176ff7408_23 : Rule := ⟨.includeIn "城市文明程度指数测评和文明单位评选测评指标体系", "市、县（市、区）精神文明建设工作指导机构", "文明行为促进工作"⟩
theorem rule_32d176ff7408_23 (e : Evidence) :
    review check_32d176ff7408_23 e = .missing ↔ gap check_32d176ff7408_23 e :=
  gap_iff check_32d176ff7408_23 e
example : tests check_32d176ff7408_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第九条（节选）　市、县（市、区）人民政府应当完善开放包容、互惠共享的国际科学技术合作交流机制，
健全或完善事项
-/
def check_d245458ab8c0_9 : Rule := ⟨.improve, "市、县（市、区）人民政府", "开放包容、互惠共享的国际科学技术合作交流机制"⟩
theorem rule_d245458ab8c0_9 (e : Evidence) :
    review check_d245458ab8c0_9 e = .missing ↔ gap check_d245458ab8c0_9 e :=
  gap_iff check_d245458ab8c0_9 e
example : tests check_d245458ab8c0_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十条（节选）　投资促进等主管部门应当将研发投入强度、研发人员占比等纳入项目评审、考核和评估体系，
纳入或列入事项
-/
def check_d245458ab8c0_10 : Rule := ⟨.includeIn "项目评审、考核和评估体系", "投资促进等主管部门", "研发投入强度、研发人员占比等"⟩
theorem rule_d245458ab8c0_10 (e : Evidence) :
    review check_d245458ab8c0_10 e = .missing ↔ gap check_d245458ab8c0_10 e :=
  gap_iff check_d245458ab8c0_10 e
example : tests check_d245458ab8c0_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市民营企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2caf855a31cb
原文节选
第十一条（节选）　科学技术主管部门应当建立健全以科技创新类民营企业培育成效、创业创新服务能力、人才团队项目集聚为核心的科技企业孵化机构评价体系，
建立与健全事项
-/
def check_d245458ab8c0_11 : Rule := ⟨.both, "科学技术主管部门", "以科技创新类民营企业培育成效、创业创新服务能力、人才团队项目集聚为核心的科技企业孵化机构评价体系"⟩
theorem rule_d245458ab8c0_11 (e : Evidence) :
    review check_d245458ab8c0_11 e = .missing ↔ gap check_d245458ab8c0_11 e :=
  gap_iff check_d245458ab8c0_11 e
example : tests check_d245458ab8c0_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f85fd4fd43ba
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立跨区域、跨部门的气候资源保护和利用工作协调联动和信息共享机制。
建立或设立事项
-/
def check_a4f1dc7cdb2e_4 : Rule := ⟨.establish, "市、县（市、区）人民政府", "跨区域、跨部门的气候资源保护和利用工作协调联动和信息共享机制"⟩
theorem rule_a4f1dc7cdb2e_4 (e : Evidence) :
    review check_a4f1dc7cdb2e_4 e = .missing ↔ gap check_a4f1dc7cdb2e_4 e :=
  gap_iff check_a4f1dc7cdb2e_4 e
example : tests check_a4f1dc7cdb2e_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第七条（节选）　市、永嘉县文化主管部门应当编制永嘉昆曲保护专项规划，
编制文件
-/
def check_322ca1b35b72_7 : Rule := ⟨.compile, "市、永嘉县文化主管部门", "永嘉昆曲保护专项规划"⟩
theorem rule_322ca1b35b72_7 (e : Evidence) :
    review check_322ca1b35b72_7 e = .missing ↔ gap check_322ca1b35b72_7 e :=
  gap_iff check_322ca1b35b72_7 e
example : tests check_322ca1b35b72_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第四条（节选）　市、相关县（市、区）人民政府应当将瓯柑保护和发展工作纳入本级国民经济和社会发展规划纲要、计划，
纳入或列入事项
-/
def check_0c1985eb45d7_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划纲要、计划", "市、相关县（市、区）人民政府", "瓯柑保护和发展工作"⟩
theorem rule_0c1985eb45d7_4 (e : Evidence) :
    review check_0c1985eb45d7_4 e = .missing ↔ gap check_0c1985eb45d7_4 e :=
  gap_iff check_0c1985eb45d7_4 e
example : tests check_0c1985eb45d7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第十二条（节选）　市生态环境主管部门应当建立样品采集专用识别标识系统，
建立或设立事项
-/
def check_ab14418ded0d_12 : Rule := ⟨.establish, "市生态环境主管部门", "样品采集专用识别标识系统"⟩
theorem rule_ab14418ded0d_12 (e : Evidence) :
    review check_ab14418ded0d_12 e = .missing ↔ gap check_ab14418ded0d_12 e :=
  gap_iff check_ab14418ded0d_12 e
example : tests check_ab14418ded0d_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第三十四条（节选）　轨道交通运营单位应当编制设施设备大修、更新改造项目规划和年度实施计划，
编制文件
-/
def check_c206b574bfef_34 : Rule := ⟨.compile, "轨道交通运营单位", "设施设备大修、更新改造项目规划和年度实施计划"⟩
theorem rule_c206b574bfef_34 (e : Evidence) :
    review check_c206b574bfef_34 e = .missing ↔ gap check_c206b574bfef_34 e :=
  gap_iff check_c206b574bfef_34 e
example : tests check_c206b574bfef_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第十三条（节选）　教育、卫生健康等部门以及工会、共产主义青年团、妇女联合会等应当健全青年心理健康教育、监测预警、咨询服务、干预处置等心理健康工作体系，
健全或完善事项
-/
def check_6ea74613f973_13 : Rule := ⟨.improve, "教育、卫生健康等部门以及工会、共产主义青年团、妇女联合会等", "青年心理健康教育、监测预警、咨询服务、干预处置等心理健康工作体系"⟩
theorem rule_6ea74613f973_13 (e : Evidence) :
    review check_6ea74613f973_13 e = .missing ↔ gap check_6ea74613f973_13 e :=
  gap_iff check_6ea74613f973_13 e
example : tests check_6ea74613f973_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当完善青年住房保障和服务工作体系，
健全或完善事项
-/
def check_6ea74613f973_22 : Rule := ⟨.improve, "市、县（市、区）人民政府", "青年住房保障和服务工作体系"⟩
theorem rule_6ea74613f973_22 (e : Evidence) :
    review check_6ea74613f973_22 e = .missing ↔ gap check_6ea74613f973_22 e :=
  gap_iff check_6ea74613f973_22 e
example : tests check_6ea74613f973_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《温州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965781811b6971
原文节选
第二十七条（节选）　市、县（市、区）应当建立健全青年参与社会公共事务机制，
建立与健全事项
-/
def check_6ea74613f973_27 : Rule := ⟨.both, "市、县（市、区）", "青年参与社会公共事务机制"⟩
theorem rule_6ea74613f973_27 (e : Evidence) :
    review check_6ea74613f973_27 e = .missing ↔ gap check_6ea74613f973_27 e :=
  gap_iff check_6ea74613f973_27 e
example : tests check_6ea74613f973_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙港市社区治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f202e0e46f1
原文节选
第十九条（节选）　龙港市应当建立完善政府投入为主、集体经济组织收入和其他收入补充的社区治理经费筹集和保障机制。
建立与健全事项
-/
def check_54ff592ae76a_19 : Rule := ⟨.both, "龙港市", "政府投入为主、集体经济组织收入和其他收入补充的社区治理经费筹集和保障机制"⟩
theorem rule_54ff592ae76a_19 (e : Evidence) :
    review check_54ff592ae76a_19 e = .missing ↔ gap check_54ff592ae76a_19 e :=
  gap_iff check_54ff592ae76a_19 e
example : tests check_54ff592ae76a_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
