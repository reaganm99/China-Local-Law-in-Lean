import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
原文节选
第十六条（节选）　风景名胜区内，应当建立健全安全保障制度，
建立与健全事项
-/
def check_b07c18552faf_16 : Rule := ⟨.both, "风景名胜区内，", "安全保障制度"⟩
theorem rule_b07c18552faf_16 (e : Evidence) :
    review check_b07c18552faf_16 e = .missing ↔ gap check_b07c18552faf_16 e :=
  gap_iff check_b07c18552faf_16 e
example : tests check_b07c18552faf_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十条（节选）　市、县（市、区）人民政府以及有关部门应当建立会展业人才培养、引进与激励机制。
建立或设立事项
-/
def check_3f2aa6336533_10 : Rule := ⟨.establish, "市、县（市、区）人民政府以及有关部门", "会展业人才培养、引进与激励机制"⟩
theorem rule_3f2aa6336533_10 (e : Evidence) :
    review check_3f2aa6336533_10 e = .missing ↔ gap check_3f2aa6336533_10 e :=
  gap_iff check_3f2aa6336533_10 e
example : tests check_3f2aa6336533_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十一条（节选）　市、县（市、区）人民政府以及有关部门应当建立政府办展退出机制。
建立或设立事项
-/
def check_3f2aa6336533_11 : Rule := ⟨.establish, "市、县（市、区）人民政府以及有关部门", "政府办展退出机制"⟩
theorem rule_3f2aa6336533_11 (e : Evidence) :
    review check_3f2aa6336533_11 e = .missing ↔ gap check_3f2aa6336533_11 e :=
  gap_iff check_3f2aa6336533_11 e
example : tests check_3f2aa6336533_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立多部门协同办理工作机制，
建立或设立事项
-/
def check_3f2aa6336533_18 : Rule := ⟨.establish, "市、县（市、区）人民政府", "多部门协同办理工作机制"⟩
theorem rule_3f2aa6336533_18 (e : Evidence) :
    review check_3f2aa6336533_18 e = .missing ↔ gap check_3f2aa6336533_18 e :=
  gap_iff check_3f2aa6336533_18 e
example : tests check_3f2aa6336533_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十七条（节选）　管理中心应当建立健全住房公积金风险防范机制，
建立与健全事项
-/
def check_1d3b17c1168b_37 : Rule := ⟨.both, "管理中心", "住房公积金风险防范机制"⟩
theorem rule_1d3b17c1168b_37 (e : Evidence) :
    review check_1d3b17c1168b_37 e = .missing ↔ gap check_1d3b17c1168b_37 e :=
  gap_iff check_1d3b17c1168b_37 e
example : tests check_1d3b17c1168b_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十八条（节选）　管理中心应当建立健全贷款申请人信用审查制度。
建立与健全事项
-/
def check_1d3b17c1168b_38 : Rule := ⟨.both, "管理中心", "贷款申请人信用审查制度"⟩
theorem rule_1d3b17c1168b_38 (e : Evidence) :
    review check_1d3b17c1168b_38 e = .missing ↔ gap check_1d3b17c1168b_38 e :=
  gap_iff check_1d3b17c1168b_38 e
example : tests check_1d3b17c1168b_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第四十四条（节选）　管理中心应当建立健全内部监督机制，
建立与健全事项
-/
def check_1d3b17c1168b_44 : Rule := ⟨.both, "管理中心", "内部监督机制"⟩
theorem rule_1d3b17c1168b_44 (e : Evidence) :
    review check_1d3b17c1168b_44 e = .missing ↔ gap check_1d3b17c1168b_44 e :=
  gap_iff check_1d3b17c1168b_44 e
example : tests check_1d3b17c1168b_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第五条（节选）　市人民政府应当设立养犬管理服务信息系统，
建立或设立事项
-/
def check_ec363f4c69fb_5 : Rule := ⟨.establish, "市人民政府", "养犬管理服务信息系统"⟩
theorem rule_ec363f4c69fb_5 (e : Evidence) :
    review check_ec363f4c69fb_5 e = .missing ↔ gap check_ec363f4c69fb_5 e :=
  gap_iff check_ec363f4c69fb_5 e
