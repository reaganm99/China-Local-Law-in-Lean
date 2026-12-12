import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四条（节选）　市、县级人民政府应当编制中长期人才发展规划，
编制文件
-/
def check_39923fbda589_4 : Rule := ⟨.compile, "市、县级人民政府", "中长期人才发展规划"⟩
theorem rule_39923fbda589_4 (e : Evidence) :
    review check_39923fbda589_4 e = .missing ↔ gap check_39923fbda589_4 e :=
  gap_iff check_39923fbda589_4 e
example : tests check_39923fbda589_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第九条（节选）　市、县级人民政府应当建立人才管理服务权力清单和责任清单，
建立或设立事项
-/
def check_39923fbda589_9 : Rule := ⟨.establish, "市、县级人民政府", "人才管理服务权力清单和责任清单"⟩
theorem rule_39923fbda589_9 (e : Evidence) :
    review check_39923fbda589_9 e = .missing ↔ gap check_39923fbda589_9 e :=
  gap_iff check_39923fbda589_9 e
example : tests check_39923fbda589_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第十二条（节选）　市、县级人民政府以及相关部门应当建立完善有利于创新创业的人才发展政策体系，
建立与健全事项
-/
def check_39923fbda589_12 : Rule := ⟨.both, "市、县级人民政府以及相关部门", "有利于创新创业的人才发展政策体系"⟩
theorem rule_39923fbda589_12 (e : Evidence) :
    review check_39923fbda589_12 e = .missing ↔ gap check_39923fbda589_12 e :=
  gap_iff check_39923fbda589_12 e
example : tests check_39923fbda589_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第三十三条（节选）　市科技、财政等部门应当完善科研项目经费管理办法，
健全或完善事项
-/
def check_39923fbda589_33 : Rule := ⟨.improve, "市科技、财政等部门", "科研项目经费管理办法"⟩
theorem rule_39923fbda589_33 (e : Evidence) :
    review check_39923fbda589_33 e = .missing ↔ gap check_39923fbda589_33 e :=
  gap_iff check_39923fbda589_33 e
example : tests check_39923fbda589_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十一条（节选）　市、县级人民政府应当建立人才综合服务平台，
建立或设立事项
-/
def check_39923fbda589_41 : Rule := ⟨.establish, "市、县级人民政府", "人才综合服务平台"⟩
theorem rule_39923fbda589_41 (e : Evidence) :
    review check_39923fbda589_41 e = .missing ↔ gap check_39923fbda589_41 e :=
  gap_iff check_39923fbda589_41 e
example : tests check_39923fbda589_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十四条（节选）　市、县级科技、文化等相关部门应当完善人才联谊交流机制，
健全或完善事项
-/
def check_39923fbda589_44 : Rule := ⟨.improve, "市、县级科技、文化等相关部门", "人才联谊交流机制"⟩
theorem rule_39923fbda589_44 (e : Evidence) :
    review check_39923fbda589_44 e = .missing ↔ gap check_39923fbda589_44 e :=
  gap_iff check_39923fbda589_44 e
example : tests check_39923fbda589_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第六十三条（节选）　市、县（市、区）人民政府应当将优化营商环境工作纳入政府绩效考核体系，
纳入或列入事项
-/
def check_cc0a9c3d7703_63 : Rule := ⟨.includeIn "政府绩效考核体系", "市、县（市、区）人民政府", "优化营商环境工作"⟩
theorem rule_cc0a9c3d7703_63 (e : Evidence) :
    review check_cc0a9c3d7703_63 e = .missing ↔ gap check_cc0a9c3d7703_63 e :=
  gap_iff check_cc0a9c3d7703_63 e
example : tests check_cc0a9c3d7703_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第十五条（节选）　管理单位应当建立体育设施使用、维修、安全、卫生等管理制度，
建立或设立事项
-/
def check_538ab0144956_15 : Rule := ⟨.establish, "管理单位", "体育设施使用、维修、安全、卫生等管理制度"⟩
theorem rule_538ab0144956_15 (e : Evidence) :
    review check_538ab0144956_15 e = .missing ↔ gap check_538ab0144956_15 e :=
  gap_iff check_538ab0144956_15 e
example : tests check_538ab0144956_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第二十八条（节选）　市、县（市、区）教育主管部门应当将体育纳入学校学生综合素质评价，
纳入或列入事项
-/
def check_538ab0144956_28 : Rule := ⟨.includeIn "学校学生综合素质评价", "市、县（市、区）教育主管部门", "体育"⟩
theorem rule_538ab0144956_28 (e : Evidence) :
    review check_538ab0144956_28 e = .missing ↔ gap check_538ab0144956_28 e :=
  gap_iff check_538ab0144956_28 e
