import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四条（节选）　市、县（市、区）人民政府应当将全域治水工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7b43cc60864e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "全域治水工作"⟩
theorem rule_7b43cc60864e_4 (e : Evidence) :
    review check_7b43cc60864e_4 e = .missing ↔ gap check_7b43cc60864e_4 e :=
  gap_iff check_7b43cc60864e_4 e
example : tests check_7b43cc60864e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十八条（节选）　地铁、隧道、地下商场、地下停车场等地下公共空间的管理者应当建立供水、排水、电力、通讯等各类管道管线以及排涝设施巡查维护制度，
建立或设立事项
-/
def check_7b43cc60864e_18 : Rule := ⟨.establish, "地铁、隧道、地下商场、地下停车场等地下公共空间的管理者", "供水、排水、电力、通讯等各类管道管线以及排涝设施巡查维护制度"⟩
theorem rule_7b43cc60864e_18 (e : Evidence) :
    review check_7b43cc60864e_18 e = .missing ↔ gap check_7b43cc60864e_18 e :=
  gap_iff check_7b43cc60864e_18 e
example : tests check_7b43cc60864e_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十八条（节选）　市、沿海县（市、区）人民政府应当制定海岸带综合治理年度计划，
制定文件
-/
def check_7b43cc60864e_38 : Rule := ⟨.formulate, "市、沿海县（市、区）人民政府", "海岸带综合治理年度计划"⟩
theorem rule_7b43cc60864e_38 (e : Evidence) :
    review check_7b43cc60864e_38 e = .missing ↔ gap check_7b43cc60864e_38 e :=
  gap_iff check_7b43cc60864e_38 e
example : tests check_7b43cc60864e_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十三条（节选）　市人民政府应当完善生态保护补偿机制，
健全或完善事项
-/
def check_7b43cc60864e_43 : Rule := ⟨.improve, "市人民政府", "生态保护补偿机制"⟩
theorem rule_7b43cc60864e_43 (e : Evidence) :
    review check_7b43cc60864e_43 e = .missing ↔ gap check_7b43cc60864e_43 e :=
  gap_iff check_7b43cc60864e_43 e
example : tests check_7b43cc60864e_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十七条（节选）　市、县(市、区)人民政府应当设立民办教育发展专项资金，
建立或设立事项
-/
def check_03b79c1e8901_17 : Rule := ⟨.establish, "市、县(市、区)人民政府", "民办教育发展专项资金"⟩
theorem rule_03b79c1e8901_17 (e : Evidence) :
    review check_03b79c1e8901_17 e = .missing ↔ gap check_03b79c1e8901_17 e :=
  gap_iff check_03b79c1e8901_17 e
example : tests check_03b79c1e8901_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十八条（节选）　教育、人事等有关行政部门应当建立、完善保证教师在公办学校和民办学校之间合理流动的制度。
建立与健全事项
-/
def check_03b79c1e8901_18 : Rule := ⟨.both, "教育、人事等有关行政部门", "保证教师在公办学校和民办学校之间合理流动的制度"⟩
theorem rule_03b79c1e8901_18 (e : Evidence) :
    review check_03b79c1e8901_18 e = .missing ↔ gap check_03b79c1e8901_18 e :=
  gap_iff check_03b79c1e8901_18 e
example : tests check_03b79c1e8901_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立古树名木养护补助制度，
建立或设立事项
-/
def check_b3096f3b2d62_20 : Rule := ⟨.establish, "市、县（市、区）人民政府", "古树名木养护补助制度"⟩
theorem rule_b3096f3b2d62_20 (e : Evidence) :
    review check_b3096f3b2d62_20 e = .missing ↔ gap check_b3096f3b2d62_20 e :=
  gap_iff check_b3096f3b2d62_20 e