example : tests check_ec363f4c69fb_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
原文节选
第三十四条（节选）　犬只留检场所应当建立犬只领养制度，
建立或设立事项
-/
def check_ec363f4c69fb_34 : Rule := ⟨.establish, "犬只留检场所", "犬只领养制度"⟩
theorem rule_ec363f4c69fb_34 (e : Evidence) :
    review check_ec363f4c69fb_34 e = .missing ↔ gap check_ec363f4c69fb_34 e :=
  gap_iff check_ec363f4c69fb_34 e
example : tests check_ec363f4c69fb_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第三条（节选）　市、县（市）人民政府必须把城市中小学校、幼儿园的规划建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d68ae3c5c176_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "城市中小学校、幼儿园的规划建设"⟩
theorem rule_d68ae3c5c176_3 (e : Evidence) :
    review check_d68ae3c5c176_3 e = .missing ↔ gap check_d68ae3c5c176_3 e :=
  gap_iff check_d68ae3c5c176_3 e
example : tests check_d68ae3c5c176_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第六条（节选）　市、县（市）人民政府应当将城市供水、节约用水事业纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_d905177eea96_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市）人民政府", "城市供水、节约用水事业"⟩
theorem rule_d905177eea96_6 (e : Evidence) :
    review check_d905177eea96_6 e = .missing ↔ gap check_d905177eea96_6 e :=
  gap_iff check_d905177eea96_6 e
example : tests check_d905177eea96_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第五十条（节选）　公共客运管理机构应当建立服务质量监督管理制度，
建立或设立事项
-/
def check_186f49e2f736_50 : Rule := ⟨.establish, "公共客运管理机构", "服务质量监督管理制度"⟩
theorem rule_186f49e2f736_50 (e : Evidence) :
    review check_186f49e2f736_50 e = .missing ↔ gap check_186f49e2f736_50 e :=
  gap_iff check_186f49e2f736_50 e
example : tests check_186f49e2f736_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第十四条（节选）　新建、改建、扩建的地下管线工程，建设单位应当编制地下管线工程设计方案，
编制文件
-/
def check_526bc4b7236d_14 : Rule := ⟨.compile, "新建、改建、扩建的地下管线工程，建设单位", "地下管线工程设计方案"⟩
theorem rule_526bc4b7236d_14 (e : Evidence) :
    review check_526bc4b7236d_14 e = .missing ↔ gap check_526bc4b7236d_14 e :=
  gap_iff check_526bc4b7236d_14 e
example : tests check_526bc4b7236d_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第十五条（节选）　政府、社会力量投资建设的公益性城市桥梁、隧道，市建设、财政行政主管部门应当制定养护费用标准，
制定文件
-/
def check_96d06283357f_15 : Rule := ⟨.formulate, "政府、社会力量投资建设的公益性城市桥梁、隧道，市建设、财政行政主管部门", "养护费用标准"⟩
theorem rule_96d06283357f_15 (e : Evidence) :
    review check_96d06283357f_15 e = .missing ↔ gap check_96d06283357f_15 e :=
  gap_iff check_96d06283357f_15 e
example : tests check_96d06283357f_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第十四条（节选）　工程项目开工前，施工单位应当编制建筑垃圾处理方案，
编制文件
-/
def check_936d43f730bf_14 : Rule := ⟨.compile, "工程项目开工前，施工单位", "建筑垃圾处理方案"⟩
theorem rule_936d43f730bf_14 (e : Evidence) :
    review check_936d43f730bf_14 e = .missing ↔ gap check_936d43f730bf_14 e :=
  gap_iff check_936d43f730bf_14 e
example : tests check_936d43f730bf_14 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第四条（节选）　市、区县（市）人民政府应当完善城市绿化多元化投融资机制，
健全或完善事项
-/
def check_d1bb891ad64f_4 : Rule := ⟨.improve, "市、区县（市）人民政府", "城市绿化多元化投融资机制"⟩
theorem rule_d1bb891ad64f_4 (e : Evidence) :
    review check_d1bb891ad64f_4 e = .missing ↔ gap check_d1bb891ad64f_4 e :=
  gap_iff check_d1bb891ad64f_4 e
