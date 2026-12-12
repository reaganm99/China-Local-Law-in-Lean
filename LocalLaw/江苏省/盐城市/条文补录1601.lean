import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全劳动关系协商协调机制，
建立与健全事项
-/
def check_6933ba02e798_14 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "劳动关系协商协调机制"⟩
theorem rule_6933ba02e798_14 (e : Evidence) :
    review check_6933ba02e798_14 e = .missing ↔ gap check_6933ba02e798_14 e :=
  gap_iff check_6933ba02e798_14 e
example : tests check_6933ba02e798_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当完善公共资源交易异议、质疑和投诉机制，
健全或完善事项
-/
def check_6933ba02e798_17 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "公共资源交易异议、质疑和投诉机制"⟩
theorem rule_6933ba02e798_17 (e : Evidence) :
    review check_6933ba02e798_17 e = .missing ↔ gap check_6933ba02e798_17 e :=
  gap_iff check_6933ba02e798_17 e
example : tests check_6933ba02e798_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立健全突发事件助企纾困工作机制。
建立与健全事项
-/
def check_6933ba02e798_18 : Rule := ⟨.both, "市、县（市、区）人民政府", "突发事件助企纾困工作机制"⟩
theorem rule_6933ba02e798_18 (e : Evidence) :
    review check_6933ba02e798_18 e = .missing ↔ gap check_6933ba02e798_18 e :=
  gap_iff check_6933ba02e798_18 e
example : tests check_6933ba02e798_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当建立高效、便利的经营主体退出机制，
建立或设立事项
-/
def check_6933ba02e798_25 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "高效、便利的经营主体退出机制"⟩
theorem rule_6933ba02e798_25 (e : Evidence) :
    review check_6933ba02e798_25 e = .missing ↔ gap check_6933ba02e798_25 e :=
  gap_iff check_6933ba02e798_25 e
example : tests check_6933ba02e798_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当健全政务服务体系，
健全或完善事项
-/
def check_6933ba02e798_26 : Rule := ⟨.improve, "市、县（市、区）人民政府", "政务服务体系"⟩
theorem rule_6933ba02e798_26 (e : Evidence) :
    review check_6933ba02e798_26 e = .missing ↔ gap check_6933ba02e798_26 e :=
  gap_iff check_6933ba02e798_26 e
example : tests check_6933ba02e798_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第四十九条（节选）　市、县（市、区）人民政府及其有关部门应当健全优化营商环境工作激励机制，
健全或完善事项
-/
def check_6933ba02e798_49 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "优化营商环境工作激励机制"⟩
theorem rule_6933ba02e798_49 (e : Evidence) :
    review check_6933ba02e798_49 e = .missing ↔ gap check_6933ba02e798_49 e :=
  gap_iff check_6933ba02e798_49 e
example : tests check_6933ba02e798_49 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第六十六条（节选）　市、县（市、区）人民政府应当建立营商环境投诉维权机制，
建立或设立事项
-/
def check_6933ba02e798_66 : Rule := ⟨.establish, "市、县（市、区）人民政府", "营商环境投诉维权机制"⟩
theorem rule_6933ba02e798_66 (e : Evidence) :
    review check_6933ba02e798_66 e = .missing ↔ gap check_6933ba02e798_66 e :=
  gap_iff check_6933ba02e798_66 e
example : tests check_6933ba02e798_66 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第三十六条（节选）　县（市、区）人民政府应当建立健全农村养老服务体系，
建立与健全事项
-/
def check_b2f8fe3a0bd9_36 : Rule := ⟨.both, "县（市、区）人民政府", "农村养老服务体系"⟩
theorem rule_b2f8fe3a0bd9_36 (e : Evidence) :
    review check_b2f8fe3a0bd9_36 e = .missing ↔ gap check_b2f8fe3a0bd9_36 e :=
  gap_iff check_b2f8fe3a0bd9_36 e
