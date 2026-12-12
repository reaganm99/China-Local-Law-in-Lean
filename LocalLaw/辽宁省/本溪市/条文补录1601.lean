import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十条（节选）　市、区人民政府应当建立山体保护工作责任制并建立评价考核体系，
建立或设立事项
-/
def check_3672ba66ac04_20 : Rule := ⟨.establish, "市、区人民政府", "山体保护工作责任制并建立评价考核体系"⟩
theorem rule_3672ba66ac04_20 (e : Evidence) :
    review check_3672ba66ac04_20 e = .missing ↔ gap check_3672ba66ac04_20 e :=
  gap_iff check_3672ba66ac04_20 e
example : tests check_3672ba66ac04_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第二十一条（节选）　市、区人民政府应当建立山体保护协调机制，
建立或设立事项
-/
def check_3672ba66ac04_21 : Rule := ⟨.establish, "市、区人民政府", "山体保护协调机制"⟩
theorem rule_3672ba66ac04_21 (e : Evidence) :
    review check_3672ba66ac04_21 e = .missing ↔ gap check_3672ba66ac04_21 e :=
  gap_iff check_3672ba66ac04_21 e
example : tests check_3672ba66ac04_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8e59b4f08db
原文节选
第九条（节选）　市人大常委会办事机构应当建立讨论、决定重大事项议题协调机制，
建立或设立事项
-/
def check_e38eebb4a9e8_9 : Rule := ⟨.establish, "市人大常委会办事机构", "讨论、决定重大事项议题协调机制"⟩
theorem rule_e38eebb4a9e8_9 (e : Evidence) :
    review check_e38eebb4a9e8_9 e = .missing ↔ gap check_e38eebb4a9e8_9 e :=
  gap_iff check_e38eebb4a9e8_9 e
example : tests check_e38eebb4a9e8_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十九条（节选）　市人民政府应当建立城市供热预警和救助机制，
建立或设立事项
-/
def check_d01c37a854c2_29 : Rule := ⟨.establish, "市人民政府", "城市供热预警和救助机制"⟩
theorem rule_d01c37a854c2_29 (e : Evidence) :
    review check_d01c37a854c2_29 e = .missing ↔ gap check_d01c37a854c2_29 e :=
  gap_iff check_d01c37a854c2_29 e
example : tests check_d01c37a854c2_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第六条（节选）　市、县（区）人民政府应当将房屋室内装饰装修监督管理所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_41179af19f2f_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "房屋室内装饰装修监督管理所需经费"⟩
theorem rule_41179af19f2f_6 (e : Evidence) :
    review check_41179af19f2f_6 e = .missing ↔ gap check_41179af19f2f_6 e :=
  gap_iff check_41179af19f2f_6 e
example : tests check_41179af19f2f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01933e1a0b8b2b69
原文节选
第二十三条（节选）　市、县（区）人民政府应当健全安全生产巡查制度，
健全或完善事项
-/
def check_65ffe5cd980a_23 : Rule := ⟨.improve, "市、县（区）人民政府", "安全生产巡查制度"⟩
theorem rule_65ffe5cd980a_23 (e : Evidence) :
    review check_65ffe5cd980a_23 e = .missing ↔ gap check_65ffe5cd980a_23 e :=
  gap_iff check_65ffe5cd980a_23 e
example : tests check_65ffe5cd980a_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第八条（节选）　市、自治县、区人民政府应当建立促进就业工作绩效考核制度，
建立或设立事项
-/
def check_95bc22e31300_8 : Rule := ⟨.establish, "市、自治县、区人民政府", "促进就业工作绩效考核制度"⟩
theorem rule_95bc22e31300_8 (e : Evidence) :
    review check_95bc22e31300_8 e = .missing ↔ gap check_95bc22e31300_8 e :=
  gap_iff check_95bc22e31300_8 e
example : tests check_95bc22e31300_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第十八条（节选）　市、自治县、区人民政府应当建立被征地农民的就业保障制度，
建立或设立事项
-/
def check_95bc22e31300_18 : Rule := ⟨.establish, "市、自治县、区人民政府", "被征地农民的就业保障制度"⟩
theorem rule_95bc22e31300_18 (e : Evidence) :
    review check_95bc22e31300_18 e = .missing ↔ gap check_95bc22e31300_18 e :=
  gap_iff check_95bc22e31300_18 e