example : tests check_d1bb891ad64f_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第十八条（节选）　市、区县（市）人民政府及乡镇人民政府应当健全农村留守老年人关爱服务体系，
健全或完善事项
-/
def check_74641ee329ee_18 : Rule := ⟨.improve, "市、区县（市）人民政府及乡镇人民政府", "农村留守老年人关爱服务体系"⟩
theorem rule_74641ee329ee_18 (e : Evidence) :
    review check_74641ee329ee_18 e = .missing ↔ gap check_74641ee329ee_18 e :=
  gap_iff check_74641ee329ee_18 e
example : tests check_74641ee329ee_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
原文节选
第三十一条（节选）　市、区县（市）人民政府应当建立健全政府购买养老服务制度，
建立与健全事项
-/
def check_74641ee329ee_31 : Rule := ⟨.both, "市、区县（市）人民政府", "政府购买养老服务制度"⟩
theorem rule_74641ee329ee_31 (e : Evidence) :
    review check_74641ee329ee_31 e = .missing ↔ gap check_74641ee329ee_31 e :=
  gap_iff check_74641ee329ee_31 e
example : tests check_74641ee329ee_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十五条（节选）　市、区县（市）人民政府及其部门、乡（镇）人民政府、街道办事处应当建立健全社会风险研判制度，
建立与健全事项
-/
def check_0031ec4127a1_15 : Rule := ⟨.both, "市、区县（市）人民政府及其部门、乡（镇）人民政府、街道办事处", "社会风险研判制度"⟩
theorem rule_0031ec4127a1_15 (e : Evidence) :
    review check_0031ec4127a1_15 e = .missing ↔ gap check_0031ec4127a1_15 e :=
  gap_iff check_0031ec4127a1_15 e
example : tests check_0031ec4127a1_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十六条（节选）　市、区县（市）人民政府及其部门、乡（镇）人民政府、街道办事处应当建立健全重大决策社会风险评估机制，
建立与健全事项
-/
def check_0031ec4127a1_16 : Rule := ⟨.both, "市、区县（市）人民政府及其部门、乡（镇）人民政府、街道办事处", "重大决策社会风险评估机制"⟩
theorem rule_0031ec4127a1_16 (e : Evidence) :
    review check_0031ec4127a1_16 e = .missing ↔ gap check_0031ec4127a1_16 e :=
  gap_iff check_0031ec4127a1_16 e
example : tests check_0031ec4127a1_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十七条（节选）　市、区县（市）人民政府应当建立健全社会风险预测预警制度，
建立与健全事项
-/
def check_0031ec4127a1_17 : Rule := ⟨.both, "市、区县（市）人民政府", "社会风险预测预警制度"⟩
theorem rule_0031ec4127a1_17 (e : Evidence) :
    review check_0031ec4127a1_17 e = .missing ↔ gap check_0031ec4127a1_17 e :=
  gap_iff check_0031ec4127a1_17 e
example : tests check_0031ec4127a1_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第四十条（节选）　市、区县（市）人民政府应当建立健全行政复议配套制度，
建立与健全事项
-/
def check_0031ec4127a1_40 : Rule := ⟨.both, "市、区县（市）人民政府", "行政复议配套制度"⟩
theorem rule_0031ec4127a1_40 (e : Evidence) :
    review check_0031ec4127a1_40 e = .missing ↔ gap check_0031ec4127a1_40 e :=
  gap_iff check_0031ec4127a1_40 e
example : tests check_0031ec4127a1_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第四十二条（节选）　市、区县（市）人民政府应当建立健全乡镇（街道）购买社会工作服务和支持社区社会组织发展机制，
建立与健全事项
-/
def check_0031ec4127a1_42 : Rule := ⟨.both, "市、区县（市）人民政府", "乡镇（街道）购买社会工作服务和支持社区社会组织发展机制"⟩
theorem rule_0031ec4127a1_42 (e : Evidence) :
    review check_0031ec4127a1_42 e = .missing ↔ gap check_0031ec4127a1_42 e :=
  gap_iff check_0031ec4127a1_42 e
example : tests check_0031ec4127a1_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十一条（节选）　慈善公募募捐人应当建立救助项目管理制度，
建立或设立事项
-/
def check_34afc8529bbb_11 : Rule := ⟨.establish, "慈善公募募捐人", "救助项目管理制度"⟩
theorem rule_34afc8529bbb_11 (e : Evidence) :
    review check_34afc8529bbb_11 e = .missing ↔ gap check_34afc8529bbb_11 e :=
  gap_iff check_34afc8529bbb_11 e