example : tests check_b2f8fe3a0bd9_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第三十九条（节选）　县（市、区）人民政府应当健全农村留守老年人关爱服务体系，
健全或完善事项
-/
def check_b2f8fe3a0bd9_39 : Rule := ⟨.improve, "县（市、区）人民政府", "农村留守老年人关爱服务体系"⟩
theorem rule_b2f8fe3a0bd9_39 (e : Evidence) :
    review check_b2f8fe3a0bd9_39 e = .missing ↔ gap check_b2f8fe3a0bd9_39 e :=
  gap_iff check_b2f8fe3a0bd9_39 e
example : tests check_b2f8fe3a0bd9_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十四条（节选）　市、县（市、区）、镇人民政府应当设立专项资金，
建立或设立事项
-/
def check_d2944538e56a_24 : Rule := ⟨.establish, "市、县（市、区）、镇人民政府", "专项资金"⟩
theorem rule_d2944538e56a_24 (e : Evidence) :
    review check_d2944538e56a_24 e = .missing ↔ gap check_d2944538e56a_24 e :=
  gap_iff check_d2944538e56a_24 e
example : tests check_d2944538e56a_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十五条（节选）　市、县（市、区）人民政府及其市场监督管理等部门应当将反食品浪费纳入食品安全宣传周活动内容，
纳入或列入事项
-/
def check_fed31ad9f2e7_15 : Rule := ⟨.includeIn "食品安全宣传周活动内容", "市、县（市、区）人民政府及其市场监督管理等部门", "反食品浪费"⟩
theorem rule_fed31ad9f2e7_15 (e : Evidence) :
    review check_fed31ad9f2e7_15 e = .missing ↔ gap check_fed31ad9f2e7_15 e :=
  gap_iff check_fed31ad9f2e7_15 e
example : tests check_fed31ad9f2e7_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当建立反食品浪费监督检查机制，
建立或设立事项
-/
def check_fed31ad9f2e7_16 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "反食品浪费监督检查机制"⟩
theorem rule_fed31ad9f2e7_16 (e : Evidence) :
    review check_fed31ad9f2e7_16 e = .missing ↔ gap check_fed31ad9f2e7_16 e :=
  gap_iff check_fed31ad9f2e7_16 e
example : tests check_fed31ad9f2e7_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十六条（节选）　历史文化名镇、名村和历史文化街区以及革命遗址、纪念设施等应当编制保护规划。
编制文件
-/
def check_28c886dec12c_16 : Rule := ⟨.compile, "历史文化名镇、名村和历史文化街区以及革命遗址、纪念设施等", "保护规划"⟩
theorem rule_28c886dec12c_16 (e : Evidence) :
    review check_28c886dec12c_16 e = .missing ↔ gap check_28c886dec12c_16 e :=
  gap_iff check_28c886dec12c_16 e
example : tests check_28c886dec12c_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第三十二条（节选）　市和县（市）人民政府城乡规划、住房和城乡建设、城市管理等主管部门应当建立城市地下建筑物、构筑物以及市政管线管理的共享信息系统。
建立或设立事项
-/
def check_28c886dec12c_32 : Rule := ⟨.establish, "市和县（市）人民政府城乡规划、住房和城乡建设、城市管理等主管部门", "城市地下建筑物、构筑物以及市政管线管理的共享信息系统"⟩
theorem rule_28c886dec12c_32 (e : Evidence) :
    review check_28c886dec12c_32 e = .missing ↔ gap check_28c886dec12c_32 e :=
  gap_iff check_28c886dec12c_32 e
example : tests check_28c886dec12c_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当设立安全生产委员会，
建立或设立事项
-/
def check_0919c8706069_37 : Rule := ⟨.establish, "市、县（市、区）人民政府", "安全生产委员会"⟩
theorem rule_0919c8706069_37 (e : Evidence) :
    review check_0919c8706069_37 e = .missing ↔ gap check_0919c8706069_37 e :=
  gap_iff check_0919c8706069_37 e
example : tests check_0919c8706069_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十八条（节选）　市、县（市、区）人民政府安全生产委员会应当设立安全生产专业委员会，
建立或设立事项
-/
def check_0919c8706069_38 : Rule := ⟨.establish, "市、县（市、区）人民政府安全生产委员会", "安全生产专业委员会"⟩
theorem rule_0919c8706069_38 (e : Evidence) :
    review check_0919c8706069_38 e = .missing ↔ gap check_0919c8706069_38 e :=
  gap_iff check_0919c8706069_38 e