example : tests check_538ab0144956_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当建立、健全公共服务信息平台，
建立与健全事项
-/
def check_538ab0144956_34 : Rule := ⟨.both, "市、县（市、区）人民政府", "公共服务信息平台"⟩
theorem rule_538ab0144956_34 (e : Evidence) :
    review check_538ab0144956_34 e = .missing ↔ gap check_538ab0144956_34 e :=
  gap_iff check_538ab0144956_34 e
example : tests check_538ab0144956_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第六条（节选）　市、县（市）、区人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_c9f8eb2faa87_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（市）、区人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_c9f8eb2faa87_6 (e : Evidence) :
    review check_c9f8eb2faa87_6 e = .missing ↔ gap check_c9f8eb2faa87_6 e :=
  gap_iff check_c9f8eb2faa87_6 e
example : tests check_c9f8eb2faa87_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二十二条（节选）　市、县（市）、镇人民政府应当制定近期建设规划，
制定文件
-/
def check_c9f8eb2faa87_22 : Rule := ⟨.formulate, "市、县（市）、镇人民政府", "近期建设规划"⟩
theorem rule_c9f8eb2faa87_22 (e : Evidence) :
    review check_c9f8eb2faa87_22 e = .missing ↔ gap check_c9f8eb2faa87_22 e :=
  gap_iff check_c9f8eb2faa87_22 e
example : tests check_c9f8eb2faa87_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第四条（节选）　市、县级人民政府应当把城市园林绿化建设纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_0e413a032353_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "城市园林绿化建设"⟩
theorem rule_0e413a032353_4 (e : Evidence) :
    review check_0e413a032353_4 e = .missing ↔ gap check_0e413a032353_4 e :=
  gap_iff check_0e413a032353_4 e
example : tests check_0e413a032353_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第五十七条（节选）　园林部门、城市管理综合行政执法部门应当建立工作联动机制，
建立或设立事项
-/
def check_0e413a032353_57 : Rule := ⟨.establish, "园林部门、城市管理综合行政执法部门", "工作联动机制"⟩
theorem rule_0e413a032353_57 (e : Evidence) :
    review check_0e413a032353_57 e = .missing ↔ gap check_0e413a032353_57 e :=
  gap_iff check_0e413a032353_57 e
example : tests check_0e413a032353_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第三条（节选）　市、县（市、区）人民政府应当把城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_8483990dde02_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_8483990dde02_3 (e : Evidence) :
    review check_8483990dde02_3 e = .missing ↔ gap check_8483990dde02_3 e :=
  gap_iff check_8483990dde02_3 e
example : tests check_8483990dde02_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第四十二条（节选）　市、县（市、区）城市管理部门应当建立建筑垃圾运输车辆数字化监管平台，
建立或设立事项
-/
def check_8483990dde02_42 : Rule := ⟨.establish, "市、县（市、区）城市管理部门", "建筑垃圾运输车辆数字化监管平台"⟩
theorem rule_8483990dde02_42 (e : Evidence) :
    review check_8483990dde02_42 e = .missing ↔ gap check_8483990dde02_42 e :=
  gap_iff check_8483990dde02_42 e
example : tests check_8483990dde02_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第十一条（节选）　市、县级人民政府应当完善市政工程设施建设资金预算评估机制，
健全或完善事项
-/
def check_58a254635a00_11 : Rule := ⟨.improve, "市、县级人民政府", "市政工程设施建设资金预算评估机制"⟩
theorem rule_58a254635a00_11 (e : Evidence) :
    review check_58a254635a00_11 e = .missing ↔ gap check_58a254635a00_11 e :=
  gap_iff check_58a254635a00_11 e
example : tests check_58a254635a00_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十九条（节选）　市、县级人民政府应当将机动车排放污染防治纳入本行政区域大气污染防治规划、交通运输规划和城乡规划，
纳入或列入事项
-/
def check_685506ab50f3_29 : Rule := ⟨.includeIn "本行政区域大气污染防治规划、交通运输规划和城乡规划", "市、县级人民政府", "机动车排放污染防治"⟩
theorem rule_685506ab50f3_29 (e : Evidence) :
    review check_685506ab50f3_29 e = .missing ↔ gap check_685506ab50f3_29 e :=
  gap_iff check_685506ab50f3_29 e
example : tests check_685506ab50f3_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第五十九条（节选）　市、县级人民政府应当将重污染天气应对纳入政府应急管理体系，
纳入或列入事项
-/
def check_685506ab50f3_59 : Rule := ⟨.includeIn "政府应急管理体系", "市、县级人民政府", "重污染天气应对"⟩
theorem rule_685506ab50f3_59 (e : Evidence) :
    review check_685506ab50f3_59 e = .missing ↔ gap check_685506ab50f3_59 e :=
  gap_iff check_685506ab50f3_59 e