example : tests check_34afc8529bbb_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第十三条（节选）　单位食堂应当建立节俭用餐制度，
建立或设立事项
-/
def check_e183ce488332_13 : Rule := ⟨.establish, "单位食堂", "节俭用餐制度"⟩
theorem rule_e183ce488332_13 (e : Evidence) :
    review check_e183ce488332_13 e = .missing ↔ gap check_e183ce488332_13 e :=
  gap_iff check_e183ce488332_13 e
example : tests check_e183ce488332_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十六条（节选）　教育行政管理部门、各级各类学校和其他教育机构应当将文明行为纳入教育、教学内容，
纳入或列入事项
-/
def check_e183ce488332_26 : Rule := ⟨.includeIn "教育、教学内容", "教育行政管理部门、各级各类学校和其他教育机构", "文明行为"⟩
theorem rule_e183ce488332_26 (e : Evidence) :
    review check_e183ce488332_26 e = .missing ↔ gap check_e183ce488332_26 e :=
  gap_iff check_e183ce488332_26 e
example : tests check_e183ce488332_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十九条（节选）　文化、旅游、银行、邮政、通信、医疗卫生、公共交通等窗口服务行业应当制定职业道德规范和优质服务标准，
制定文件
-/
def check_e183ce488332_29 : Rule := ⟨.formulate, "文化、旅游、银行、邮政、通信、医疗卫生、公共交通等窗口服务行业", "职业道德规范和优质服务标准"⟩
theorem rule_e183ce488332_29 (e : Evidence) :
    review check_e183ce488332_29 e = .missing ↔ gap check_e183ce488332_29 e :=
  gap_iff check_e183ce488332_29 e
example : tests check_e183ce488332_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
原文节选
第十七条（节选）　客运、货运、环卫、快递等企业事业单位和其他生产经营者，应当建立机动车排放污染防治责任制度，
建立或设立事项
-/
def check_007f4facfc71_17 : Rule := ⟨.establish, "客运、货运、环卫、快递等企业事业单位和其他生产经营者，", "机动车排放污染防治责任制度"⟩
theorem rule_007f4facfc71_17 (e : Evidence) :
    review check_007f4facfc71_17 e = .missing ↔ gap check_007f4facfc71_17 e :=
  gap_iff check_007f4facfc71_17 e
example : tests check_007f4facfc71_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第八条（节选）　档案馆以及机关、团体、企业事业单位和其他组织的档案机构应当建立健全档案接收、归档、整理、保密、保护、鉴定、销毁、统计、查（借）阅、库房管理、设备管理等制度，
建立与健全事项
-/
def check_d59dc1d78fec_8 : Rule := ⟨.both, "档案馆以及机关、团体、企业事业单位和其他组织的档案机构", "档案接收、归档、整理、保密、保护、鉴定、销毁、统计、查（借）阅、库房管理、设备管理等制度"⟩
theorem rule_d59dc1d78fec_8 (e : Evidence) :
    review check_d59dc1d78fec_8 e = .missing ↔ gap check_d59dc1d78fec_8 e :=
  gap_iff check_d59dc1d78fec_8 e
example : tests check_d59dc1d78fec_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三条（节选）　市、区、县（市）人民政府应当将水资源开发、利用、节约和保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_93c037c72ffe_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区、县（市）人民政府", "水资源开发、利用、节约和保护工作"⟩
theorem rule_93c037c72ffe_3 (e : Evidence) :
    review check_93c037c72ffe_3 e = .missing ↔ gap check_93c037c72ffe_3 e :=
  gap_iff check_93c037c72ffe_3 e
example : tests check_93c037c72ffe_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第六条（节选）　市、区、县（市）人民政府应当将水情教育纳入公益性宣传范围，
纳入或列入事项
-/
def check_93c037c72ffe_6 : Rule := ⟨.includeIn "公益性宣传范围", "市、区、县（市）人民政府", "水情教育"⟩
theorem rule_93c037c72ffe_6 (e : Evidence) :
    review check_93c037c72ffe_6 e = .missing ↔ gap check_93c037c72ffe_6 e :=
  gap_iff check_93c037c72ffe_6 e