example : tests check_b3096f3b2d62_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第四条（节选）　市、县（市、区）人民政府应当把园林绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_29311054c9b5_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "园林绿化建设"⟩
theorem rule_29311054c9b5_4 (e : Evidence) :
    review check_29311054c9b5_4 e = .missing ↔ gap check_29311054c9b5_4 e :=
  gap_iff check_29311054c9b5_4 e
example : tests check_29311054c9b5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第三十三条（节选）　园林绿化主管部门应当建立健全管理制度，
建立与健全事项
-/
def check_29311054c9b5_33 : Rule := ⟨.both, "园林绿化主管部门", "管理制度"⟩
theorem rule_29311054c9b5_33 (e : Evidence) :
    review check_29311054c9b5_33 e = .missing ↔ gap check_29311054c9b5_33 e :=
  gap_iff check_29311054c9b5_33 e
example : tests check_29311054c9b5_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第四条（节选）　市、区人民政府应当建立养犬管理工作协调机制和执法联动机制，
建立或设立事项
-/
def check_a9d12d9a9870_4 : Rule := ⟨.establish, "市、区人民政府", "养犬管理工作协调机制和执法联动机制"⟩
theorem rule_a9d12d9a9870_4 (e : Evidence) :
    review check_a9d12d9a9870_4 e = .missing ↔ gap check_a9d12d9a9870_4 e :=
  gap_iff check_a9d12d9a9870_4 e
example : tests check_a9d12d9a9870_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第三条（节选）　新区开发和旧区改建，必须将社会事业设施建设列入规划。
纳入或列入事项
-/
def check_e974e3eb899a_3 : Rule := ⟨.includeIn "规划", "新区开发和旧区改建，", "社会事业设施建设"⟩
theorem rule_e974e3eb899a_3 (e : Evidence) :
    review check_e974e3eb899a_3 e = .missing ↔ gap check_e974e3eb899a_3 e :=
  gap_iff check_e974e3eb899a_3 e
example : tests check_e974e3eb899a_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d6b2df6b6a33_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_d6b2df6b6a33_4 (e : Evidence) :
    review check_d6b2df6b6a33_4 e = .missing ↔ gap check_d6b2df6b6a33_4 e :=
  gap_iff check_d6b2df6b6a33_4 e
example : tests check_d6b2df6b6a33_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第四条（节选）　市、县（市、区）人民政府应当把广播电视设施建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_30e244866e2f_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "广播电视设施建设"⟩
theorem rule_30e244866e2f_4 (e : Evidence) :
    review check_30e244866e2f_4 e = .missing ↔ gap check_30e244866e2f_4 e :=
  gap_iff check_30e244866e2f_4 e
example : tests check_30e244866e2f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第十二条（节选）　市、县（市、区）市容环境卫生行政主管部门应当建立健全建筑垃圾运输企业综合考核评价体系，
建立与健全事项
-/
def check_f4ed72f05a64_12 : Rule := ⟨.both, "市、县（市、区）市容环境卫生行政主管部门", "建筑垃圾运输企业综合考核评价体系"⟩
theorem rule_f4ed72f05a64_12 (e : Evidence) :
    review check_f4ed72f05a64_12 e = .missing ↔ gap check_f4ed72f05a64_12 e :=
  gap_iff check_f4ed72f05a64_12 e
example : tests check_f4ed72f05a64_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第五条（节选）　市、县（市、区）人民政府应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7493a0f21be0_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "志愿服务事业"⟩
theorem rule_7493a0f21be0_5 (e : Evidence) :
    review check_7493a0f21be0_5 e = .missing ↔ gap check_7493a0f21be0_5 e :=
  gap_iff check_7493a0f21be0_5 e
example : tests check_7493a0f21be0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第五条（节选）　市、县（市、区）人民政府应当制定摩崖石刻保护专项规划，
制定文件
-/
def check_f727615c6232_5 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "摩崖石刻保护专项规划"⟩
theorem rule_f727615c6232_5 (e : Evidence) :
    review check_f727615c6232_5 e = .missing ↔ gap check_f727615c6232_5 e :=
  gap_iff check_f727615c6232_5 e
