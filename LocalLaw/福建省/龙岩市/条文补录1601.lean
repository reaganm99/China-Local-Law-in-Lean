import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将中小学校、幼儿园的规划建设纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_7629b2acbbe3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府", "中小学校、幼儿园的规划建设"⟩
theorem rule_7629b2acbbe3_4 (e : Evidence) :
    review check_7629b2acbbe3_4 e = .missing ↔ gap check_7629b2acbbe3_4 e :=
  gap_iff check_7629b2acbbe3_4 e
example : tests check_7629b2acbbe3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第九条（节选）　市、县（市、区）自然资源主管部门应当将中小学校、幼儿园布局专项规划内容纳入控制性详细规划，
纳入或列入事项
-/
def check_7629b2acbbe3_9 : Rule := ⟨.includeIn "控制性详细规划", "市、县（市、区）自然资源主管部门", "中小学校、幼儿园布局专项规划内容"⟩
theorem rule_7629b2acbbe3_9 (e : Evidence) :
    review check_7629b2acbbe3_9 e = .missing ↔ gap check_7629b2acbbe3_9 e :=
  gap_iff check_7629b2acbbe3_9 e
example : tests check_7629b2acbbe3_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第十九条（节选）　地方各级人民政府应当建立农村人居环境治理工作目标责任制，
建立或设立事项
-/
def check_3599a8bb4526_19 : Rule := ⟨.establish, "地方各级人民政府", "农村人居环境治理工作目标责任制"⟩
theorem rule_3599a8bb4526_19 (e : Evidence) :
    review check_3599a8bb4526_19 e = .missing ↔ gap check_3599a8bb4526_19 e :=
  gap_iff check_3599a8bb4526_19 e
example : tests check_3599a8bb4526_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第二十一条（节选）　县级有关主管部门、乡镇人民政府应当建立农村人居环境治理监督举报制度，
建立或设立事项
-/
def check_3599a8bb4526_21 : Rule := ⟨.establish, "县级有关主管部门、乡镇人民政府", "农村人居环境治理监督举报制度"⟩
theorem rule_3599a8bb4526_21 (e : Evidence) :
    review check_3599a8bb4526_21 e = .missing ↔ gap check_3599a8bb4526_21 e :=
  gap_iff check_3599a8bb4526_21 e
example : tests check_3599a8bb4526_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第四条（节选）　市、县两级人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_27b322dc3cb1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县两级人民政府", "城市绿化建设"⟩
theorem rule_27b322dc3cb1_4 (e : Evidence) :
    review check_27b322dc3cb1_4 e = .missing ↔ gap check_27b322dc3cb1_4 e :=
  gap_iff check_27b322dc3cb1_4 e
example : tests check_27b322dc3cb1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第二十六条（节选）　市、县两级河长制工作机构应当制定河长制年度考核工作方案，
制定文件
-/
def check_7a4ff55686e5_26 : Rule := ⟨.formulate, "市、县两级河长制工作机构", "河长制年度考核工作方案"⟩
theorem rule_7a4ff55686e5_26 (e : Evidence) :
    review check_7a4ff55686e5_26 e = .missing ↔ gap check_7a4ff55686e5_26 e :=
  gap_iff check_7a4ff55686e5_26 e
example : tests check_7a4ff55686e5_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第二十七条（节选）　国家机关、企业事业单位和社会组织应当制定文明行为规范引导措施与行业文明行为标准，
制定文件
-/
def check_6e514d429798_27 : Rule := ⟨.formulate, "国家机关、企业事业单位和社会组织", "文明行为规范引导措施与行业文明行为标准"⟩
theorem rule_6e514d429798_27 (e : Evidence) :
    review check_6e514d429798_27 e = .missing ↔ gap check_6e514d429798_27 e :=
  gap_iff check_6e514d429798_27 e
example : tests check_6e514d429798_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十六条（节选）　城市管理、公安、卫生健康、生态环境等行政执法部门应当健全联合执法机制，
健全或完善事项
-/
def check_6e514d429798_36 : Rule := ⟨.improve, "城市管理、公安、卫生健康、生态环境等行政执法部门", "联合执法机制"⟩
theorem rule_6e514d429798_36 (e : Evidence) :
    review check_6e514d429798_36 e = .missing ↔ gap check_6e514d429798_36 e :=
  gap_iff check_6e514d429798_36 e