example : tests check_93c037c72ffe_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三十六条（节选）　市、区、县（市）人民政府应当建立水库、湖泊的生态补偿机制。
建立或设立事项
-/
def check_93c037c72ffe_36 : Rule := ⟨.establish, "市、区、县（市）人民政府", "水库、湖泊的生态补偿机制"⟩
theorem rule_93c037c72ffe_36 (e : Evidence) :
    review check_93c037c72ffe_36 e = .missing ↔ gap check_93c037c72ffe_36 e :=
  gap_iff check_93c037c72ffe_36 e
example : tests check_93c037c72ffe_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第七条（节选）　市、区县（市）人民政府应当完善多元化投融资机制，
健全或完善事项
-/
def check_4f541893adba_7 : Rule := ⟨.improve, "市、区县（市）人民政府", "多元化投融资机制"⟩
theorem rule_4f541893adba_7 (e : Evidence) :
    review check_4f541893adba_7 e = .missing ↔ gap check_4f541893adba_7 e :=
  gap_iff check_4f541893adba_7 e
example : tests check_4f541893adba_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第九条（节选）　市、区县（市）人民政府应当将水污染防治纳入国民经济和社会发展规划；
纳入或列入事项
-/
def check_4f541893adba_9 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县（市）人民政府", "水污染防治"⟩
theorem rule_4f541893adba_9 (e : Evidence) :
    review check_4f541893adba_9 e = .missing ↔ gap check_4f541893adba_9 e :=
  gap_iff check_4f541893adba_9 e
example : tests check_4f541893adba_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十九条（节选）　采矿权人应当制定回灌方案，
制定文件
-/
def check_6e79316bbad8_19 : Rule := ⟨.formulate, "采矿权人", "回灌方案"⟩
theorem rule_6e79316bbad8_19 (e : Evidence) :
    review check_6e79316bbad8_19 e = .missing ↔ gap check_6e79316bbad8_19 e :=
  gap_iff check_6e79316bbad8_19 e
example : tests check_6e79316bbad8_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第四条（节选）　长沙市人民政府、宁乡市人民政府应当将炭河里遗址的保护列入本级国民经济和社会发展规划。
纳入或列入事项
-/
def check_fe561022b93d_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "长沙市人民政府、宁乡市人民政府", "炭河里遗址的保护"⟩
theorem rule_fe561022b93d_4 (e : Evidence) :
    review check_fe561022b93d_4 e = .missing ↔ gap check_fe561022b93d_4 e :=
  gap_iff check_fe561022b93d_4 e
example : tests check_fe561022b93d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
原文节选
第十一条（节选）　生产企业应当建立完善企业负责人带班和安全生产管理人员值班制度，
建立与健全事项
-/
def check_414fb8b19e32_11 : Rule := ⟨.both, "生产企业", "企业负责人带班和安全生产管理人员值班制度"⟩
theorem rule_414fb8b19e32_11 (e : Evidence) :
    review check_414fb8b19e32_11 e = .missing ↔ gap check_414fb8b19e32_11 e :=
  gap_iff check_414fb8b19e32_11 e
example : tests check_414fb8b19e32_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第五条（节选）　燃气经营企业和非居民用户应当将燃气安全纳入本企业、本单位的安全生产管理工作。
纳入或列入事项
-/
def check_a17f0c8551a5_5 : Rule := ⟨.includeIn "本企业、本单位的安全生产管理工作", "燃气经营企业和非居民用户", "燃气安全"⟩
theorem rule_a17f0c8551a5_5 (e : Evidence) :
    review check_a17f0c8551a5_5 e = .missing ↔ gap check_a17f0c8551a5_5 e :=
  gap_iff check_a17f0c8551a5_5 e
example : tests check_a17f0c8551a5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当将燃气安全知识纳入中小学安全教育内容，
纳入或列入事项
-/
def check_a17f0c8551a5_6 : Rule := ⟨.includeIn "中小学安全教育内容", "市、县（市、区）人民政府及其有关部门", "燃气安全知识"⟩
theorem rule_a17f0c8551a5_6 (e : Evidence) :
    review check_a17f0c8551a5_6 e = .missing ↔ gap check_a17f0c8551a5_6 e :=
  gap_iff check_a17f0c8551a5_6 e