example : tests check_f727615c6232_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全道德先进人物的礼遇、困难帮扶制度。
建立与健全事项
-/
def check_f90cb62a7e56_16 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "道德先进人物的礼遇、困难帮扶制度"⟩
theorem rule_f90cb62a7e56_16 (e : Evidence) :
    review check_f90cb62a7e56_16 e = .missing ↔ gap check_f90cb62a7e56_16 e :=
  gap_iff check_f90cb62a7e56_16 e
example : tests check_f90cb62a7e56_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第三十条（节选）　市、县（市、区）人民政府应当完善现代公共文化服务体系，
健全或完善事项
-/
def check_f90cb62a7e56_30 : Rule := ⟨.improve, "市、县（市、区）人民政府", "现代公共文化服务体系"⟩
theorem rule_f90cb62a7e56_30 (e : Evidence) :
    review check_f90cb62a7e56_30 e = .missing ↔ gap check_f90cb62a7e56_30 e :=
  gap_iff check_f90cb62a7e56_30 e
example : tests check_f90cb62a7e56_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第四十条（节选）　市容环境卫生、公安、住房保障和房产管理等行政主管部门和消防救援机构应当健全联合执法机制，
健全或完善事项
-/
def check_f90cb62a7e56_40 : Rule := ⟨.improve, "市容环境卫生、公安、住房保障和房产管理等行政主管部门和消防救援机构", "联合执法机制"⟩
theorem rule_f90cb62a7e56_40 (e : Evidence) :
    review check_f90cb62a7e56_40 e = .missing ↔ gap check_f90cb62a7e56_40 e :=
  gap_iff check_f90cb62a7e56_40 e
example : tests check_f90cb62a7e56_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十四条（节选）　水工程管理单位和个人，应当建立健全管理制度，
建立与健全事项
-/
def check_2a1923a44b40_14 : Rule := ⟨.both, "水工程管理单位和个人，", "管理制度"⟩
theorem rule_2a1923a44b40_14 (e : Evidence) :
    review check_2a1923a44b40_14 e = .missing ↔ gap check_2a1923a44b40_14 e :=
  gap_iff check_2a1923a44b40_14 e
example : tests check_2a1923a44b40_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第七条（节选）　海事管理机构应当建立海上交通安全信息共享平台，
建立或设立事项
-/
def check_229fb5a4feb6_7 : Rule := ⟨.establish, "海事管理机构", "海上交通安全信息共享平台"⟩
theorem rule_229fb5a4feb6_7 (e : Evidence) :
    review check_229fb5a4feb6_7 e = .missing ↔ gap check_229fb5a4feb6_7 e :=
  gap_iff check_229fb5a4feb6_7 e
example : tests check_229fb5a4feb6_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十一条（节选）　海上搜救中心应当编制海上搜寻救助应急预案，
编制文件
-/
def check_229fb5a4feb6_31 : Rule := ⟨.compile, "海上搜救中心", "海上搜寻救助应急预案"⟩
theorem rule_229fb5a4feb6_31 (e : Evidence) :
    review check_229fb5a4feb6_31 e = .missing ↔ gap check_229fb5a4feb6_31 e :=
  gap_iff check_229fb5a4feb6_31 e
example : tests check_229fb5a4feb6_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第四条（节选）　市、县（市、区）人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_31bbeea1599a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府负责本行政区域内的消防工作，", "消防工作"⟩
theorem rule_31bbeea1599a_4 (e : Evidence) :
    review check_31bbeea1599a_4 e = .missing ↔ gap check_31bbeea1599a_4 e :=
  gap_iff check_31bbeea1599a_4 e
