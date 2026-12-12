import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第十一条（节选）　教育部门应当将东北抗联文化纳入学校教育内容，
纳入或列入事项
-/
def check_99afa30fb275_11 : Rule := ⟨.includeIn "学校教育内容", "教育部门", "东北抗联文化"⟩
theorem rule_99afa30fb275_11 (e : Evidence) :
    review check_99afa30fb275_11 e = .missing ↔ gap check_99afa30fb275_11 e :=
  gap_iff check_99afa30fb275_11 e
example : tests check_99afa30fb275_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第七条（节选）　开展人工影响天气活动，应当制定工作计划。
制定文件
-/
def check_b2d3751c88c0_7 : Rule := ⟨.formulate, "开展人工影响天气活动，", "工作计划"⟩
theorem rule_b2d3751c88c0_7 (e : Evidence) :
    review check_b2d3751c88c0_7 e = .missing ↔ gap check_b2d3751c88c0_7 e :=
  gap_iff check_b2d3751c88c0_7 e
example : tests check_b2d3751c88c0_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第五条（节选）　市、区、县（市）人民政府应当将全民体育健身事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_9caed8fef630_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区、县（市）人民政府", "全民体育健身事业"⟩
theorem rule_9caed8fef630_5 (e : Evidence) :
    review check_9caed8fef630_5 e = .missing ↔ gap check_9caed8fef630_5 e :=
  gap_iff check_9caed8fef630_5 e
example : tests check_9caed8fef630_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第四条（节选）　市、区县（市）人民政府应当将农村环境卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_88a5f9195744_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（市）人民政府", "农村环境卫生工作"⟩
theorem rule_88a5f9195744_4 (e : Evidence) :
    review check_88a5f9195744_4 e = .missing ↔ gap check_88a5f9195744_4 e :=
  gap_iff check_88a5f9195744_4 e
example : tests check_88a5f9195744_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第五条（节选）　市、区县（市）人民政府应当建立农村环境卫生治理政府投入、村民自筹、社会资助、市场主体投资的多元化投入机制。
建立或设立事项
-/
def check_88a5f9195744_5 : Rule := ⟨.establish, "市、区县（市）人民政府", "农村环境卫生治理政府投入、村民自筹、社会资助、市场主体投资的多元化投入机制"⟩
theorem rule_88a5f9195744_5 (e : Evidence) :
    review check_88a5f9195744_5 e = .missing ↔ gap check_88a5f9195744_5 e :=
  gap_iff check_88a5f9195744_5 e
example : tests check_88a5f9195744_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第十二条（节选）　市、县（市）人民政府应当建立历史文化名城保护名录制度。
建立或设立事项
-/
def check_826390397154_12 : Rule := ⟨.establish, "市、县（市）人民政府", "历史文化名城保护名录制度"⟩
theorem rule_826390397154_12 (e : Evidence) :
    review check_826390397154_12 e = .missing ↔ gap check_826390397154_12 e :=
  gap_iff check_826390397154_12 e
example : tests check_826390397154_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第五条（节选）　市、区、县（市）人民政府应当将城乡容貌和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3dc8d3147aba_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区、县（市）人民政府", "城乡容貌和环境卫生事业"⟩
theorem rule_3dc8d3147aba_5 (e : Evidence) :
    review check_3dc8d3147aba_5 e = .missing ↔ gap check_3dc8d3147aba_5 e :=
  gap_iff check_3dc8d3147aba_5 e
example : tests check_3dc8d3147aba_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第五十七条（节选）　市、县（市）人民政府应当建立工程建设领域信息共享、监管联动机制和查处违法建设信息抄告反馈制度，
建立或设立事项
-/
def check_74a9f6ad62ef_57 : Rule := ⟨.establish, "市、县（市）人民政府", "工程建设领域信息共享、监管联动机制和查处违法建设信息抄告反馈制度"⟩
theorem rule_74a9f6ad62ef_57 (e : Evidence) :
    review check_74a9f6ad62ef_57 e = .missing ↔ gap check_74a9f6ad62ef_57 e :=
  gap_iff check_74a9f6ad62ef_57 e
example : tests check_74a9f6ad62ef_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第五条（节选）　市、区县（市）人民政府应当将发展城市供水事业纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_5631913bfe46_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（市）人民政府", "发展城市供水事业"⟩
theorem rule_5631913bfe46_5 (e : Evidence) :
    review check_5631913bfe46_5 e = .missing ↔ gap check_5631913bfe46_5 e :=
  gap_iff check_5631913bfe46_5 e