example : tests check_a17f0c8551a5_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三十九条（节选）　环境卫生、物业管理、旅游旅馆、餐饮烹饪、家政服务、再生资源、商业零售、物流等领域的相关行业协会应当制定行业自律规范，
制定文件
-/
def check_9a13eacbc090_39 : Rule := ⟨.formulate, "环境卫生、物业管理、旅游旅馆、餐饮烹饪、家政服务、再生资源、商业零售、物流等领域的相关行业协会", "行业自律规范"⟩
theorem rule_9a13eacbc090_39 (e : Evidence) :
    review check_9a13eacbc090_39 e = .missing ↔ gap check_9a13eacbc090_39 e :=
  gap_iff check_9a13eacbc090_39 e
example : tests check_9a13eacbc090_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第四十六条（节选）　市、区县（市）人民政府应当建立生活垃圾管理综合考核制度，
建立或设立事项
-/
def check_9a13eacbc090_46 : Rule := ⟨.establish, "市、区县（市）人民政府", "生活垃圾管理综合考核制度"⟩
theorem rule_9a13eacbc090_46 (e : Evidence) :
    review check_9a13eacbc090_46 e = .missing ↔ gap check_9a13eacbc090_46 e :=
  gap_iff check_9a13eacbc090_46 e
example : tests check_9a13eacbc090_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第八条（节选）　市和县（市、区）人民政府应当建立和完善自动驾驶汽车产业人才引进、评价与激励机制，
建立与健全事项
-/
def check_4f34282a3343_8 : Rule := ⟨.both, "市和县（市、区）人民政府", "自动驾驶汽车产业人才引进、评价与激励机制"⟩
theorem rule_4f34282a3343_8 (e : Evidence) :
    review check_4f34282a3343_8 e = .missing ↔ gap check_4f34282a3343_8 e :=
  gap_iff check_4f34282a3343_8 e
example : tests check_4f34282a3343_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第十一条（节选）　市工业和信息化、数据等相关部门应当建立健全自动驾驶汽车产业链上下游数据开发利用合作机制，
建立与健全事项
-/
def check_4f34282a3343_11 : Rule := ⟨.both, "市工业和信息化、数据等相关部门", "自动驾驶汽车产业链上下游数据开发利用合作机制"⟩
theorem rule_4f34282a3343_11 (e : Evidence) :
    review check_4f34282a3343_11 e = .missing ↔ gap check_4f34282a3343_11 e :=
  gap_iff check_4f34282a3343_11 e
example : tests check_4f34282a3343_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815ff6656cc
原文节选
第十一条（节选）　市、县（市、区）人民政府应当建立行政执法检查制度，
建立或设立事项
-/
def check_ad31adc68c0c_11 : Rule := ⟨.establish, "市、县（市、区）人民政府", "行政执法检查制度"⟩
theorem rule_ad31adc68c0c_11 (e : Evidence) :
    review check_ad31adc68c0c_11 e = .missing ↔ gap check_ad31adc68c0c_11 e :=
  gap_iff check_ad31adc68c0c_11 e
example : tests check_ad31adc68c0c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
原文节选
第三条（节选）　市、区、县（市）人民政府负责领导、组织协调院前医疗急救工作，应当将院前医疗急救体系建设纳入本级卫生事业发展规划，
纳入或列入事项
-/
def check_83b81b3316f7_3 : Rule := ⟨.includeIn "本级卫生事业发展规划", "市、区、县（市）人民政府负责领导、组织协调院前医疗急救工作，", "院前医疗急救体系建设"⟩
theorem rule_83b81b3316f7_3 (e : Evidence) :
    review check_83b81b3316f7_3 e = .missing ↔ gap check_83b81b3316f7_3 e :=
  gap_iff check_83b81b3316f7_3 e
example : tests check_83b81b3316f7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
原文节选
第四条（节选）　长沙市人民政府、望城区人民政府应当将长沙铜官窑遗址的保护列入本级国民经济和社会发展规划。
纳入或列入事项
-/
def check_ccf8c61819f7_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "长沙市人民政府、望城区人民政府", "长沙铜官窑遗址的保护"⟩
theorem rule_ccf8c61819f7_4 (e : Evidence) :
    review check_ccf8c61819f7_4 e = .missing ↔ gap check_ccf8c61819f7_4 e :=
  gap_iff check_ccf8c61819f7_4 e
example : tests check_ccf8c61819f7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