example : tests check_95bc22e31300_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第三十九条（节选）　市、自治县、区人民政府应当建立零就业家庭即时岗位援助制度，
建立或设立事项
-/
def check_95bc22e31300_39 : Rule := ⟨.establish, "市、自治县、区人民政府", "零就业家庭即时岗位援助制度"⟩
theorem rule_95bc22e31300_39 (e : Evidence) :
    review check_95bc22e31300_39 e = .missing ↔ gap check_95bc22e31300_39 e :=
  gap_iff check_95bc22e31300_39 e
example : tests check_95bc22e31300_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f7a07e772240e
原文节选
第四十条（节选）　各级公共就业服务机构应当建立健全就业困难人员和零就业家庭信息数据库，
建立与健全事项
-/
def check_95bc22e31300_40 : Rule := ⟨.both, "各级公共就业服务机构", "就业困难人员和零就业家庭信息数据库"⟩
theorem rule_95bc22e31300_40 (e : Evidence) :
    review check_95bc22e31300_40 e = .missing ↔ gap check_95bc22e31300_40 e :=
  gap_iff check_95bc22e31300_40 e
example : tests check_95bc22e31300_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第十七条（节选）　承担市政设施养护、维修的责任人应当建立市政设施经常性巡查制度和养护制度，
建立或设立事项
-/
def check_e302e78354fc_17 : Rule := ⟨.establish, "承担市政设施养护、维修的责任人", "市政设施经常性巡查制度和养护制度"⟩
theorem rule_e302e78354fc_17 (e : Evidence) :
    review check_e302e78354fc_17 e = .missing ↔ gap check_e302e78354fc_17 e :=
  gap_iff check_e302e78354fc_17 e
example : tests check_e302e78354fc_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十三条（节选）　市、县（区）人民政府及精神文明建设指导委员会办事机构应当建立、健全文明行为促进目标责任制和考评制度，
建立与健全事项
-/
def check_757fea11c5aa_13 : Rule := ⟨.both, "市、县（区）人民政府及精神文明建设指导委员会办事机构", "文明行为促进目标责任制和考评制度"⟩
theorem rule_757fea11c5aa_13 (e : Evidence) :
    review check_757fea11c5aa_13 e = .missing ↔ gap check_757fea11c5aa_13 e :=
  gap_iff check_757fea11c5aa_13 e
example : tests check_757fea11c5aa_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第十八条（节选）　市、县（区）人民政府及有关部门、各类服务机构等，应当完善办事流程，
健全或完善事项
-/
def check_757fea11c5aa_18 : Rule := ⟨.improve, "市、县（区）人民政府及有关部门、各类服务机构等，", "办事流程"⟩
theorem rule_757fea11c5aa_18 (e : Evidence) :
    review check_757fea11c5aa_18 e = .missing ↔ gap check_757fea11c5aa_18 e :=
  gap_iff check_757fea11c5aa_18 e
example : tests check_757fea11c5aa_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《本溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d365151723ee1
原文节选
第二十四条（节选）　市、县（区）人民政府应当建立志愿服务激励和保障机制，
建立或设立事项
-/
def check_757fea11c5aa_24 : Rule := ⟨.establish, "市、县（区）人民政府", "志愿服务激励和保障机制"⟩
theorem rule_757fea11c5aa_24 (e : Evidence) :
    review check_757fea11c5aa_24 e = .missing ↔ gap check_757fea11c5aa_24 e :=
  gap_iff check_757fea11c5aa_24 e
example : tests check_757fea11c5aa_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十条（节选）　各级人民政府应当建立非营利性的残疾人供养、托养机构，
建立或设立事项
-/
def check_c08150552c65_10 : Rule := ⟨.establish, "各级人民政府", "非营利性的残疾人供养、托养机构"⟩
theorem rule_c08150552c65_10 (e : Evidence) :
    review check_c08150552c65_10 e = .missing ↔ gap check_c08150552c65_10 e :=
  gap_iff check_c08150552c65_10 e
example : tests check_c08150552c65_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十一条（节选）　公安、司法行政部门和残疾人联合会应当建立残疾人法律救助工作协调机制，
建立或设立事项
-/
def check_c08150552c65_11 : Rule := ⟨.establish, "公安、司法行政部门和残疾人联合会", "残疾人法律救助工作协调机制"⟩
theorem rule_c08150552c65_11 (e : Evidence) :
    review check_c08150552c65_11 e = .missing ↔ gap check_c08150552c65_11 e :=
  gap_iff check_c08150552c65_11 e