example : tests check_0919c8706069_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当设立安全生产专项资金，
建立或设立事项
-/
def check_0919c8706069_42 : Rule := ⟨.establish, "市、县（市、区）人民政府", "安全生产专项资金"⟩
theorem rule_0919c8706069_42 (e : Evidence) :
    review check_0919c8706069_42 e = .missing ↔ gap check_0919c8706069_42 e :=
  gap_iff check_0919c8706069_42 e
example : tests check_0919c8706069_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当建立安全生产责任评价考核制度，
建立或设立事项
-/
def check_0919c8706069_43 : Rule := ⟨.establish, "市、县（市、区）人民政府", "安全生产责任评价考核制度"⟩
theorem rule_0919c8706069_43 (e : Evidence) :
    review check_0919c8706069_43 e = .missing ↔ gap check_0919c8706069_43 e :=
  gap_iff check_0919c8706069_43 e
example : tests check_0919c8706069_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五十条（节选）　市、县（市、区）人民政府负有安全生产监督管理职责的部门应当建立安全生产违法行为信息库，
建立或设立事项
-/
def check_0919c8706069_50 : Rule := ⟨.establish, "市、县（市、区）人民政府负有安全生产监督管理职责的部门", "安全生产违法行为信息库"⟩
theorem rule_0919c8706069_50 (e : Evidence) :
    review check_0919c8706069_50 e = .missing ↔ gap check_0919c8706069_50 e :=
  gap_iff check_0919c8706069_50 e
example : tests check_0919c8706069_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第十二条（节选）　建设项目监理单位应当将扬尘污染防治纳入工程监理范围，
纳入或列入事项
-/
def check_7cea6337b33b_12 : Rule := ⟨.includeIn "工程监理范围", "建设项目监理单位", "扬尘污染防治"⟩
theorem rule_7cea6337b33b_12 (e : Evidence) :
    review check_7cea6337b33b_12 e = .missing ↔ gap check_7cea6337b33b_12 e :=
  gap_iff check_7cea6337b33b_12 e
example : tests check_7cea6337b33b_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当将污泥处理处置设施纳入排水规划，
纳入或列入事项
-/
def check_3f62efd9da1e_32 : Rule := ⟨.includeIn "排水规划", "市、县（市、区）人民政府", "污泥处理处置设施"⟩
theorem rule_3f62efd9da1e_32 (e : Evidence) :
    review check_3f62efd9da1e_32 e = .missing ↔ gap check_3f62efd9da1e_32 e :=
  gap_iff check_3f62efd9da1e_32 e
example : tests check_3f62efd9da1e_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四条（节选）　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_cee220edd7db_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（市、区）人民政府", "文明行为促进工作"⟩
theorem rule_cee220edd7db_4 (e : Evidence) :
    review check_cee220edd7db_4 e = .missing ↔ gap check_cee220edd7db_4 e :=
  gap_iff check_cee220edd7db_4 e
example : tests check_cee220edd7db_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第二十条（节选）　旅游资源丰富的镇人民政府、街道办事处应当把乡村旅游发展纳入乡村振兴、新型城镇化建设等相关规划，
纳入或列入事项
-/
def check_823df23ae0bf_20 : Rule := ⟨.includeIn "乡村振兴、新型城镇化建设等相关规划", "旅游资源丰富的镇人民政府、街道办事处", "乡村旅游发展"⟩
theorem rule_823df23ae0bf_20 (e : Evidence) :
    review check_823df23ae0bf_20 e = .missing ↔ gap check_823df23ae0bf_20 e :=
  gap_iff check_823df23ae0bf_20 e
example : tests check_823df23ae0bf_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其有关部门应当建立和完善旅游公共服务体系，
建立与健全事项
-/
def check_823df23ae0bf_33 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "旅游公共服务体系"⟩
theorem rule_823df23ae0bf_33 (e : Evidence) :
    review check_823df23ae0bf_33 e = .missing ↔ gap check_823df23ae0bf_33 e :=
  gap_iff check_823df23ae0bf_33 e