example : tests check_5631913bfe46_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第七条（节选）　市、区县（市）人民政府应当将城市公共供水设施建设、改造及二次供水设施改造纳入城市建设年度计划。
纳入或列入事项
-/
def check_5631913bfe46_7 : Rule := ⟨.includeIn "城市建设年度计划", "市、区县（市）人民政府", "城市公共供水设施建设、改造及二次供水设施改造"⟩
theorem rule_5631913bfe46_7 (e : Evidence) :
    review check_5631913bfe46_7 e = .missing ↔ gap check_5631913bfe46_7 e :=
  gap_iff check_5631913bfe46_7 e
example : tests check_5631913bfe46_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市居民居住环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287aa22b3731
原文节选
第六条（节选）　市、区人民政府应当建立环境保护责任制，
建立或设立事项
-/
def check_bc0254bd9d34_6 : Rule := ⟨.establish, "市、区人民政府", "环境保护责任制"⟩
theorem rule_bc0254bd9d34_6 (e : Evidence) :
    review check_bc0254bd9d34_6 e = .missing ↔ gap check_bc0254bd9d34_6 e :=
  gap_iff check_bc0254bd9d34_6 e
example : tests check_bc0254bd9d34_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第七条（节选）　市、区县（市）人民政府应当将城市排水与污水处理设施建设纳入城市建设年度计划，
纳入或列入事项
-/
def check_36aa82c3d685_7 : Rule := ⟨.includeIn "城市建设年度计划", "市、区县（市）人民政府", "城市排水与污水处理设施建设"⟩
theorem rule_36aa82c3d685_7 (e : Evidence) :
    review check_36aa82c3d685_7 e = .missing ↔ gap check_36aa82c3d685_7 e :=
  gap_iff check_36aa82c3d685_7 e
example : tests check_36aa82c3d685_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第三十六条（节选）　城管部门应当建立城市道路巡视检查制度，
建立或设立事项
-/
def check_764f5b15458f_36 : Rule := ⟨.establish, "城管部门", "城市道路巡视检查制度"⟩
theorem rule_764f5b15458f_36 (e : Evidence) :
    review check_764f5b15458f_36 e = .missing ↔ gap check_764f5b15458f_36 e :=
  gap_iff check_764f5b15458f_36 e
example : tests check_764f5b15458f_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第六条（节选）　市、区、县（市）人民政府应当建立和完善社会性别统计制度，
建立与健全事项
-/
def check_7cb2c352e524_6 : Rule := ⟨.both, "市、区、县（市）人民政府", "社会性别统计制度"⟩
theorem rule_7cb2c352e524_6 (e : Evidence) :
    review check_7cb2c352e524_6 e = .missing ↔ gap check_7cb2c352e524_6 e :=
  gap_iff check_7cb2c352e524_6 e
example : tests check_7cb2c352e524_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第十八条（节选）　市、区、县（市）人民政府应当完善流动妇女权益保障制度，
健全或完善事项
-/
def check_7cb2c352e524_18 : Rule := ⟨.improve, "市、区、县（市）人民政府", "流动妇女权益保障制度"⟩
theorem rule_7cb2c352e524_18 (e : Evidence) :
    review check_7cb2c352e524_18 e = .missing ↔ gap check_7cb2c352e524_18 e :=
  gap_iff check_7cb2c352e524_18 e
example : tests check_7cb2c352e524_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二十四条（节选）　市、区、县（市）人民政府、企业事业单位、社会团体、城乡基层群众性自治组织和其他组织应当将预防和制止家庭暴力工作纳入本地区、本单位社会管理综合治理工作范围，
纳入或列入事项
-/
def check_7cb2c352e524_24 : Rule := ⟨.includeIn "本地区、本单位社会管理综合治理工作范围", "市、区、县（市）人民政府、企业事业单位、社会团体、城乡基层群众性自治组织和其他组织", "预防和制止家庭暴力工作"⟩
theorem rule_7cb2c352e524_24 (e : Evidence) :
    review check_7cb2c352e524_24 e = .missing ↔ gap check_7cb2c352e524_24 e :=
  gap_iff check_7cb2c352e524_24 e
example : tests check_7cb2c352e524_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第四条（节选）　市、区、县(市)人民政府应当将公办学校食堂建设、改造资金纳入本级政府财政预算。
纳入或列入事项
-/
def check_1d5d10721ebf_4 : Rule := ⟨.includeIn "本级政府财政预算", "市、区、县(市)人民政府", "公办学校食堂建设、改造资金"⟩
theorem rule_1d5d10721ebf_4 (e : Evidence) :
    review check_1d5d10721ebf_4 e = .missing ↔ gap check_1d5d10721ebf_4 e :=
  gap_iff check_1d5d10721ebf_4 e
example : tests check_1d5d10721ebf_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第二十二条（节选）　食品安全监督管理部门应当建立学校食堂、配餐单位食品安全信用档案，
建立或设立事项
-/
def check_1d5d10721ebf_22 : Rule := ⟨.establish, "食品安全监督管理部门", "学校食堂、配餐单位食品安全信用档案"⟩
theorem rule_1d5d10721ebf_22 (e : Evidence) :
    review check_1d5d10721ebf_22 e = .missing ↔ gap check_1d5d10721ebf_22 e :=
  gap_iff check_1d5d10721ebf_22 e