example : tests check_c08150552c65_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第六条（节选）　市、自治县人民政府应当将殡仪服务中心（站）、殡仪馆、骨灰堂建设项目纳入城乡建设规划、土地利用总体规划和基本建设计划。
纳入或列入事项
-/
def check_8e4aec44149c_6 : Rule := ⟨.includeIn "城乡建设规划、土地利用总体规划和基本建设计划", "市、自治县人民政府", "殡仪服务中心（站）、殡仪馆、骨灰堂建设项目"⟩
theorem rule_8e4aec44149c_6 (e : Evidence) :
    review check_8e4aec44149c_6 e = .missing ↔ gap check_8e4aec44149c_6 e :=
  gap_iff check_8e4aec44149c_6 e
example : tests check_8e4aec44149c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e4d7f1b7011cd
原文节选
第五条（节选）　市、县（区）人民政府应当将水利工程建设和管理纳入本行政区域国民经济和社会发展规划，
纳入或列入事项
-/
def check_7c9f19a6f197_5 : Rule := ⟨.includeIn "本行政区域国民经济和社会发展规划", "市、县（区）人民政府", "水利工程建设和管理"⟩
theorem rule_7c9f19a6f197_5 (e : Evidence) :
    review check_7c9f19a6f197_5 e = .missing ↔ gap check_7c9f19a6f197_5 e :=
  gap_iff check_7c9f19a6f197_5 e
example : tests check_7c9f19a6f197_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第五条（节选）　市、县（区）人民政府应当将水环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cc71a3922a2c_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "水环境保护工作"⟩
theorem rule_cc71a3922a2c_5 (e : Evidence) :
    review check_cc71a3922a2c_5 e = .missing ↔ gap check_cc71a3922a2c_5 e :=
  gap_iff check_cc71a3922a2c_5 e
example : tests check_cc71a3922a2c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第二十九条（节选）　市、县（区）环境保护行政主管部门应当建立辖区内饮用水水源环境基础档案，
建立或设立事项
-/
def check_cc71a3922a2c_29 : Rule := ⟨.establish, "市、县（区）环境保护行政主管部门", "辖区内饮用水水源环境基础档案"⟩
theorem rule_cc71a3922a2c_29 (e : Evidence) :
    review check_cc71a3922a2c_29 e = .missing ↔ gap check_cc71a3922a2c_29 e :=
  gap_iff check_cc71a3922a2c_29 e
example : tests check_cc71a3922a2c_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第八条（节选）　国家机关、人民团体、企事业单位和其他社会组织应当建立健全普法组织机构，
建立与健全事项
-/
def check_8e2d0f0f9375_8 : Rule := ⟨.both, "国家机关、人民团体、企事业单位和其他社会组织", "普法组织机构"⟩
theorem rule_8e2d0f0f9375_8 (e : Evidence) :
    review check_8e2d0f0f9375_8 e = .missing ↔ gap check_8e2d0f0f9375_8 e :=
  gap_iff check_8e2d0f0f9375_8 e
example : tests check_8e2d0f0f9375_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5a2111c6d80
原文节选
第十二条（节选）　市、县（区）人民政府应当将法治文化阵地建设纳入城乡规划，
纳入或列入事项
-/
def check_8e2d0f0f9375_12 : Rule := ⟨.includeIn "城乡规划", "市、县（区）人民政府", "法治文化阵地建设"⟩
theorem rule_8e2d0f0f9375_12 (e : Evidence) :
    review check_8e2d0f0f9375_12 e = .missing ↔ gap check_8e2d0f0f9375_12 e :=
  gap_iff check_8e2d0f0f9375_12 e
example : tests check_8e2d0f0f9375_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十九条（节选）　市、县（区）人民政府应当建立生态立市目标责任制和体现生态立市要求的评价考核体系。
建立或设立事项
-/
def check_bc8565d3c73d_49 : Rule := ⟨.establish, "市、县（区）人民政府", "生态立市目标责任制和体现生态立市要求的评价考核体系"⟩
theorem rule_bc8565d3c73d_49 (e : Evidence) :
    review check_bc8565d3c73d_49 e = .missing ↔ gap check_bc8565d3c73d_49 e :=
  gap_iff check_bc8565d3c73d_49 e