example : tests check_823df23ae0bf_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当建立旅游公共信息和咨询平台，
建立或设立事项
-/
def check_823df23ae0bf_36 : Rule := ⟨.establish, "市、县（市、区）人民政府", "旅游公共信息和咨询平台"⟩
theorem rule_823df23ae0bf_36 (e : Evidence) :
    review check_823df23ae0bf_36 e = .missing ↔ gap check_823df23ae0bf_36 e :=
  gap_iff check_823df23ae0bf_36 e
example : tests check_823df23ae0bf_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立残疾预防服务体系，
建立或设立事项
-/
def check_2b8fd40a3316_11 : Rule := ⟨.establish, "市、县（市、区）人民政府", "残疾预防服务体系"⟩
theorem rule_2b8fd40a3316_11 (e : Evidence) :
    review check_2b8fd40a3316_11 e = .missing ↔ gap check_2b8fd40a3316_11 e :=
  gap_iff check_2b8fd40a3316_11 e
example : tests check_2b8fd40a3316_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十三条（节选）　卫生健康部门、医疗机构和残疾人联合会应当建立新生儿疾病和未成年人残疾筛查、诊断、康复信息共享和救助衔接机制，
建立或设立事项
-/
def check_2b8fd40a3316_13 : Rule := ⟨.establish, "卫生健康部门、医疗机构和残疾人联合会", "新生儿疾病和未成年人残疾筛查、诊断、康复信息共享和救助衔接机制"⟩
theorem rule_2b8fd40a3316_13 (e : Evidence) :
    review check_2b8fd40a3316_13 e = .missing ↔ gap check_2b8fd40a3316_13 e :=
  gap_iff check_2b8fd40a3316_13 e
example : tests check_2b8fd40a3316_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十四条（节选）　市、县（市、区）人民政府及其卫生健康部门、医疗机构、公共卫生机构和残疾人联合会应当建立健全残疾统计、分析报告和信息共享制度，
建立与健全事项
-/
def check_2b8fd40a3316_14 : Rule := ⟨.both, "市、县（市、区）人民政府及其卫生健康部门、医疗机构、公共卫生机构和残疾人联合会", "残疾统计、分析报告和信息共享制度"⟩
theorem rule_2b8fd40a3316_14 (e : Evidence) :
    review check_2b8fd40a3316_14 e = .missing ↔ gap check_2b8fd40a3316_14 e :=
  gap_iff check_2b8fd40a3316_14 e
example : tests check_2b8fd40a3316_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第十六条（节选）　市、县（市、区）人民政府及其卫生健康、财政、医疗保障等部门和残疾人联合会应当将残疾人康复工作纳入社会保障总体规划，
纳入或列入事项
-/
def check_2b8fd40a3316_16 : Rule := ⟨.includeIn "社会保障总体规划", "市、县（市、区）人民政府及其卫生健康、财政、医疗保障等部门和残疾人联合会", "残疾人康复工作"⟩
theorem rule_2b8fd40a3316_16 (e : Evidence) :
    review check_2b8fd40a3316_16 e = .missing ↔ gap check_2b8fd40a3316_16 e :=
  gap_iff check_2b8fd40a3316_16 e
example : tests check_2b8fd40a3316_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十条（节选）　财政、卫生健康等部门和残疾人联合会应当建立残疾儿童康复救助考核评估体系，
建立或设立事项
-/
def check_2b8fd40a3316_20 : Rule := ⟨.establish, "财政、卫生健康等部门和残疾人联合会", "残疾儿童康复救助考核评估体系"⟩
theorem rule_2b8fd40a3316_20 (e : Evidence) :
    review check_2b8fd40a3316_20 e = .missing ↔ gap check_2b8fd40a3316_20 e :=
  gap_iff check_2b8fd40a3316_20 e