example : tests check_6e514d429798_36 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第三十八条（节选）　市人民政府和汀江流域县（区）人民政府应当将汀江流域保护目标完成情况纳入对本级有关主管部门及其负责人和下级人民政府及其负责人的年度和任期考核评价内容。
纳入或列入事项
-/
def check_e2176cbef33e_38 : Rule := ⟨.includeIn "对本级有关主管部门及其负责人和下级人民政府及其负责人的年度和任期考核评价内容", "市人民政府和汀江流域县（区）人民政府", "汀江流域保护目标完成情况"⟩
theorem rule_e2176cbef33e_38 (e : Evidence) :
    review check_e2176cbef33e_38 e = .missing ↔ gap check_e2176cbef33e_38 e :=
  gap_iff check_e2176cbef33e_38 e
example : tests check_e2176cbef33e_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第五条（节选）　市、县（市、区）人民政府应当将海绵城市建设工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3b8c7ecd69cf_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "海绵城市建设工作"⟩
theorem rule_3b8c7ecd69cf_5 (e : Evidence) :
    review check_3b8c7ecd69cf_5 e = .missing ↔ gap check_3b8c7ecd69cf_5 e :=
  gap_iff check_3b8c7ecd69cf_5 e
example : tests check_3b8c7ecd69cf_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第六条（节选）　教育行政部门、学校应当将电动自行车道路交通安全和消防安全教育纳入法治宣传教育的内容。
纳入或列入事项
-/
def check_0d4b833aeb67_6 : Rule := ⟨.includeIn "法治宣传教育的内容", "教育行政部门、学校", "电动自行车道路交通安全和消防安全教育"⟩
theorem rule_0d4b833aeb67_6 (e : Evidence) :
    review check_0d4b833aeb67_6 e = .missing ↔ gap check_0d4b833aeb67_6 e :=
  gap_iff check_0d4b833aeb67_6 e
example : tests check_0d4b833aeb67_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第七条（节选）　市、县两级人民政府应当将红色文化遗存保护工作经费列入本级财政预算，
纳入或列入事项
-/
def check_099bab24fe28_7 : Rule := ⟨.includeIn "本级财政预算", "市、县两级人民政府", "红色文化遗存保护工作经费"⟩
theorem rule_099bab24fe28_7 (e : Evidence) :
    review check_099bab24fe28_7 e = .missing ↔ gap check_099bab24fe28_7 e :=
  gap_iff check_099bab24fe28_7 e
example : tests check_099bab24fe28_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第八条（节选）　县人民政府应当建立健全长汀历史文化名城保护工作重大事项听证制度，
建立与健全事项
-/
def check_2a2e8e301f15_8 : Rule := ⟨.both, "县人民政府", "长汀历史文化名城保护工作重大事项听证制度"⟩
theorem rule_2a2e8e301f15_8 (e : Evidence) :
    review check_2a2e8e301f15_8 e = .missing ↔ gap check_2a2e8e301f15_8 e :=
  gap_iff check_2a2e8e301f15_8 e
example : tests check_2a2e8e301f15_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二十七条（节选）　县人民政府应当建立长汀历史文化名城保护名录档案。
建立或设立事项
-/
def check_2a2e8e301f15_27 : Rule := ⟨.establish, "县人民政府", "长汀历史文化名城保护名录档案"⟩
theorem rule_2a2e8e301f15_27 (e : Evidence) :
    review check_2a2e8e301f15_27 e = .missing ↔ gap check_2a2e8e301f15_27 e :=
  gap_iff check_2a2e8e301f15_27 e
example : tests check_2a2e8e301f15_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立饮用水水源保护生态补偿机制，
建立或设立事项
-/
def check_c2062644816b_19 : Rule := ⟨.establish, "市、县（市、区）人民政府", "饮用水水源保护生态补偿机制"⟩
theorem rule_c2062644816b_19 (e : Evidence) :
    review check_c2062644816b_19 e = .missing ↔ gap check_c2062644816b_19 e :=
  gap_iff check_c2062644816b_19 e
example : tests check_c2062644816b_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