example : tests check_bc8565d3c73d_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十一条（节选）　教育部门应当将生活垃圾分类知识纳入本市幼儿园、中小学校、高等院校教育内容，
纳入或列入事项
-/
def check_b347e2929cd9_21 : Rule := ⟨.includeIn "本市幼儿园、中小学校、高等院校教育内容", "教育部门", "生活垃圾分类知识"⟩
theorem rule_b347e2929cd9_21 (e : Evidence) :
    review check_b347e2929cd9_21 e = .missing ↔ gap check_b347e2929cd9_21 e :=
  gap_iff check_b347e2929cd9_21 e
example : tests check_b347e2929cd9_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第三十条（节选）　市、县（区）人民政府应当建立生活垃圾分类管理考核制度，
建立或设立事项
-/
def check_b347e2929cd9_30 : Rule := ⟨.establish, "市、县（区）人民政府", "生活垃圾分类管理考核制度"⟩
theorem rule_b347e2929cd9_30 (e : Evidence) :
    review check_b347e2929cd9_30 e = .missing ↔ gap check_b347e2929cd9_30 e :=
  gap_iff check_b347e2929cd9_30 e
example : tests check_b347e2929cd9_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第三十二条（节选）　市、县（区）住房和城乡建设部门应当建立生活垃圾分类管理信息系统，
建立或设立事项
-/
def check_b347e2929cd9_32 : Rule := ⟨.establish, "市、县（区）住房和城乡建设部门", "生活垃圾分类管理信息系统"⟩
theorem rule_b347e2929cd9_32 (e : Evidence) :
    review check_b347e2929cd9_32 e = .missing ↔ gap check_b347e2929cd9_32 e :=
  gap_iff check_b347e2929cd9_32 e
example : tests check_b347e2929cd9_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第三十三条（节选）　市、县（区）住房和城乡建设部门应当建立生活垃圾（分类管理）收集、运输、处置突发事件应急机制，
建立或设立事项
-/
def check_b347e2929cd9_33 : Rule := ⟨.establish, "市、县（区）住房和城乡建设部门", "生活垃圾（分类管理）收集、运输、处置突发事件应急机制"⟩
theorem rule_b347e2929cd9_33 (e : Evidence) :
    review check_b347e2929cd9_33 e = .missing ↔ gap check_b347e2929cd9_33 e :=
  gap_iff check_b347e2929cd9_33 e
example : tests check_b347e2929cd9_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第六条（节选）　市、县（区）人民政府是本行政区域红色资源保护与传承工作的责任主体，应当将红色资源保护与传承纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1358dffe842e_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府是本行政区域红色资源保护与传承工作的责任主体，", "红色资源保护与传承"⟩
theorem rule_1358dffe842e_6 (e : Evidence) :
    review check_1358dffe842e_6 e = .missing ↔ gap check_1358dffe842e_6 e :=
  gap_iff check_1358dffe842e_6 e
example : tests check_1358dffe842e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第九条（节选）　市人民政府、本溪湖工业遗产群所在区人民政府应当将本溪湖工业遗产群的保护利用和日常管理经费分别列入同级财政预算；
纳入或列入事项
-/
def check_316188302870_9 : Rule := ⟨.includeIn "同级财政预算", "市人民政府、本溪湖工业遗产群所在区人民政府", "本溪湖工业遗产群的保护利用和日常管理经费分别"⟩
theorem rule_316188302870_9 (e : Evidence) :
    review check_316188302870_9 e = .missing ↔ gap check_316188302870_9 e :=
  gap_iff check_316188302870_9 e
example : tests check_316188302870_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《本溪环城国家森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fa19d1ecf
原文节选
第二十六条（节选）　环城森林公园应当建立健全各种管理制度，
建立与健全事项
-/
def check_98ce71ba8d75_26 : Rule := ⟨.both, "环城森林公园", "各种管理制度"⟩
theorem rule_98ce71ba8d75_26 (e : Evidence) :
    review check_98ce71ba8d75_26 e = .missing ↔ gap check_98ce71ba8d75_26 e :=
  gap_iff check_98ce71ba8d75_26 e
example : tests check_98ce71ba8d75_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