example : tests check_1d5d10721ebf_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第六条（节选）　市、县（市）交通运输部门应当建立客运出租汽车运力规模动态监测和调整机制，
建立或设立事项
-/
def check_cde91cab2cd8_6 : Rule := ⟨.establish, "市、县（市）交通运输部门", "客运出租汽车运力规模动态监测和调整机制"⟩
theorem rule_cde91cab2cd8_6 (e : Evidence) :
    review check_cde91cab2cd8_6 e = .missing ↔ gap check_cde91cab2cd8_6 e :=
  gap_iff check_cde91cab2cd8_6 e
example : tests check_cde91cab2cd8_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第四十条（节选）　市、县（市）交通运输部门应当建立和完善客运出租汽车营运监测系统，
建立与健全事项
-/
def check_cde91cab2cd8_40 : Rule := ⟨.both, "市、县（市）交通运输部门", "客运出租汽车营运监测系统"⟩
theorem rule_cde91cab2cd8_40 (e : Evidence) :
    review check_cde91cab2cd8_40 e = .missing ↔ gap check_cde91cab2cd8_40 e :=
  gap_iff check_cde91cab2cd8_40 e
example : tests check_cde91cab2cd8_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9bb86af0bda
原文节选
第四条（节选）　市人民政府应当制定摩托车总量控制办法，
制定文件
-/
def check_f3464ab0702f_4 : Rule := ⟨.formulate, "市人民政府", "摩托车总量控制办法"⟩
theorem rule_f3464ab0702f_4 (e : Evidence) :
    review check_f3464ab0702f_4 e = .missing ↔ gap check_f3464ab0702f_4 e :=
  gap_iff check_f3464ab0702f_4 e
example : tests check_f3464ab0702f_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第二十三条（节选）　市、区县（市）人民政府应当建立健全文明促进工作目标责任制和考核制度，
建立与健全事项
-/
def check_0f638236db51_23 : Rule := ⟨.both, "市、区县（市）人民政府", "文明促进工作目标责任制和考核制度"⟩
theorem rule_0f638236db51_23 (e : Evidence) :
    review check_0f638236db51_23 e = .missing ↔ gap check_0f638236db51_23 e :=
  gap_iff check_0f638236db51_23 e
example : tests check_0f638236db51_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第三十六条（节选）　市人民政府和沿江区、县人民政府应当建立沿江旅游经营者及其从业人员信用评价制度，
建立或设立事项
-/
def check_f97717d27600_36 : Rule := ⟨.establish, "市人民政府和沿江区、县人民政府", "沿江旅游经营者及其从业人员信用评价制度"⟩
theorem rule_f97717d27600_36 (e : Evidence) :
    review check_f97717d27600_36 e = .missing ↔ gap check_f97717d27600_36 e :=
  gap_iff check_f97717d27600_36 e
example : tests check_f97717d27600_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
原文节选
第二十一条（节选）　综合档案馆、专业档案馆应当建立档案信息服务网络，
建立或设立事项
-/
def check_0dff670eab84_21 : Rule := ⟨.establish, "综合档案馆、专业档案馆", "档案信息服务网络"⟩
theorem rule_0dff670eab84_21 (e : Evidence) :
    review check_0dff670eab84_21 e = .missing ↔ gap check_0dff670eab84_21 e :=
  gap_iff check_0dff670eab84_21 e
example : tests check_0dff670eab84_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第六条（节选）　市和区、县（市）人民政府应当将水生态监测工作所需经费列入本级财政预算，
纳入或列入事项
-/
def check_06f057ae29d9_6 : Rule := ⟨.includeIn "本级财政预算", "市和区、县（市）人民政府", "水生态监测工作所需经费"⟩
theorem rule_06f057ae29d9_6 (e : Evidence) :
    review check_06f057ae29d9_6 e = .missing ↔ gap check_06f057ae29d9_6 e :=
  gap_iff check_06f057ae29d9_6 e
example : tests check_06f057ae29d9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十条（节选）　市、区县（市）爱卫会应当健全病媒生物监测网络，
健全或完善事项
-/
def check_1f3345a79058_20 : Rule := ⟨.improve, "市、区县（市）爱卫会", "病媒生物监测网络"⟩
theorem rule_1f3345a79058_20 (e : Evidence) :
    review check_1f3345a79058_20 e = .missing ↔ gap check_1f3345a79058_20 e :=
  gap_iff check_1f3345a79058_20 e