example : tests check_685506ab50f3_59 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第二十五条（节选）　市、县（市、区）总工会应当建立健全工会法律援助工作机制，
建立与健全事项
-/
def check_43637c5b48e4_25 : Rule := ⟨.both, "市、县（市、区）总工会", "工会法律援助工作机制"⟩
theorem rule_43637c5b48e4_25 (e : Evidence) :
    review check_43637c5b48e4_25 e = .missing ↔ gap check_43637c5b48e4_25 e :=
  gap_iff check_43637c5b48e4_25 e
example : tests check_43637c5b48e4_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十二条（节选）　市、县（市、区）人民政府及其财政、发展改革、科学技术、工业和信息化等部门以及税务机关应当建立健全多元化资金投入和保障机制，
建立与健全事项
-/
def check_fc1a52ed38b8_52 : Rule := ⟨.both, "市、县（市、区）人民政府及其财政、发展改革、科学技术、工业和信息化等部门以及税务机关", "多元化资金投入和保障机制"⟩
theorem rule_fc1a52ed38b8_52 (e : Evidence) :
    review check_fc1a52ed38b8_52 e = .missing ↔ gap check_fc1a52ed38b8_52 e :=
  gap_iff check_fc1a52ed38b8_52 e
example : tests check_fc1a52ed38b8_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第五十三条（节选）　市、县（市、区）人民政府及其地方金融监督管理、科学技术等部门和所在地国家金融管理部门派出机构应当完善投融资服务体系，
健全或完善事项
-/
def check_fc1a52ed38b8_53 : Rule := ⟨.improve, "市、县（市、区）人民政府及其地方金融监督管理、科学技术等部门和所在地国家金融管理部门派出机构", "投融资服务体系"⟩
theorem rule_fc1a52ed38b8_53 (e : Evidence) :
    review check_fc1a52ed38b8_53 e = .missing ↔ gap check_fc1a52ed38b8_53 e :=
  gap_iff check_fc1a52ed38b8_53 e
example : tests check_fc1a52ed38b8_53 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第六条（节选）　石家庄市人民政府、正定县人民政府应当将正定古城保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_705e708effef_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "石家庄市人民政府、正定县人民政府", "正定古城保护工作"⟩
theorem rule_705e708effef_6 (e : Evidence) :
    review check_705e708effef_6 e = .missing ↔ gap check_705e708effef_6 e :=
  gap_iff check_705e708effef_6 e
example : tests check_705e708effef_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第八条（节选）　市、沿河县（市、区）人民政府应当将滹沱河保护和治理所需经费纳入本级财政预算，
纳入或列入事项
-/
def check_63307f983d56_8 : Rule := ⟨.includeIn "本级财政预算", "市、沿河县（市、区）人民政府", "滹沱河保护和治理所需经费"⟩
theorem rule_63307f983d56_8 (e : Evidence) :
    review check_63307f983d56_8 e = .missing ↔ gap check_63307f983d56_8 e :=
  gap_iff check_63307f983d56_8 e
example : tests check_63307f983d56_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第十七条（节选）　市、沿河县（市、区）、乡镇人民政府应当建立滹沱河保洁常态化巡查制度。
建立或设立事项
-/
def check_63307f983d56_17 : Rule := ⟨.establish, "市、沿河县（市、区）、乡镇人民政府", "滹沱河保洁常态化巡查制度"⟩
theorem rule_63307f983d56_17 (e : Evidence) :
    review check_63307f983d56_17 e = .missing ↔ gap check_63307f983d56_17 e :=
  gap_iff check_63307f983d56_17 e
example : tests check_63307f983d56_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第三十九条（节选）　市、沿河县（市、区）人民政府应当建立健全水利、自然资源和规划、生态环境、农业农村、交通运输、公安、住房和城乡建设、文化和旅游、市场监管、园林等部门以及乡镇人民政府、街道办事处联合执法机制，
建立与健全事项
-/
def check_63307f983d56_39 : Rule := ⟨.both, "市、沿河县（市、区）人民政府", "水利、自然资源和规划、生态环境、农业农村、交通运输、公安、住房和城乡建设、文化和旅游、市场监管、园林等部门以及乡镇人民政府、街道办事处联合执法机制"⟩
theorem rule_63307f983d56_39 (e : Evidence) :
    review check_63307f983d56_39 e = .missing ↔ gap check_63307f983d56_39 e :=
  gap_iff check_63307f983d56_39 e
example : tests check_63307f983d56_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第四十二条（节选）　市、沿河县（市、区）人民政府应当建立健全市场化、多元化滹沱河生态补偿制度。
建立与健全事项
-/
def check_63307f983d56_42 : Rule := ⟨.both, "市、沿河县（市、区）人民政府", "市场化、多元化滹沱河生态补偿制度"⟩
theorem rule_63307f983d56_42 (e : Evidence) :
    review check_63307f983d56_42 e = .missing ↔ gap check_63307f983d56_42 e :=
  gap_iff check_63307f983d56_42 e