example : tests check_31bbeea1599a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第六条（节选）　市、县（市、区）人民政府应当将湿地保护纳入综合绩效评价体系和林长、河（湖）长的履职范围，
纳入或列入事项
-/
def check_39f63e2f1184_6 : Rule := ⟨.includeIn "综合绩效评价体系和林长、河（湖）长的履职范围", "市、县（市、区）人民政府", "湿地保护"⟩
theorem rule_39f63e2f1184_6 (e : Evidence) :
    review check_39f63e2f1184_6 e = .missing ↔ gap check_39f63e2f1184_6 e :=
  gap_iff check_39f63e2f1184_6 e
example : tests check_39f63e2f1184_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第二十一条（节选）　市、县（市、区）林业主管部门应当建立湿地异常情况应急响应机制，
建立或设立事项
-/
def check_39f63e2f1184_21 : Rule := ⟨.establish, "市、县（市、区）林业主管部门", "湿地异常情况应急响应机制"⟩
theorem rule_39f63e2f1184_21 (e : Evidence) :
    review check_39f63e2f1184_21 e = .missing ↔ gap check_39f63e2f1184_21 e :=
  gap_iff check_39f63e2f1184_21 e
example : tests check_39f63e2f1184_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第四十四条（节选）　市容环境卫生行政主管部门、乡（镇）人民政府和街道办事处应当建立生活垃圾分类监督检查制度，
建立或设立事项
-/
def check_f7489d76a3d3_44 : Rule := ⟨.establish, "市容环境卫生行政主管部门、乡（镇）人民政府和街道办事处", "生活垃圾分类监督检查制度"⟩
theorem rule_f7489d76a3d3_44 (e : Evidence) :
    review check_f7489d76a3d3_44 e = .missing ↔ gap check_f7489d76a3d3_44 e :=
  gap_iff check_f7489d76a3d3_44 e
example : tests check_f7489d76a3d3_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第十五条（节选）　各级人民政府应当完善科学技术经费使用和管理制度，
健全或完善事项
-/
def check_22c06a0b0122_15 : Rule := ⟨.improve, "各级人民政府", "科学技术经费使用和管理制度"⟩
theorem rule_22c06a0b0122_15 (e : Evidence) :
    review check_22c06a0b0122_15 e = .missing ↔ gap check_22c06a0b0122_15 e :=
  gap_iff check_22c06a0b0122_15 e
example : tests check_22c06a0b0122_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十二条（节选）　市、县（市、区）人民政府应当将闽剧演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_1087593c9d7e_12 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县（市、区）人民政府", "闽剧演出"⟩
theorem rule_1087593c9d7e_12 (e : Evidence) :
    review check_1087593c9d7e_12 e = .missing ↔ gap check_1087593c9d7e_12 e :=
  gap_iff check_1087593c9d7e_12 e
example : tests check_1087593c9d7e_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十三条（节选）　市、县（市、区）人民政府应当将民营闽剧演出团体从业人员纳入专业技术职称评审范围，
纳入或列入事项
-/
def check_1087593c9d7e_13 : Rule := ⟨.includeIn "专业技术职称评审范围", "市、县（市、区）人民政府", "民营闽剧演出团体从业人员"⟩
theorem rule_1087593c9d7e_13 (e : Evidence) :
    review check_1087593c9d7e_13 e = .missing ↔ gap check_1087593c9d7e_13 e :=
  gap_iff check_1087593c9d7e_13 e
example : tests check_1087593c9d7e_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第十七条（节选）　市、县（市、区）文化主管部门应当建立规范化的非物质文化遗产档案以及相关资源数据库，
建立或设立事项
-/
def check_f3a21e21da68_17 : Rule := ⟨.establish, "市、县（市、区）文化主管部门", "规范化的非物质文化遗产档案以及相关资源数据库"⟩
theorem rule_f3a21e21da68_17 (e : Evidence) :
    review check_f3a21e21da68_17 e = .missing ↔ gap check_f3a21e21da68_17 e :=
  gap_iff check_f3a21e21da68_17 e
example : tests check_f3a21e21da68_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