example : tests check_2b8fd40a3316_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当将残疾人教育纳入教育事业发展总体规划和教育发展评价考核体系，
纳入或列入事项
-/
def check_2b8fd40a3316_21 : Rule := ⟨.includeIn "教育事业发展总体规划和教育发展评价考核体系", "市、县（市、区）人民政府", "残疾人教育"⟩
theorem rule_2b8fd40a3316_21 (e : Evidence) :
    review check_2b8fd40a3316_21 e = .missing ↔ gap check_2b8fd40a3316_21 e :=
  gap_iff check_2b8fd40a3316_21 e
example : tests check_2b8fd40a3316_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第二十二条（节选）　教育、财政等部门和残疾人联合会应当健全残疾人教育补贴机制，
健全或完善事项
-/
def check_2b8fd40a3316_22 : Rule := ⟨.improve, "教育、财政等部门和残疾人联合会", "残疾人教育补贴机制"⟩
theorem rule_2b8fd40a3316_22 (e : Evidence) :
    review check_2b8fd40a3316_22 e = .missing ↔ gap check_2b8fd40a3316_22 e :=
  gap_iff check_2b8fd40a3316_22 e
example : tests check_2b8fd40a3316_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三十六条（节选）　市、县（市、区）人民政府及其文化广电和旅游、体育、财政等部门和残疾人联合会应当将残疾人文化体育建设纳入社会公共文化体育建设规划，
纳入或列入事项
-/
def check_2b8fd40a3316_36 : Rule := ⟨.includeIn "社会公共文化体育建设规划", "市、县（市、区）人民政府及其文化广电和旅游、体育、财政等部门和残疾人联合会", "残疾人文化体育建设"⟩
theorem rule_2b8fd40a3316_36 (e : Evidence) :
    review check_2b8fd40a3316_36 e = .missing ↔ gap check_2b8fd40a3316_36 e :=
  gap_iff check_2b8fd40a3316_36 e
example : tests check_2b8fd40a3316_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其文化广电和旅游、体育、财政等部门和残疾人联合会应当将残疾人体育活动纳入全民健身计划，
纳入或列入事项
-/
def check_2b8fd40a3316_37 : Rule := ⟨.includeIn "全民健身计划", "市、县（市、区）人民政府及其文化广电和旅游、体育、财政等部门和残疾人联合会", "残疾人体育活动"⟩
theorem rule_2b8fd40a3316_37 (e : Evidence) :
    review check_2b8fd40a3316_37 e = .missing ↔ gap check_2b8fd40a3316_37 e :=
  gap_iff check_2b8fd40a3316_37 e
example : tests check_2b8fd40a3316_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其财政部门和残疾人联合会应当将残疾人托养服务机构建设纳入公共服务总体规划，
纳入或列入事项
-/
def check_2b8fd40a3316_45 : Rule := ⟨.includeIn "公共服务总体规划", "市、县（市、区）人民政府及其财政部门和残疾人联合会", "残疾人托养服务机构建设"⟩
theorem rule_2b8fd40a3316_45 (e : Evidence) :
    review check_2b8fd40a3316_45 e = .missing ↔ gap check_2b8fd40a3316_45 e :=
  gap_iff check_2b8fd40a3316_45 e
example : tests check_2b8fd40a3316_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当建立残疾人法律救助体系，
建立或设立事项
-/
def check_2b8fd40a3316_47 : Rule := ⟨.establish, "市、县（市、区）人民政府", "残疾人法律救助体系"⟩
theorem rule_2b8fd40a3316_47 (e : Evidence) :
    review check_2b8fd40a3316_47 e = .missing ↔ gap check_2b8fd40a3316_47 e :=
  gap_iff check_2b8fd40a3316_47 e
example : tests check_2b8fd40a3316_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第五十条（节选）　市、县（市、区）人民政府应当将无障碍信息交流建设纳入信息化建设规划，
纳入或列入事项
-/
def check_2b8fd40a3316_50 : Rule := ⟨.includeIn "信息化建设规划", "市、县（市、区）人民政府", "无障碍信息交流建设"⟩
theorem rule_2b8fd40a3316_50 (e : Evidence) :
    review check_2b8fd40a3316_50 e = .missing ↔ gap check_2b8fd40a3316_50 e :=
  gap_iff check_2b8fd40a3316_50 e