example : tests check_63307f983d56_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第四十一条（节选）　本市文明城区、文明社区、文明小区、文明村镇、文明单位、文明校园等群众性精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，应当将生活垃圾分类管理相关情况纳入评选内容。
纳入或列入事项
-/
def check_675c1008128c_41 : Rule := ⟨.includeIn "评选内容", "本市文明城区、文明社区、文明小区、文明村镇、文明单位、文明校园等群众性精神文明创建活动和卫生单位、卫生社区（村）等卫生创建活动，", "生活垃圾分类管理相关情况"⟩
theorem rule_675c1008128c_41 (e : Evidence) :
    review check_675c1008128c_41 e = .missing ↔ gap check_675c1008128c_41 e :=
  gap_iff check_675c1008128c_41 e
example : tests check_675c1008128c_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第二十一条（节选）　市、县级人民政府及其市场监督管理等部门应当健全知识产权保护预警机制，
健全或完善事项
-/
def check_5e48f562cb68_21 : Rule := ⟨.improve, "市、县级人民政府及其市场监督管理等部门", "知识产权保护预警机制"⟩
theorem rule_5e48f562cb68_21 (e : Evidence) :
    review check_5e48f562cb68_21 e = .missing ↔ gap check_5e48f562cb68_21 e :=
  gap_iff check_5e48f562cb68_21 e
example : tests check_5e48f562cb68_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第十条（节选）　窨井盖维护管理责任主体，应当建立巡查、维护管理制度，
建立或设立事项
-/
def check_3ebe4c897f91_10 : Rule := ⟨.establish, "窨井盖维护管理责任主体，", "巡查、维护管理制度"⟩
theorem rule_3ebe4c897f91_10 (e : Evidence) :
    review check_3ebe4c897f91_10 e = .missing ↔ gap check_3ebe4c897f91_10 e :=
  gap_iff check_3ebe4c897f91_10 e
example : tests check_3ebe4c897f91_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第十条（节选）　市、县级人民政府自然资源和规划主管部门应当将绿色建筑专项规划相关内容纳入国土空间详细规划；
纳入或列入事项
-/
def check_28825b784aff_10 : Rule := ⟨.includeIn "国土空间详细规划", "市、县级人民政府自然资源和规划主管部门", "绿色建筑专项规划相关内容"⟩
theorem rule_28825b784aff_10 (e : Evidence) :
    review check_28825b784aff_10 e = .missing ↔ gap check_28825b784aff_10 e :=
  gap_iff check_28825b784aff_10 e
example : tests check_28825b784aff_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第十六条（节选）　畜禽定点屠宰厂（点）应当建立严格的肉品品质检验管理制度，
建立或设立事项
-/
def check_05399d7e0318_16 : Rule := ⟨.establish, "畜禽定点屠宰厂（点）", "严格的肉品品质检验管理制度"⟩
theorem rule_05399d7e0318_16 (e : Evidence) :
    review check_05399d7e0318_16 e = .missing ↔ gap check_05399d7e0318_16 e :=
  gap_iff check_05399d7e0318_16 e
example : tests check_05399d7e0318_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十九条（节选）　肉制品加工企业、餐饮服务单位等，应当建立肉品采购、加工、贮藏登记制度。
建立或设立事项
-/
def check_05399d7e0318_29 : Rule := ⟨.establish, "肉制品加工企业、餐饮服务单位等，", "肉品采购、加工、贮藏登记制度"⟩
theorem rule_05399d7e0318_29 (e : Evidence) :
    review check_05399d7e0318_29 e = .missing ↔ gap check_05399d7e0318_29 e :=
  gap_iff check_05399d7e0318_29 e
example : tests check_05399d7e0318_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第五条（节选）　平山县人民政府和西柏坡纪念馆应当建立西柏坡红色旅游区综合事务协调机制，
建立或设立事项
-/
def check_529e4f948d9e_5 : Rule := ⟨.establish, "平山县人民政府和西柏坡纪念馆", "西柏坡红色旅游区综合事务协调机制"⟩
theorem rule_529e4f948d9e_5 (e : Evidence) :
    review check_529e4f948d9e_5 e = .missing ↔ gap check_529e4f948d9e_5 e :=
  gap_iff check_529e4f948d9e_5 e
example : tests check_529e4f948d9e_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十七条（节选）　高新区应当设立科技发展基金，
建立或设立事项
-/
def check_cddf7c614ada_17 : Rule := ⟨.establish, "高新区", "科技发展基金"⟩
theorem rule_cddf7c614ada_17 (e : Evidence) :
    review check_cddf7c614ada_17 e = .missing ↔ gap check_cddf7c614ada_17 e :=
  gap_iff check_cddf7c614ada_17 e
example : tests check_cddf7c614ada_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