example : tests check_1f3345a79058_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第二十四条（节选）　市、区县（市）人民政府应当建立健康知识和技能的核心信息发布制度，
建立或设立事项
-/
def check_1f3345a79058_24 : Rule := ⟨.establish, "市、区县（市）人民政府", "健康知识和技能的核心信息发布制度"⟩
theorem rule_1f3345a79058_24 (e : Evidence) :
    review check_1f3345a79058_24 e = .missing ↔ gap check_1f3345a79058_24 e :=
  gap_iff check_1f3345a79058_24 e
example : tests check_1f3345a79058_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第六条（节选）　市教育行政部门应当将电梯安全常识列入中小学安全教育内容。
纳入或列入事项
-/
def check_7772e4cc1411_6 : Rule := ⟨.includeIn "中小学安全教育内容", "市教育行政部门", "电梯安全常识"⟩
theorem rule_7772e4cc1411_6 (e : Evidence) :
    review check_7772e4cc1411_6 e = .missing ↔ gap check_7772e4cc1411_6 e :=
  gap_iff check_7772e4cc1411_6 e
example : tests check_7772e4cc1411_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第四十三条（节选）　市、县（市）人民政府应当建立电梯安全管理联席会议制度，
建立或设立事项
-/
def check_7772e4cc1411_43 : Rule := ⟨.establish, "市、县（市）人民政府", "电梯安全管理联席会议制度"⟩
theorem rule_7772e4cc1411_43 (e : Evidence) :
    review check_7772e4cc1411_43 e = .missing ↔ gap check_7772e4cc1411_43 e :=
  gap_iff check_7772e4cc1411_43 e
example : tests check_7772e4cc1411_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第五条（节选）　市、区县（市）人民政府应当设立社会信用体系建设议事协调机构，
建立或设立事项
-/
def check_94544702489d_5 : Rule := ⟨.establish, "市、区县（市）人民政府", "社会信用体系建设议事协调机构"⟩
theorem rule_94544702489d_5 (e : Evidence) :
    review check_94544702489d_5 e = .missing ↔ gap check_94544702489d_5 e :=
  gap_iff check_94544702489d_5 e
example : tests check_94544702489d_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第四条（节选）　市和区、县（市）人民政府应当建立健全防控和查处违法建设工作责任制度和年度考核制度。
建立与健全事项
-/
def check_348b32b5451e_4 : Rule := ⟨.both, "市和区、县（市）人民政府", "防控和查处违法建设工作责任制度和年度考核制度"⟩
theorem rule_348b32b5451e_4 (e : Evidence) :
    review check_348b32b5451e_4 e = .missing ↔ gap check_348b32b5451e_4 e :=
  gap_iff check_348b32b5451e_4 e
example : tests check_348b32b5451e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第六条（节选）　市和区、县（市）人民政府应当将违法建设防控和查处工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_348b32b5451e_6 : Rule := ⟨.includeIn "本级财政预算", "市和区、县（市）人民政府", "违法建设防控和查处工作经费"⟩
theorem rule_348b32b5451e_6 (e : Evidence) :
    review check_348b32b5451e_6 e = .missing ↔ gap check_348b32b5451e_6 e :=
  gap_iff check_348b32b5451e_6 e
example : tests check_348b32b5451e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第二十三条（节选）　市、区文物行政部门应当建立健全遗址保护监督管理制度，
建立与健全事项
-/
def check_0413cc6581f6_23 : Rule := ⟨.both, "市、区文物行政部门", "遗址保护监督管理制度"⟩
theorem rule_0413cc6581f6_23 (e : Evidence) :
    review check_0413cc6581f6_23 e = .missing ↔ gap check_0413cc6581f6_23 e :=
  gap_iff check_0413cc6581f6_23 e
example : tests check_0413cc6581f6_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第六条（节选）　市、县级人民政府应当将院前医疗急救工作经费纳入年度财政预算，
纳入或列入事项
-/
def check_f83d7fcb1036_6 : Rule := ⟨.includeIn "年度财政预算", "市、县级人民政府", "院前医疗急救工作经费"⟩
theorem rule_f83d7fcb1036_6 (e : Evidence) :
    review check_f83d7fcb1036_6 e = .missing ↔ gap check_f83d7fcb1036_6 e :=
  gap_iff check_f83d7fcb1036_6 e
example : tests check_f83d7fcb1036_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《哈尔滨市高水平开放促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e6930f33e60
原文节选
第十三条（节选）　市、区县（市）人民政府应当建立引进项目落地跨部门协调机制，
建立或设立事项
-/
def check_d11c90ac11e8_13 : Rule := ⟨.establish, "市、区县（市）人民政府", "引进项目落地跨部门协调机制"⟩
theorem rule_d11c90ac11e8_13 (e : Evidence) :
    review check_d11c90ac11e8_13 e = .missing ↔ gap check_d11c90ac11e8_13 e :=
  gap_iff check_d11c90ac11e8_13 e
example : tests check_d11c90ac11e8_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