example : tests check_2b8fd40a3316_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当制定海洋经济发展促进政策，
制定文件
-/
def check_a50627bafb6b_39 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "海洋经济发展促进政策"⟩
theorem rule_a50627bafb6b_39 (e : Evidence) :
    review check_a50627bafb6b_39 e = .missing ↔ gap check_a50627bafb6b_39 e :=
  gap_iff check_a50627bafb6b_39 e
example : tests check_a50627bafb6b_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十三条（节选）　市、县（市、区）人民政府应当健全跨部门合作、跨区域协同和社会联动保障机制，
健全或完善事项
-/
def check_95551916b0be_13 : Rule := ⟨.improve, "市、县（市、区）人民政府", "跨部门合作、跨区域协同和社会联动保障机制"⟩
theorem rule_95551916b0be_13 (e : Evidence) :
    review check_95551916b0be_13 e = .missing ↔ gap check_95551916b0be_13 e :=
  gap_iff check_95551916b0be_13 e
example : tests check_95551916b0be_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当将通用航空单位纳入所在地应急救援体系，
纳入或列入事项
-/
def check_95551916b0be_34 : Rule := ⟨.includeIn "所在地应急救援体系", "市、县（市、区）人民政府", "通用航空单位"⟩
theorem rule_95551916b0be_34 (e : Evidence) :
    review check_95551916b0be_34 e = .missing ↔ gap check_95551916b0be_34 e :=
  gap_iff check_95551916b0be_34 e
example : tests check_95551916b0be_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将符合条件的相关淮剧项目列入本级非物质文化遗产代表性项目名录，
纳入或列入事项
-/
def check_d3e36e1a80fc_12 : Rule := ⟨.includeIn "本级非物质文化遗产代表性项目名录", "市、县（市、区）人民政府", "符合条件的相关淮剧项目"⟩
theorem rule_d3e36e1a80fc_12 (e : Evidence) :
    review check_d3e36e1a80fc_12 e = .missing ↔ gap check_d3e36e1a80fc_12 e :=
  gap_iff check_d3e36e1a80fc_12 e
example : tests check_d3e36e1a80fc_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当将淮剧惠民演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_d3e36e1a80fc_37 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县（市、区）人民政府", "淮剧惠民演出"⟩
theorem rule_d3e36e1a80fc_37 (e : Evidence) :
    review check_d3e36e1a80fc_37 e = .missing ↔ gap check_d3e36e1a80fc_37 e :=
  gap_iff check_d3e36e1a80fc_37 e
example : tests check_d3e36e1a80fc_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第四条（节选）　市、县（市、区）人民政府应当将物业服务纳入现代服务业发展规划、社区建设和社区管理体系，
纳入或列入事项
-/
def check_f185a5f37f86_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和社区管理体系", "市、县（市、区）人民政府", "物业服务"⟩
theorem rule_f185a5f37f86_4 (e : Evidence) :
    review check_f185a5f37f86_4 e = .missing ↔ gap check_f185a5f37f86_4 e :=
  gap_iff check_f185a5f37f86_4 e
example : tests check_f185a5f37f86_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十条（节选）　公安、自然资源和规划、生态环境、住房和城乡建设、城市管理、消防救援等部门和机构，应当建立违法行为投诉登记制度，
建立或设立事项
-/
def check_f185a5f37f86_50 : Rule := ⟨.establish, "公安、自然资源和规划、生态环境、住房和城乡建设、城市管理、消防救援等部门和机构，", "违法行为投诉登记制度"⟩
theorem rule_f185a5f37f86_50 (e : Evidence) :
    review check_f185a5f37f86_50 e = .missing ↔ gap check_f185a5f37f86_50 e :=
  gap_iff check_f185a5f37f86_50 e
example : tests check_f185a5f37f86_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第四十条（节选）　市、县（市、区）人民政府应当建立电梯应急救援体系，
建立或设立事项
-/
def check_47ce0af61449_40 : Rule := ⟨.establish, "市、县（市、区）人民政府", "电梯应急救援体系"⟩
theorem rule_47ce0af61449_40 (e : Evidence) :
    review check_47ce0af61449_40 e = .missing ↔ gap check_47ce0af61449_40 e :=
  gap_iff check_47ce0af61449_40 e
example : tests check_47ce0af61449_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十六条（节选）　市、县（市、区）人民政府应当编制革命遗址和纪念设施保护规划，
编制文件
-/
def check_5af94f86c7f5_16 : Rule := ⟨.compile, "市、县（市、区）人民政府", "革命遗址和纪念设施保护规划"⟩
theorem rule_5af94f86c7f5_16 (e : Evidence) :
    review check_5af94f86c7f5_16 e = .missing ↔ gap check_5af94f86c7f5_16 e :=
  gap_iff check_5af94f86c7f5_16 e
example : tests check_5af94f86c7f5_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当将革命遗址和纪念设施保护利用纳入本行政区域文化旅游规划，
纳入或列入事项
-/
def check_5af94f86c7f5_33 : Rule := ⟨.includeIn "本行政区域文化旅游规划", "市、县（市、区）人民政府", "革命遗址和纪念设施保护利用"⟩
theorem rule_5af94f86c7f5_33 (e : Evidence) :
    review check_5af94f86c7f5_33 e = .missing ↔ gap check_5af94f86c7f5_33 e :=
  gap_iff check_5af94f86c7f5_33 e
example : tests check_5af94f86c7f5_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立革命遗址和纪念设施免费开放的保障机制。
建立或设立事项
-/
def check_5af94f86c7f5_34 : Rule := ⟨.establish, "市、县（市、区）人民政府", "革命遗址和纪念设施免费开放的保障机制"⟩
theorem rule_5af94f86c7f5_34 (e : Evidence) :
    review check_5af94f86c7f5_34 e = .missing ↔ gap check_5af94f86c7f5_34 e :=
  gap_iff check_5af94f86c7f5_34 e
example : tests check_5af94f86c7f5_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第五条（节选）　市、县（市、区）人民政府应当将饮用水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_10e8fa9cbdc0_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "饮用水事业"⟩
theorem rule_10e8fa9cbdc0_5 (e : Evidence) :
    review check_10e8fa9cbdc0_5 e = .missing ↔ gap check_10e8fa9cbdc0_5 e :=
  gap_iff check_10e8fa9cbdc0_5 e
example : tests check_10e8fa9cbdc0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十二条（节选）　供水单位应当建立饮用水供水设施巡查制度，
建立或设立事项
-/
def check_10e8fa9cbdc0_32 : Rule := ⟨.establish, "供水单位", "饮用水供水设施巡查制度"⟩
theorem rule_10e8fa9cbdc0_32 (e : Evidence) :
    review check_10e8fa9cbdc0_32 e = .missing ↔ gap check_10e8fa9cbdc0_32 e :=
  gap_iff check_10e8fa9cbdc0_32 e
example : tests check_10e8fa9cbdc0_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第三十五条（节选）　市、县（市、区）人民政府供水主管部门应当建立饮用水安全监督管理机制，
建立或设立事项
-/
def check_10e8fa9cbdc0_35 : Rule := ⟨.establish, "市、县（市、区）人民政府供水主管部门", "饮用水安全监督管理机制"⟩
theorem rule_10e8fa9cbdc0_35 (e : Evidence) :
    review check_10e8fa9cbdc0_35 e = .missing ↔ gap check_10e8fa9cbdc0_35 e :=
  gap_iff check_10e8fa9cbdc0_35 e
example : tests check_10e8fa9cbdc0_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第五条（节选）　市、黄海湿地所在地县（市、区）人民政府（以下简称县（市、区）人民政府）应当将黄海湿地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_621d53efe274_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、黄海湿地所在地县（市、区）人民政府（以下简称县（市、区）人民政府）", "黄海湿地保护"⟩
theorem rule_621d53efe274_5 (e : Evidence) :
    review check_621d53efe274_5 e = .missing ↔ gap check_621d53efe274_5 e :=
  gap_iff check_621d53efe274_5 e
example : tests check_621d53efe274_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
