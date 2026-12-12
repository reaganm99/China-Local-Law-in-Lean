import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第十条（节选）　市人民政府确定由所在地的区人民政府负责管理和开发的示范区区域，有关的区人民政府应当建立健全领导和工作推进机制，
建立与健全事项
-/
def check_3a3560ea55e1_10 : Rule := ⟨.both, "市人民政府确定由所在地的区人民政府负责管理和开发的示范区区域，有关的区人民政府", "领导和工作推进机制"⟩
theorem rule_3a3560ea55e1_10 (e : Evidence) :
    review check_3a3560ea55e1_10 e = .missing ↔ gap check_3a3560ea55e1_10 e :=
  gap_iff check_3a3560ea55e1_10 e
example : tests check_3a3560ea55e1_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第二十九条（节选）　管委会应当制定创新创业型人才发展规划，
制定文件
-/
def check_3a3560ea55e1_29 : Rule := ⟨.formulate, "管委会", "创新创业型人才发展规划"⟩
theorem rule_3a3560ea55e1_29 (e : Evidence) :
    review check_3a3560ea55e1_29 e = .missing ↔ gap check_3a3560ea55e1_29 e :=
  gap_iff check_3a3560ea55e1_29 e
example : tests check_3a3560ea55e1_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十三条（节选）　市和区人民政府应当建立健全重大经济、科技活动的专利分析评议制度。
建立与健全事项
-/
def check_2e1a026705c4_23 : Rule := ⟨.both, "市和区人民政府", "重大经济、科技活动的专利分析评议制度"⟩
theorem rule_2e1a026705c4_23 (e : Evidence) :
    review check_2e1a026705c4_23 e = .missing ↔ gap check_2e1a026705c4_23 e :=
  gap_iff check_2e1a026705c4_23 e
example : tests check_2e1a026705c4_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十四条（节选）　市教育、人力资源社会保障部门和中医药主管部门等应当完善中医药继续教育制度，
健全或完善事项
-/
def check_fe8bfe3d2452_34 : Rule := ⟨.improve, "市教育、人力资源社会保障部门和中医药主管部门等", "中医药继续教育制度"⟩
theorem rule_fe8bfe3d2452_34 (e : Evidence) :
    review check_fe8bfe3d2452_34 e = .missing ↔ gap check_fe8bfe3d2452_34 e :=
  gap_iff check_fe8bfe3d2452_34 e
example : tests check_fe8bfe3d2452_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十八条（节选）　市人力资源社会保障部门、中医药主管部门应当完善符合中医药岗位特点和技术劳动价值的人才评价体系、激励体系。
健全或完善事项
-/
def check_fe8bfe3d2452_38 : Rule := ⟨.improve, "市人力资源社会保障部门、中医药主管部门", "符合中医药岗位特点和技术劳动价值的人才评价体系、激励体系"⟩
theorem rule_fe8bfe3d2452_38 (e : Evidence) :
    review check_fe8bfe3d2452_38 e = .missing ↔ gap check_fe8bfe3d2452_38 e :=
  gap_iff check_fe8bfe3d2452_38 e
example : tests check_fe8bfe3d2452_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第三十九条（节选）　市和区科技部门应当将中医药科学研究和技术开发纳入科技创新规划，
纳入或列入事项
-/
def check_fe8bfe3d2452_39 : Rule := ⟨.includeIn "科技创新规划", "市和区科技部门", "中医药科学研究和技术开发"⟩
theorem rule_fe8bfe3d2452_39 (e : Evidence) :
    review check_fe8bfe3d2452_39 e = .missing ↔ gap check_fe8bfe3d2452_39 e :=
  gap_iff check_fe8bfe3d2452_39 e
example : tests check_fe8bfe3d2452_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第四十九条（节选）　市和区人民政府应当将中医药事业发展经费纳入本级财政预算，
纳入或列入事项
-/
def check_fe8bfe3d2452_49 : Rule := ⟨.includeIn "本级财政预算", "市和区人民政府", "中医药事业发展经费"⟩
theorem rule_fe8bfe3d2452_49 (e : Evidence) :
    review check_fe8bfe3d2452_49 e = .missing ↔ gap check_fe8bfe3d2452_49 e :=
  gap_iff check_fe8bfe3d2452_49 e
example : tests check_fe8bfe3d2452_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第五条（节选）　各级人民政府应当把义务植树事业纳入国民经济和社会发展规划及年度计划；
纳入或列入事项
-/
def check_89eb8488d368_5 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "各级人民政府", "义务植树事业"⟩
theorem rule_89eb8488d368_5 (e : Evidence) :
    review check_89eb8488d368_5 e = .missing ↔ gap check_89eb8488d368_5 e :=
  gap_iff check_89eb8488d368_5 e
example : tests check_89eb8488d368_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十九条（节选）　市和有农业的区人民政府应当建立健全人工影响天气工作安全生产责任制，
建立与健全事项
-/
def check_f6cb13ad1e55_19 : Rule := ⟨.both, "市和有农业的区人民政府", "人工影响天气工作安全生产责任制"⟩
theorem rule_f6cb13ad1e55_19 (e : Evidence) :
    review check_f6cb13ad1e55_19 e = .missing ↔ gap check_f6cb13ad1e55_19 e :=
  gap_iff check_f6cb13ad1e55_19 e
example : tests check_f6cb13ad1e55_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四条（节选）　市和区人民政府应当将人才工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_78f151ec4977_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区人民政府", "人才工作"⟩
theorem rule_78f151ec4977_4 (e : Evidence) :
    review check_78f151ec4977_4 e = .missing ↔ gap check_78f151ec4977_4 e :=
  gap_iff check_78f151ec4977_4 e
example : tests check_78f151ec4977_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十三条（节选）　市和区人民政府应当完善统一开放、竞争有序的人力资源市场体系，
健全或完善事项
-/
def check_78f151ec4977_53 : Rule := ⟨.improve, "市和区人民政府", "统一开放、竞争有序的人力资源市场体系"⟩
theorem rule_78f151ec4977_53 (e : Evidence) :
    review check_78f151ec4977_53 e = .missing ↔ gap check_78f151ec4977_53 e :=
  gap_iff check_78f151ec4977_53 e
example : tests check_78f151ec4977_53 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第五十七条（节选）　市和区人民政府应当建立支持创新创业容错免责机制，
建立或设立事项
-/
def check_78f151ec4977_57 : Rule := ⟨.establish, "市和区人民政府", "支持创新创业容错免责机制"⟩
theorem rule_78f151ec4977_57 (e : Evidence) :
    review check_78f151ec4977_57 e = .missing ↔ gap check_78f151ec4977_57 e :=
  gap_iff check_78f151ec4977_57 e
example : tests check_78f151ec4977_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第五条（节选）　常务委员会应当建立健全代表列席常务委员会会议制度。
建立与健全事项
-/
def check_a6680a482672_5 : Rule := ⟨.both, "常务委员会", "代表列席常务委员会会议制度"⟩
theorem rule_a6680a482672_5 (e : Evidence) :
    review check_a6680a482672_5 e = .missing ↔ gap check_a6680a482672_5 e :=
  gap_iff check_a6680a482672_5 e
example : tests check_a6680a482672_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十条（节选）　市和区人民政府有关部门应当建立权力清单和责任清单，
建立或设立事项
-/
def check_f1fa9058ea0b_10 : Rule := ⟨.establish, "市和区人民政府有关部门", "权力清单和责任清单"⟩
theorem rule_f1fa9058ea0b_10 (e : Evidence) :
    review check_f1fa9058ea0b_10 e = .missing ↔ gap check_f1fa9058ea0b_10 e :=
  gap_iff check_f1fa9058ea0b_10 e
example : tests check_f1fa9058ea0b_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十四条（节选）　市和区人民政府应当设立统一的政务服务中心，
建立或设立事项
-/
def check_f1fa9058ea0b_14 : Rule := ⟨.establish, "市和区人民政府", "统一的政务服务中心"⟩
theorem rule_f1fa9058ea0b_14 (e : Evidence) :
    review check_f1fa9058ea0b_14 e = .missing ↔ gap check_f1fa9058ea0b_14 e :=
  gap_iff check_f1fa9058ea0b_14 e
example : tests check_f1fa9058ea0b_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十三条（节选）　市和区人民政府应当建立健全投诉查处机制，
建立与健全事项
-/
def check_f1fa9058ea0b_63 : Rule := ⟨.both, "市和区人民政府", "投诉查处机制"⟩
theorem rule_f1fa9058ea0b_63 (e : Evidence) :
    review check_f1fa9058ea0b_63 e = .missing ↔ gap check_f1fa9058ea0b_63 e :=
  gap_iff check_f1fa9058ea0b_63 e
example : tests check_f1fa9058ea0b_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十四条（节选）　有关行政管理部门应当完善中小企业信用信息征集和共享机制，
健全或完善事项
-/
def check_fd08311c2ccb_24 : Rule := ⟨.improve, "有关行政管理部门", "中小企业信用信息征集和共享机制"⟩
theorem rule_fd08311c2ccb_24 (e : Evidence) :
    review check_fd08311c2ccb_24 e = .missing ↔ gap check_fd08311c2ccb_24 e :=
  gap_iff check_fd08311c2ccb_24 e
example : tests check_fd08311c2ccb_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第三十七条（节选）　支持中小企业参与政府采购，政府采购主管部门应当完善政府采购信息发布制度。
健全或完善事项
-/
def check_fd08311c2ccb_37 : Rule := ⟨.improve, "支持中小企业参与政府采购，政府采购主管部门", "政府采购信息发布制度"⟩
theorem rule_fd08311c2ccb_37 (e : Evidence) :
    review check_fd08311c2ccb_37 e = .missing ↔ gap check_fd08311c2ccb_37 e :=
  gap_iff check_fd08311c2ccb_37 e
example : tests check_fd08311c2ccb_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第五十一条（节选）　市和区县人民政府应当健全中小企业维权机制，
健全或完善事项
-/
def check_fd08311c2ccb_51 : Rule := ⟨.improve, "市和区县人民政府", "中小企业维权机制"⟩
theorem rule_fd08311c2ccb_51 (e : Evidence) :
    review check_fd08311c2ccb_51 e = .missing ↔ gap check_fd08311c2ccb_51 e :=
  gap_iff check_fd08311c2ccb_51 e
example : tests check_fd08311c2ccb_51 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第六条（节选）　商业行业组织应当建立健全行业经营规范和服务标准，
建立与健全事项
-/
def check_40171d116b14_6 : Rule := ⟨.both, "商业行业组织", "行业经营规范和服务标准"⟩
theorem rule_40171d116b14_6 (e : Evidence) :
    review check_40171d116b14_6 e = .missing ↔ gap check_40171d116b14_6 e :=
  gap_iff check_40171d116b14_6 e
example : tests check_40171d116b14_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第四条（节选）　市和区人民政府应当将大数据发展应用纳入本行政区域国民经济和社会发展规划，
纳入或列入事项
-/
def check_2523c83fab3b_4 : Rule := ⟨.includeIn "本行政区域国民经济和社会发展规划", "市和区人民政府", "大数据发展应用"⟩
theorem rule_2523c83fab3b_4 (e : Evidence) :
    review check_2523c83fab3b_4 e = .missing ↔ gap check_2523c83fab3b_4 e :=
  gap_iff check_2523c83fab3b_4 e
example : tests check_2523c83fab3b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第三十八条（节选）　市人民政府及有关部门应当建立完善天开高教科创园人才服务和保障机制，
建立与健全事项
-/
def check_02801c824f6b_38 : Rule := ⟨.both, "市人民政府及有关部门", "天开高教科创园人才服务和保障机制"⟩
theorem rule_02801c824f6b_38 (e : Evidence) :
    review check_02801c824f6b_38 e = .missing ↔ gap check_02801c824f6b_38 e :=
  gap_iff check_02801c824f6b_38 e
example : tests check_02801c824f6b_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十六条（节选）　研究开发机构、高等院校应当完善科技成果转化管理制度，
健全或完善事项
-/
def check_6fa23c517bf7_16 : Rule := ⟨.improve, "研究开发机构、高等院校", "科技成果转化管理制度"⟩
theorem rule_6fa23c517bf7_16 (e : Evidence) :
    review check_6fa23c517bf7_16 e = .missing ↔ gap check_6fa23c517bf7_16 e :=
  gap_iff check_6fa23c517bf7_16 e
example : tests check_6fa23c517bf7_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十九条（节选）　研究开发机构、高等院校的主管部门以及财政、科学技术等相关行政部门，应当建立有利于促进科技成果转化的绩效考核评价体系，
建立或设立事项
-/
def check_6fa23c517bf7_19 : Rule := ⟨.establish, "研究开发机构、高等院校的主管部门以及财政、科学技术等相关行政部门，", "有利于促进科技成果转化的绩效考核评价体系"⟩
theorem rule_6fa23c517bf7_19 (e : Evidence) :
    review check_6fa23c517bf7_19 e = .missing ↔ gap check_6fa23c517bf7_19 e :=
  gap_iff check_6fa23c517bf7_19 e
example : tests check_6fa23c517bf7_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第十一条（节选）　教育部门应当将理想信念教育、爱国主义教育、中华优秀传统文化教育和法治教育纳入教育教学内容，
纳入或列入事项
-/
def check_11b3d906f18f_11 : Rule := ⟨.includeIn "教育教学内容", "教育部门", "理想信念教育、爱国主义教育、中华优秀传统文化教育和法治教育"⟩
theorem rule_11b3d906f18f_11 (e : Evidence) :
    review check_11b3d906f18f_11 e = .missing ↔ gap check_11b3d906f18f_11 e :=
  gap_iff check_11b3d906f18f_11 e
example : tests check_11b3d906f18f_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十六条（节选）　商业、旅游、公用事业等行业的主管部门，应当制定行业文明服务规范，
制定文件
-/
def check_11b3d906f18f_26 : Rule := ⟨.formulate, "商业、旅游、公用事业等行业的主管部门，", "行业文明服务规范"⟩
theorem rule_11b3d906f18f_26 (e : Evidence) :
    review check_11b3d906f18f_26 e = .missing ↔ gap check_11b3d906f18f_26 e :=
  gap_iff check_11b3d906f18f_26 e
example : tests check_11b3d906f18f_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十五条（节选）　金融、卫生、交通、通信、供电、供热、供水、燃气等社会公共服务单位和各类市场中介服务组织，应当制定文明服务规范，
制定文件
-/
def check_11b3d906f18f_35 : Rule := ⟨.formulate, "金融、卫生、交通、通信、供电、供热、供水、燃气等社会公共服务单位和各类市场中介服务组织，", "文明服务规范"⟩
theorem rule_11b3d906f18f_35 (e : Evidence) :
    review check_11b3d906f18f_35 e = .missing ↔ gap check_11b3d906f18f_35 e :=
  gap_iff check_11b3d906f18f_35 e
example : tests check_11b3d906f18f_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四条（节选）　市和区人民政府应当将全民健身事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ccea61a72eec_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区人民政府", "全民健身事业"⟩
theorem rule_ccea61a72eec_4 (e : Evidence) :
    review check_ccea61a72eec_4 e = .missing ↔ gap check_ccea61a72eec_4 e :=
  gap_iff check_ccea61a72eec_4 e
example : tests check_ccea61a72eec_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第三十七条（节选）　市和区人民政府应当将全民健身工作经费列入本级财政预算，
纳入或列入事项
-/
def check_ccea61a72eec_37 : Rule := ⟨.includeIn "本级财政预算", "市和区人民政府", "全民健身工作经费"⟩
theorem rule_ccea61a72eec_37 (e : Evidence) :
    review check_ccea61a72eec_37 e = .missing ↔ gap check_ccea61a72eec_37 e :=
  gap_iff check_ccea61a72eec_37 e
example : tests check_ccea61a72eec_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十三条（节选）　市和区人民政府应当建立政府多部门合作的体育产业发展工作协调机制，
建立或设立事项
-/
def check_ccea61a72eec_43 : Rule := ⟨.establish, "市和区人民政府", "政府多部门合作的体育产业发展工作协调机制"⟩
theorem rule_ccea61a72eec_43 (e : Evidence) :
    review check_ccea61a72eec_43 e = .missing ↔ gap check_ccea61a72eec_43 e :=
  gap_iff check_ccea61a72eec_43 e
example : tests check_ccea61a72eec_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661829cb383e
原文节选
第二十四条（节选）　市和区人民政府应当将全民阅读基本公共服务经费纳入本级预算，
纳入或列入事项
-/
def check_9bfd96fc31c7_24 : Rule := ⟨.includeIn "本级预算", "市和区人民政府", "全民阅读基本公共服务经费"⟩
theorem rule_9bfd96fc31c7_24 (e : Evidence) :
    review check_9bfd96fc31c7_24 e = .missing ↔ gap check_9bfd96fc31c7_24 e :=
  gap_iff check_9bfd96fc31c7_24 e
example : tests check_9bfd96fc31c7_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十条（节选）　市和区人民政府应当将公共数字文化建设纳入本级信息化建设规划，
纳入或列入事项
-/
def check_41fc1e2ce7db_30 : Rule := ⟨.includeIn "本级信息化建设规划", "市和区人民政府", "公共数字文化建设"⟩
theorem rule_41fc1e2ce7db_30 (e : Evidence) :
    review check_41fc1e2ce7db_30 e = .missing ↔ gap check_41fc1e2ce7db_30 e :=
  gap_iff check_41fc1e2ce7db_30 e
example : tests check_41fc1e2ce7db_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十五条（节选）　市和区人民政府应当将公共文化科技创新纳入本级科技发展专项规划，
纳入或列入事项
-/
def check_41fc1e2ce7db_45 : Rule := ⟨.includeIn "本级科技发展专项规划", "市和区人民政府", "公共文化科技创新"⟩
theorem rule_41fc1e2ce7db_45 (e : Evidence) :
    review check_41fc1e2ce7db_45 e = .missing ↔ gap check_41fc1e2ce7db_45 e :=
  gap_iff check_41fc1e2ce7db_45 e
example : tests check_41fc1e2ce7db_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第四条（节选）　市和区人民政府在组织实施消防规划时，应当将公共消防设施建设纳入政府投资年度计划，
纳入或列入事项
-/
def check_dfe24e93943f_4 : Rule := ⟨.includeIn "政府投资年度计划", "市和区人民政府在组织实施消防规划时，", "公共消防设施建设"⟩
theorem rule_dfe24e93943f_4 (e : Evidence) :
    review check_dfe24e93943f_4 e = .missing ↔ gap check_dfe24e93943f_4 e :=
  gap_iff check_dfe24e93943f_4 e
example : tests check_dfe24e93943f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第四条（节选）　负责养犬管理工作的有关部门应当健全管理制度，
健全或完善事项
-/
def check_47538edad17c_4 : Rule := ⟨.improve, "负责养犬管理工作的有关部门", "管理制度"⟩
theorem rule_47538edad17c_4 (e : Evidence) :
    review check_47538edad17c_4 e = .missing ↔ gap check_47538edad17c_4 e :=
  gap_iff check_47538edad17c_4 e
example : tests check_47538edad17c_4 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第三十四条（节选）　市和区卫生健康、民政、医保等部门应当建立健全促进医养结合发展的工作机制。
建立与健全事项
-/
def check_c1f051990a50_34 : Rule := ⟨.both, "市和区卫生健康、民政、医保等部门", "促进医养结合发展的工作机制"⟩
theorem rule_c1f051990a50_34 (e : Evidence) :
    review check_c1f051990a50_34 e = .missing ↔ gap check_c1f051990a50_34 e :=
  gap_iff check_c1f051990a50_34 e
example : tests check_c1f051990a50_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第四条（节选）　市和有农业的区县人民政府应当将促进农民专业合作社发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d0155772349b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和有农业的区县人民政府", "促进农民专业合作社发展"⟩
theorem rule_d0155772349b_4 (e : Evidence) :
    review check_d0155772349b_4 e = .missing ↔ gap check_d0155772349b_4 e :=
  gap_iff check_d0155772349b_4 e
example : tests check_d0155772349b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十六条（节选）　市和有农业的区县人民政府，应当将农民专业合作社发展专项资金纳入年度财政预算。
纳入或列入事项
-/
def check_d0155772349b_16 : Rule := ⟨.includeIn "年度财政预算", "市和有农业的区县人民政府，", "农民专业合作社发展专项资金"⟩
theorem rule_d0155772349b_16 (e : Evidence) :
    review check_d0155772349b_16 e = .missing ↔ gap check_d0155772349b_16 e :=
  gap_iff check_d0155772349b_16 e
example : tests check_d0155772349b_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十一条（节选）　科技行政管理部门应当将适合农民专业合作社实施的科研和推广项目纳入科技计划支持范围，
纳入或列入事项
-/
def check_d0155772349b_21 : Rule := ⟨.includeIn "科技计划支持范围", "科技行政管理部门", "适合农民专业合作社实施的科研和推广项目"⟩
theorem rule_d0155772349b_21 (e : Evidence) :
    review check_d0155772349b_21 e = .missing ↔ gap check_d0155772349b_21 e :=
  gap_iff check_d0155772349b_21 e
example : tests check_d0155772349b_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十二条（节选）　市有关部门应当将农民专业合作社纳入农村信用体系和信用信息平台，
纳入或列入事项
-/
def check_d0155772349b_22 : Rule := ⟨.includeIn "农村信用体系和信用信息平台", "市有关部门", "农民专业合作社"⟩
theorem rule_d0155772349b_22 (e : Evidence) :
    review check_d0155772349b_22 e = .missing ↔ gap check_d0155772349b_22 e :=
  gap_iff check_d0155772349b_22 e
example : tests check_d0155772349b_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第四条（节选）　市和有农业的区、县人民政府应当将农民教育培训工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_4cf63227d35b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和有农业的区、县人民政府", "农民教育培训工作"⟩
theorem rule_4cf63227d35b_4 (e : Evidence) :
    review check_4cf63227d35b_4 e = .missing ↔ gap check_4cf63227d35b_4 e :=
  gap_iff check_4cf63227d35b_4 e
example : tests check_4cf63227d35b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第七条（节选）　市和有农业的区、县人民政府应当建立农民教育培训工作联席会议制度，
建立或设立事项
-/
def check_4cf63227d35b_7 : Rule := ⟨.establish, "市和有农业的区、县人民政府", "农民教育培训工作联席会议制度"⟩
theorem rule_4cf63227d35b_7 (e : Evidence) :
    review check_4cf63227d35b_7 e = .missing ↔ gap check_4cf63227d35b_7 e :=
  gap_iff check_4cf63227d35b_7 e
example : tests check_4cf63227d35b_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十一条（节选）　本市应当建立和完善农民教育培训工作逐级考核评价机制。
建立与健全事项
-/
def check_4cf63227d35b_11 : Rule := ⟨.both, "本市", "农民教育培训工作逐级考核评价机制"⟩
theorem rule_4cf63227d35b_11 (e : Evidence) :
    review check_4cf63227d35b_11 e = .missing ↔ gap check_4cf63227d35b_11 e :=
  gap_iff check_4cf63227d35b_11 e
example : tests check_4cf63227d35b_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第二十八条（节选）　农产品生产、经营单位应当建立农药使用安全保证制度、农药残留检测制度，
建立或设立事项
-/
def check_adb92337add6_28 : Rule := ⟨.establish, "农产品生产、经营单位", "农药使用安全保证制度、农药残留检测制度"⟩
theorem rule_adb92337add6_28 (e : Evidence) :
    review check_adb92337add6_28 e = .missing ↔ gap check_adb92337add6_28 e :=
  gap_iff check_adb92337add6_28 e
example : tests check_adb92337add6_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第四条（节选）　区人大常委会应当将人大街道工委工作纳入常委会总体工作安排，
纳入或列入事项
-/
def check_ce5d489fbbe3_4 : Rule := ⟨.includeIn "常委会总体工作安排", "区人大常委会", "人大街道工委工作"⟩
theorem rule_ce5d489fbbe3_4 (e : Evidence) :
    review check_ce5d489fbbe3_4 e = .missing ↔ gap check_ce5d489fbbe3_4 e :=
  gap_iff check_ce5d489fbbe3_4 e
example : tests check_ce5d489fbbe3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市医院安全秩序管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2521411b7
原文节选
第九条（节选）　医院应当建立安全秩序管理工作责任制，
建立或设立事项
-/
def check_2fec6f709158_9 : Rule := ⟨.establish, "医院", "安全秩序管理工作责任制"⟩
theorem rule_2fec6f709158_9 (e : Evidence) :
    review check_2fec6f709158_9 e = .missing ↔ gap check_2fec6f709158_9 e :=
  gap_iff check_2fec6f709158_9 e
example : tests check_2fec6f709158_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第六条（节选）　市和区人民政府应当将保护资金列入本级财政预算。
纳入或列入事项
-/
def check_cb0a147a2168_6 : Rule := ⟨.includeIn "本级财政预算", "市和区人民政府", "保护资金"⟩
theorem rule_cb0a147a2168_6 (e : Evidence) :
    review check_cb0a147a2168_6 e = .missing ↔ gap check_cb0a147a2168_6 e :=
  gap_iff check_cb0a147a2168_6 e
example : tests check_cb0a147a2168_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ea09712f1e
原文节选
第三十四条（节选）　市司法行政部门应当将司法鉴定管理信息纳入本市公共法律服务平台，
纳入或列入事项
-/
def check_ee98dc9bc782_34 : Rule := ⟨.includeIn "本市公共法律服务平台", "市司法行政部门", "司法鉴定管理信息"⟩
theorem rule_ee98dc9bc782_34 (e : Evidence) :
    review check_ee98dc9bc782_34 e = .missing ↔ gap check_ee98dc9bc782_34 e :=
  gap_iff check_ee98dc9bc782_34 e
example : tests check_ee98dc9bc782_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十二条（节选）　区人民政府应当将被征地农民纳入相应的养老等社会保障体系。
纳入或列入事项
-/
def check_a4b35057b5bb_42 : Rule := ⟨.includeIn "相应的养老等社会保障体系", "区人民政府", "被征地农民"⟩
theorem rule_a4b35057b5bb_42 (e : Evidence) :
    review check_a4b35057b5bb_42 e = .missing ↔ gap check_a4b35057b5bb_42 e :=
  gap_iff check_a4b35057b5bb_42 e
example : tests check_a4b35057b5bb_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六十二条（节选）　实施土地储备项目应当编制实施方案。
编制文件
-/
def check_a4b35057b5bb_62 : Rule := ⟨.compile, "实施土地储备项目", "实施方案"⟩
theorem rule_a4b35057b5bb_62 (e : Evidence) :
    review check_a4b35057b5bb_62 e = .missing ↔ gap check_a4b35057b5bb_62 e :=
  gap_iff check_a4b35057b5bb_62 e
example : tests check_a4b35057b5bb_62 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第三十九条（节选）　对产出的农产品污染物含量超标，需要实施修复的农用地地块，土壤污染责任人应当编制修复方案，
编制文件
-/
def check_3edf90c2581f_39 : Rule := ⟨.compile, "对产出的农产品污染物含量超标，需要实施修复的农用地地块，土壤污染责任人", "修复方案"⟩
theorem rule_3edf90c2581f_39 (e : Evidence) :
    review check_3edf90c2581f_39 e = .missing ↔ gap check_3edf90c2581f_39 e :=
  gap_iff check_3edf90c2581f_39 e
example : tests check_3edf90c2581f_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第八条（节选）　在地下空间总体规划确定控制的区域内，应当编制控制性详细规划。
编制文件
-/
def check_d03b7849f840_8 : Rule := ⟨.compile, "在地下空间总体规划确定控制的区域内，", "控制性详细规划"⟩
theorem rule_d03b7849f840_8 (e : Evidence) :
    review check_d03b7849f840_8 e = .missing ↔ gap check_d03b7849f840_8 e :=
  gap_iff check_d03b7849f840_8 e
example : tests check_d03b7849f840_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十一条（节选）　本市编制城乡规划，应当编制城市规划、镇规划、乡规划和村庄规划。
编制文件
-/
def check_c2f1437f4504_11 : Rule := ⟨.compile, "本市编制城乡规划，", "城市规划、镇规划、乡规划和村庄规划"⟩
theorem rule_c2f1437f4504_11 (e : Evidence) :
    review check_c2f1437f4504_11 e = .missing ↔ gap check_c2f1437f4504_11 e :=
  gap_iff check_c2f1437f4504_11 e
example : tests check_c2f1437f4504_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第五十一条（节选）　铁路、公路、道路、城市轨道交通、桥梁、河道以及长度大于两千米的各类管线等市政工程建设项目，应当编制市政工程规划方案。
编制文件
-/
def check_c2f1437f4504_51 : Rule := ⟨.compile, "铁路、公路、道路、城市轨道交通、桥梁、河道以及长度大于两千米的各类管线等市政工程建设项目，", "市政工程规划方案"⟩
theorem rule_c2f1437f4504_51 (e : Evidence) :
    review check_c2f1437f4504_51 e = .missing ↔ gap check_c2f1437f4504_51 e :=
  gap_iff check_c2f1437f4504_51 e
example : tests check_c2f1437f4504_51 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市基因和细胞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189aac3d3ef5681
原文节选
第四十四条（节选）　市发展改革、科技、工业和信息化、卫生健康、人力资源和社会保障、药品监管等部门应当将基因和细胞产业发展纳入相关规划，
纳入或列入事项
-/
def check_1b004e01d568_44 : Rule := ⟨.includeIn "相关规划", "市发展改革、科技、工业和信息化、卫生健康、人力资源和社会保障、药品监管等部门", "基因和细胞产业发展"⟩
theorem rule_1b004e01d568_44 (e : Evidence) :
    review check_1b004e01d568_44 e = .missing ↔ gap check_1b004e01d568_44 e :=
  gap_iff check_1b004e01d568_44 e
example : tests check_1b004e01d568_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十六条（节选）　向大气排放污染物的企业事业单位，应当建立大气污染防治和污染物排放管理责任制度，
建立或设立事项
-/
def check_9a0d228dba15_16 : Rule := ⟨.establish, "向大气排放污染物的企业事业单位，", "大气污染防治和污染物排放管理责任制度"⟩
theorem rule_9a0d228dba15_16 (e : Evidence) :
    review check_9a0d228dba15_16 e = .missing ↔ gap check_9a0d228dba15_16 e :=
  gap_iff check_9a0d228dba15_16 e
example : tests check_9a0d228dba15_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十五条（节选）　幼儿园应当建立和完善保育教育管理、卫生保健、安全管理、财务管理、档案管理、与幼儿家长联系等制度。
建立与健全事项
-/
def check_14e681cbdce0_15 : Rule := ⟨.both, "幼儿园", "保育教育管理、卫生保健、安全管理、财务管理、档案管理、与幼儿家长联系等制度"⟩
theorem rule_14e681cbdce0_15 (e : Evidence) :
    review check_14e681cbdce0_15 e = .missing ↔ gap check_14e681cbdce0_15 e :=
  gap_iff check_14e681cbdce0_15 e
example : tests check_14e681cbdce0_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第六条（节选）　学校应当建立健全安全管理制度，
建立与健全事项
-/
def check_3812ede41d41_6 : Rule := ⟨.both, "学校", "安全管理制度"⟩
theorem rule_3812ede41d41_6 (e : Evidence) :
    review check_3812ede41d41_6 e = .missing ↔ gap check_3812ede41d41_6 e :=
  gap_iff check_3812ede41d41_6 e
example : tests check_3812ede41d41_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第八条（节选）　学校应当建立安全管理工作责任制，
建立或设立事项
-/
def check_3812ede41d41_8 : Rule := ⟨.establish, "学校", "安全管理工作责任制"⟩
theorem rule_3812ede41d41_8 (e : Evidence) :
    review check_3812ede41d41_8 e = .missing ↔ gap check_3812ede41d41_8 e :=
  gap_iff check_3812ede41d41_8 e
example : tests check_3812ede41d41_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第九条（节选）　学校应当建立安全保卫制度，
建立或设立事项
-/
def check_3812ede41d41_9 : Rule := ⟨.establish, "学校", "安全保卫制度"⟩
theorem rule_3812ede41d41_9 (e : Evidence) :
    review check_3812ede41d41_9 e = .missing ↔ gap check_3812ede41d41_9 e :=
  gap_iff check_3812ede41d41_9 e
example : tests check_3812ede41d41_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第十四条（节选）　为师生提供餐饮服务的学校，应当建立健全饮食卫生安全管理制度，
建立与健全事项
-/
def check_3812ede41d41_14 : Rule := ⟨.both, "为师生提供餐饮服务的学校，", "饮食卫生安全管理制度"⟩
theorem rule_3812ede41d41_14 (e : Evidence) :
    review check_3812ede41d41_14 e = .missing ↔ gap check_3812ede41d41_14 e :=
  gap_iff check_3812ede41d41_14 e
example : tests check_3812ede41d41_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，应当建立健全全员安全生产责任制和安全生产规章制度，
建立与健全事项
-/
def check_7628bfb9f148_4 : Rule := ⟨.both, "生产经营单位是安全生产的责任主体，", "全员安全生产责任制和安全生产规章制度"⟩
theorem rule_7628bfb9f148_4 (e : Evidence) :
    review check_7628bfb9f148_4 e = .missing ↔ gap check_7628bfb9f148_4 e :=
  gap_iff check_7628bfb9f148_4 e
example : tests check_7628bfb9f148_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四条（节选）　市和区、县人民政府应当建立健全义务教育均衡发展保障机制，
建立与健全事项
-/
def check_a5d0d9d206bc_4 : Rule := ⟨.both, "市和区、县人民政府", "义务教育均衡发展保障机制"⟩
theorem rule_a5d0d9d206bc_4 (e : Evidence) :
    review check_a5d0d9d206bc_4 e = .missing ↔ gap check_a5d0d9d206bc_4 e :=
  gap_iff check_a5d0d9d206bc_4 e
example : tests check_a5d0d9d206bc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第七条（节选）　市和区、县人民政府应当建立实施义务教育目标责任制，
建立或设立事项
-/
def check_a5d0d9d206bc_7 : Rule := ⟨.establish, "市和区、县人民政府", "实施义务教育目标责任制"⟩
theorem rule_a5d0d9d206bc_7 (e : Evidence) :
    review check_a5d0d9d206bc_7 e = .missing ↔ gap check_a5d0d9d206bc_7 e :=
  gap_iff check_a5d0d9d206bc_7 e
example : tests check_a5d0d9d206bc_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十三条（节选）　学校应当建立、健全安全制度和应急机制，
建立与健全事项
-/
def check_a5d0d9d206bc_23 : Rule := ⟨.both, "学校", "安全制度和应急机制"⟩
theorem rule_a5d0d9d206bc_23 (e : Evidence) :
    review check_a5d0d9d206bc_23 e = .missing ↔ gap check_a5d0d9d206bc_23 e :=
  gap_iff check_a5d0d9d206bc_23 e
example : tests check_a5d0d9d206bc_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第四十三条（节选）　市和区、县人民政府应当将义务教育全面纳入财政保障范围，
纳入或列入事项
-/
def check_a5d0d9d206bc_43 : Rule := ⟨.includeIn "财政保障范围", "市和区、县人民政府", "义务教育全面"⟩
theorem rule_a5d0d9d206bc_43 (e : Evidence) :
    review check_a5d0d9d206bc_43 e = .missing ↔ gap check_a5d0d9d206bc_43 e :=
  gap_iff check_a5d0d9d206bc_43 e
example : tests check_a5d0d9d206bc_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第二十七条（节选）　市和区人民政府应当将农业技术推广资金纳入本级财政预算，
纳入或列入事项
-/
def check_dbe5e9489fa4_27 : Rule := ⟨.includeIn "本级财政预算", "市和区人民政府", "农业技术推广资金"⟩
theorem rule_dbe5e9489fa4_27 (e : Evidence) :
    review check_dbe5e9489fa4_27 e = .missing ↔ gap check_dbe5e9489fa4_27 e :=
  gap_iff check_dbe5e9489fa4_27 e
example : tests check_dbe5e9489fa4_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第二十五条（节选）　市和区总工会应当建立健全工会法律服务工作机制，
建立与健全事项
-/
def check_e3ecc4fc9aeb_25 : Rule := ⟨.both, "市和区总工会", "工会法律服务工作机制"⟩
theorem rule_e3ecc4fc9aeb_25 (e : Evidence) :
    review check_e3ecc4fc9aeb_25 e = .missing ↔ gap check_e3ecc4fc9aeb_25 e :=
  gap_iff check_e3ecc4fc9aeb_25 e
example : tests check_e3ecc4fc9aeb_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十六条（节选）　无法避让的，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_7f837aac0764_16 : Rule := ⟨.compile, "无法避让的，生产建设单位", "水土保持方案"⟩
theorem rule_7f837aac0764_16 (e : Evidence) :
    review check_7f837aac0764_16 e = .missing ↔ gap check_7f837aac0764_16 e :=
  gap_iff check_7f837aac0764_16 e
example : tests check_7f837aac0764_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第十二条（节选）　市水利工程建设需要移民的，建设单位应当编制移民安置规划，
编制文件
-/
def check_47bcc89184c6_12 : Rule := ⟨.compile, "市水利工程建设需要移民的，建设单位", "移民安置规划"⟩
theorem rule_47bcc89184c6_12 (e : Evidence) :
    review check_47bcc89184c6_12 e = .missing ↔ gap check_47bcc89184c6_12 e :=
  gap_iff check_47bcc89184c6_12 e
example : tests check_47bcc89184c6_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第十一条（节选）　市农业、林业主管部门应当建立种质资源库，
建立或设立事项
-/
def check_cde4d7109e23_11 : Rule := ⟨.establish, "市农业、林业主管部门", "种质资源库"⟩
theorem rule_cde4d7109e23_11 (e : Evidence) :
    review check_cde4d7109e23_11 e = .missing ↔ gap check_cde4d7109e23_11 e :=
  gap_iff check_cde4d7109e23_11 e
example : tests check_cde4d7109e23_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第四条（节选）　市和区、县、乡、镇人民政府应当将老年事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_cfb3ec064d78_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市和区、县、乡、镇人民政府", "老年事业"⟩
theorem rule_cfb3ec064d78_4 (e : Evidence) :
    review check_cfb3ec064d78_4 e = .missing ↔ gap check_cfb3ec064d78_4 e :=
  gap_iff check_cfb3ec064d78_4 e
example : tests check_cfb3ec064d78_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第六条（节选）　各级人民政府教育行政管理部门应当把敬老、养老教育列入教学内容，
纳入或列入事项
-/
def check_cfb3ec064d78_6 : Rule := ⟨.includeIn "教学内容", "各级人民政府教育行政管理部门", "敬老、养老教育"⟩
theorem rule_cfb3ec064d78_6 (e : Evidence) :
    review check_cfb3ec064d78_6 e = .missing ↔ gap check_cfb3ec064d78_6 e :=
  gap_iff check_cfb3ec064d78_6 e
example : tests check_cfb3ec064d78_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十二条（节选）　市和区、县人民政府应当将老年人文化体育活动纳入群众文化体育活动计划。
纳入或列入事项
-/
def check_cfb3ec064d78_12 : Rule := ⟨.includeIn "群众文化体育活动计划", "市和区、县人民政府", "老年人文化体育活动"⟩
theorem rule_cfb3ec064d78_12 (e : Evidence) :
    review check_cfb3ec064d78_12 e = .missing ↔ gap check_cfb3ec064d78_12 e :=
  gap_iff check_cfb3ec064d78_12 e
example : tests check_cfb3ec064d78_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市客运公共交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4200e0506
原文节选
第十五条（节选）　客运公共交通场站经营管理单位应当健全运营管理制度，
健全或完善事项
-/
def check_1c2db3962bd1_15 : Rule := ⟨.improve, "客运公共交通场站经营管理单位", "运营管理制度"⟩
theorem rule_1c2db3962bd1_15 (e : Evidence) :
    review check_1c2db3962bd1_15 e = .missing ↔ gap check_1c2db3962bd1_15 e :=
  gap_iff check_1c2db3962bd1_15 e
example : tests check_1c2db3962bd1_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市家庭医生签约服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585a095061538
原文节选
第十五条（节选）　基层医疗卫生机构应当完善家庭医生签约服务的管理和考核工作机制。
健全或完善事项
-/
def check_6fb6a990c229_15 : Rule := ⟨.improve, "基层医疗卫生机构", "家庭医生签约服务的管理和考核工作机制"⟩
theorem rule_6fb6a990c229_15 (e : Evidence) :
    review check_6fb6a990c229_15 e = .missing ↔ gap check_6fb6a990c229_15 e :=
  gap_iff check_6fb6a990c229_15 e
example : tests check_6fb6a990c229_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第二十七条（节选）　区和乡镇人民政府、街道办事处应当建立留守未成年人、困境未成年人家庭信息档案，
建立或设立事项
-/
def check_c3fd5a83cc88_27 : Rule := ⟨.establish, "区和乡镇人民政府、街道办事处", "留守未成年人、困境未成年人家庭信息档案"⟩
theorem rule_c3fd5a83cc88_27 (e : Evidence) :
    review check_c3fd5a83cc88_27 e = .missing ↔ gap check_c3fd5a83cc88_27 e :=
  gap_iff check_c3fd5a83cc88_27 e
example : tests check_c3fd5a83cc88_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第二十八条（节选）　学校、幼儿园应当建立健全家庭教育指导服务工作制度，
建立与健全事项
-/
def check_c3fd5a83cc88_28 : Rule := ⟨.both, "学校、幼儿园", "家庭教育指导服务工作制度"⟩
theorem rule_c3fd5a83cc88_28 (e : Evidence) :
    review check_c3fd5a83cc88_28 e = .missing ↔ gap check_c3fd5a83cc88_28 e :=
  gap_iff check_c3fd5a83cc88_28 e
example : tests check_c3fd5a83cc88_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第八条（节选）　各级工会应当设立工会劳动法律监督委员会，
建立或设立事项
-/
def check_6583d99f1c45_8 : Rule := ⟨.establish, "各级工会", "工会劳动法律监督委员会"⟩
theorem rule_6583d99f1c45_8 (e : Evidence) :
    review check_6583d99f1c45_8 e = .missing ↔ gap check_6583d99f1c45_8 e :=
  gap_iff check_6583d99f1c45_8 e
example : tests check_6583d99f1c45_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第六条（节选）　市和区人民政府应当将平安建设工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_28bde0b0a6f8_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区人民政府", "平安建设工作"⟩
theorem rule_28bde0b0a6f8_6 (e : Evidence) :
    review check_28bde0b0a6f8_6 e = .missing ↔ gap check_28bde0b0a6f8_6 e :=
  gap_iff check_28bde0b0a6f8_6 e
example : tests check_28bde0b0a6f8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第七条（节选）　本市各级社会治安综合治理中心是整合社会治理资源、创新社会治理方式的重要工作平台，应当完善运行机制，
健全或完善事项
-/
def check_28bde0b0a6f8_7 : Rule := ⟨.improve, "本市各级社会治安综合治理中心是整合社会治理资源、创新社会治理方式的重要工作平台，", "运行机制"⟩
theorem rule_28bde0b0a6f8_7 (e : Evidence) :
    review check_28bde0b0a6f8_7 e = .missing ↔ gap check_28bde0b0a6f8_7 e :=
  gap_iff check_28bde0b0a6f8_7 e
example : tests check_28bde0b0a6f8_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第九条（节选）　本市各级国家机关应当将平安建设纳入法治宣传教育内容，
纳入或列入事项
-/
def check_28bde0b0a6f8_9 : Rule := ⟨.includeIn "法治宣传教育内容", "本市各级国家机关", "平安建设"⟩
theorem rule_28bde0b0a6f8_9 (e : Evidence) :
    review check_28bde0b0a6f8_9 e = .missing ↔ gap check_28bde0b0a6f8_9 e :=
  gap_iff check_28bde0b0a6f8_9 e
example : tests check_28bde0b0a6f8_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十八条（节选）　国家机关、人民团体、企业事业单位和其他组织应当建立健全单位内部平安建设工作机制，
建立与健全事项
-/
def check_28bde0b0a6f8_38 : Rule := ⟨.both, "国家机关、人民团体、企业事业单位和其他组织", "单位内部平安建设工作机制"⟩
theorem rule_28bde0b0a6f8_38 (e : Evidence) :
    review check_28bde0b0a6f8_38 e = .missing ↔ gap check_28bde0b0a6f8_38 e :=
  gap_iff check_28bde0b0a6f8_38 e
example : tests check_28bde0b0a6f8_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第五条（节选）　市和区人民政府应当设立建筑节能专项资金，
建立或设立事项
-/
def check_733c1a1fa6bb_5 : Rule := ⟨.establish, "市和区人民政府", "建筑节能专项资金"⟩
theorem rule_733c1a1fa6bb_5 (e : Evidence) :
    review check_733c1a1fa6bb_5 e = .missing ↔ gap check_733c1a1fa6bb_5 e :=
  gap_iff check_733c1a1fa6bb_5 e
example : tests check_733c1a1fa6bb_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第五条（节选）　建设、勘察、设计、施工、工程监理以及其他与建设工程施工安全有关的单位，应当建立健全安全生产责任制度和安全生产教育培训制度，
建立与健全事项
-/
def check_a0e88c5e36be_5 : Rule := ⟨.both, "建设、勘察、设计、施工、工程监理以及其他与建设工程施工安全有关的单位，", "安全生产责任制度和安全生产教育培训制度"⟩
theorem rule_a0e88c5e36be_5 (e : Evidence) :
    review check_a0e88c5e36be_5 e = .missing ↔ gap check_a0e88c5e36be_5 e :=
  gap_iff check_a0e88c5e36be_5 e
example : tests check_a0e88c5e36be_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第十二条（节选）　建设工程质量检测单位应当建立检测结果台账，
建立或设立事项
-/
def check_300eb0c46c61_12 : Rule := ⟨.establish, "建设工程质量检测单位", "检测结果台账"⟩
theorem rule_300eb0c46c61_12 (e : Evidence) :
    review check_300eb0c46c61_12 e = .missing ↔ gap check_300eb0c46c61_12 e :=
  gap_iff check_300eb0c46c61_12 e
example : tests check_300eb0c46c61_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第五条（节选）　市、区人民政府应当将志愿服务事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b53dc4842997_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "志愿服务事业"⟩
theorem rule_b53dc4842997_5 (e : Evidence) :
    review check_b53dc4842997_5 e = .missing ↔ gap check_b53dc4842997_5 e :=
  gap_iff check_b53dc4842997_5 e
example : tests check_b53dc4842997_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第八条（节选）　市人民政府应当将天津北方国际航运枢纽建设工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_72f30b0c0fa3_8 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市人民政府", "天津北方国际航运枢纽建设工作"⟩
theorem rule_72f30b0c0fa3_8 (e : Evidence) :
    review check_72f30b0c0fa3_8 e = .missing ↔ gap check_72f30b0c0fa3_8 e :=
  gap_iff check_72f30b0c0fa3_8 e
example : tests check_72f30b0c0fa3_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第二十六条（节选）　市交通运输、应急管理、公安等部门应当建立部门间信息共享、协同监管和应急联动机制，
建立或设立事项
-/
def check_72f30b0c0fa3_26 : Rule := ⟨.establish, "市交通运输、应急管理、公安等部门", "部门间信息共享、协同监管和应急联动机制"⟩
theorem rule_72f30b0c0fa3_26 (e : Evidence) :
    review check_72f30b0c0fa3_26 e = .missing ↔ gap check_72f30b0c0fa3_26 e :=
  gap_iff check_72f30b0c0fa3_26 e
example : tests check_72f30b0c0fa3_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第四条（节选）　市和区、县人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_1168d93fa383_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市和区、县人民政府", "文物保护事业"⟩
theorem rule_1168d93fa383_4 (e : Evidence) :
    review check_1168d93fa383_4 e = .missing ↔ gap check_1168d93fa383_4 e :=
  gap_iff check_1168d93fa383_4 e
example : tests check_1168d93fa383_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第十三条（节选）　文化和旅游部门应当健全旅游资源管理和动态更新机制，
健全或完善事项
-/
def check_5945dc7423fb_13 : Rule := ⟨.improve, "文化和旅游部门", "旅游资源管理和动态更新机制"⟩
theorem rule_5945dc7423fb_13 (e : Evidence) :
    review check_5945dc7423fb_13 e = .missing ↔ gap check_5945dc7423fb_13 e :=
  gap_iff check_5945dc7423fb_13 e
example : tests check_5945dc7423fb_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二十条（节选）　学校、幼儿园应当建立未成年人保护工作制度。
建立或设立事项
-/
def check_e3984df81cb9_20 : Rule := ⟨.establish, "学校、幼儿园", "未成年人保护工作制度"⟩
theorem rule_e3984df81cb9_20 (e : Evidence) :
    review check_e3984df81cb9_20 e = .missing ↔ gap check_e3984df81cb9_20 e :=
  gap_iff check_e3984df81cb9_20 e
example : tests check_e3984df81cb9_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二十六条（节选）　学校、幼儿园应当建立健全校园安全管理制度，
建立与健全事项
-/
def check_e3984df81cb9_26 : Rule := ⟨.both, "学校、幼儿园", "校园安全管理制度"⟩
theorem rule_e3984df81cb9_26 (e : Evidence) :
    review check_e3984df81cb9_26 e = .missing ↔ gap check_e3984df81cb9_26 e :=
  gap_iff check_e3984df81cb9_26 e
example : tests check_e3984df81cb9_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十九条（节选）　市和区人民政府应当将档案信息化纳入信息化发展规划和智慧城市、数字政府建设规划，
纳入或列入事项
-/
def check_a01d2347a516_39 : Rule := ⟨.includeIn "信息化发展规划和智慧城市、数字政府建设规划", "市和区人民政府", "档案信息化"⟩
theorem rule_a01d2347a516_39 (e : Evidence) :
    review check_a01d2347a516_39 e = .missing ↔ gap check_a01d2347a516_39 e :=
  gap_iff check_a01d2347a516_39 e
example : tests check_a01d2347a516_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第四十条（节选）　机关、群团组织、国有企业事业单位应当将档案信息化建设纳入本单位信息化建设规划，
纳入或列入事项
-/
def check_a01d2347a516_40 : Rule := ⟨.includeIn "本单位信息化建设规划", "机关、群团组织、国有企业事业单位", "档案信息化建设"⟩
theorem rule_a01d2347a516_40 (e : Evidence) :
    review check_a01d2347a516_40 e = .missing ↔ gap check_a01d2347a516_40 e :=
  gap_iff check_a01d2347a516_40 e
example : tests check_a01d2347a516_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三条（节选）　市和区、县人民政府应当将残疾人事业纳入国民经济和社会发展规划及其他相关专项规划，
纳入或列入事项
-/
def check_f1feda06fcc4_3 : Rule := ⟨.includeIn "国民经济和社会发展规划及其他相关专项规划", "市和区、县人民政府", "残疾人事业"⟩
theorem rule_f1feda06fcc4_3 (e : Evidence) :
    review check_f1feda06fcc4_3 e = .missing ↔ gap check_f1feda06fcc4_3 e :=
  gap_iff check_f1feda06fcc4_3 e
example : tests check_f1feda06fcc4_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第四条（节选）　市和区、县人民政府应当将残疾人事业经费纳入财政预算，
纳入或列入事项
-/
def check_f1feda06fcc4_4 : Rule := ⟨.includeIn "财政预算", "市和区、县人民政府", "残疾人事业经费"⟩
theorem rule_f1feda06fcc4_4 (e : Evidence) :
    review check_f1feda06fcc4_4 e = .missing ↔ gap check_f1feda06fcc4_4 e :=
  gap_iff check_f1feda06fcc4_4 e
example : tests check_f1feda06fcc4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十四条（节选）　有关医疗卫生机构应当建立新出生缺陷儿童基础健康档案，
建立或设立事项
-/
def check_f1feda06fcc4_14 : Rule := ⟨.establish, "有关医疗卫生机构", "新出生缺陷儿童基础健康档案"⟩
theorem rule_f1feda06fcc4_14 (e : Evidence) :
    review check_f1feda06fcc4_14 e = .missing ↔ gap check_f1feda06fcc4_14 e :=
  gap_iff check_f1feda06fcc4_14 e
example : tests check_f1feda06fcc4_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十条（节选）　市和区、县人民政府应当将特殊教育学校建设和特殊教育经费纳入财政保障范围，
纳入或列入事项
-/
def check_f1feda06fcc4_20 : Rule := ⟨.includeIn "财政保障范围", "市和区、县人民政府", "特殊教育学校建设和特殊教育经费"⟩
theorem rule_f1feda06fcc4_20 (e : Evidence) :
    review check_f1feda06fcc4_20 e = .missing ↔ gap check_f1feda06fcc4_20 e :=
  gap_iff check_f1feda06fcc4_20 e
example : tests check_f1feda06fcc4_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十一条（节选）　教育行政部门、人力资源和社会保障行政部门应当建立民办学校信用资源数据库，
建立或设立事项
-/
def check_34d0618c519f_31 : Rule := ⟨.establish, "教育行政部门、人力资源和社会保障行政部门", "民办学校信用资源数据库"⟩
theorem rule_34d0618c519f_31 (e : Evidence) :
    review check_34d0618c519f_31 e = .missing ↔ gap check_34d0618c519f_31 e :=
  gap_iff check_34d0618c519f_31 e
example : tests check_34d0618c519f_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四条（节选）　市和区人民政府应当将水环境保护工作纳入国民经济和社会发展规划、计划，
纳入或列入事项
-/
def check_6796228f520e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、计划", "市和区人民政府", "水环境保护工作"⟩
theorem rule_6796228f520e_4 (e : Evidence) :
    review check_6796228f520e_4 e = .missing ↔ gap check_6796228f520e_4 e :=
  gap_iff check_6796228f520e_4 e
example : tests check_6796228f520e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二十二条（节选）　有关区人民政府应当编制蓄滞洪区运用预案，
编制文件
-/
def check_1565e1b7abde_22 : Rule := ⟨.compile, "有关区人民政府", "蓄滞洪区运用预案"⟩
theorem rule_1565e1b7abde_22 (e : Evidence) :
    review check_1565e1b7abde_22 e = .missing ↔ gap check_1565e1b7abde_22 e :=
  gap_iff check_1565e1b7abde_22 e
example : tests check_1565e1b7abde_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第七条（节选）　人民法院、人民检察院、公安机关、司法行政部门应当建立健全沟通协调机制，
建立与健全事项
-/
def check_8a4910fa2c92_7 : Rule := ⟨.both, "人民法院、人民检察院、公安机关、司法行政部门", "沟通协调机制"⟩
theorem rule_8a4910fa2c92_7 (e : Evidence) :
    review check_8a4910fa2c92_7 e = .missing ↔ gap check_8a4910fa2c92_7 e :=
  gap_iff check_8a4910fa2c92_7 e
example : tests check_8a4910fa2c92_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第二十四条（节选）　市和区人民政府应当将法治文化阵地建设纳入城乡规划，
纳入或列入事项
-/
def check_aac27703cae1_24 : Rule := ⟨.includeIn "城乡规划", "市和区人民政府", "法治文化阵地建设"⟩
theorem rule_aac27703cae1_24 (e : Evidence) :
    review check_aac27703cae1_24 e = .missing ↔ gap check_aac27703cae1_24 e :=
  gap_iff check_aac27703cae1_24 e
example : tests check_aac27703cae1_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十八条（节选）　规划资源部门应当建立健全应急测绘保障机制，
建立与健全事项
-/
def check_fdd73ddfb5d6_18 : Rule := ⟨.both, "规划资源部门", "应急测绘保障机制"⟩
theorem rule_fdd73ddfb5d6_18 (e : Evidence) :
    review check_fdd73ddfb5d6_18 e = .missing ↔ gap check_fdd73ddfb5d6_18 e :=
  gap_iff check_fdd73ddfb5d6_18 e
example : tests check_fdd73ddfb5d6_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三条（节选）　本市各级人民政府负责本行政区域内的消防工作，应当将消防工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_cc42897975d9_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "本市各级人民政府负责本行政区域内的消防工作，", "消防工作"⟩
theorem rule_cc42897975d9_3 (e : Evidence) :
    review check_cc42897975d9_3 e = .missing ↔ gap check_cc42897975d9_3 e :=
  gap_iff check_cc42897975d9_3 e
example : tests check_cc42897975d9_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四十八条（节选）　乡镇人民政府、街道办事处应当建立健全消防安全日常巡查、联动联治等工作流程，
建立与健全事项
-/
def check_cc42897975d9_48 : Rule := ⟨.both, "乡镇人民政府、街道办事处", "消防安全日常巡查、联动联治等工作流程"⟩
theorem rule_cc42897975d9_48 (e : Evidence) :
    review check_cc42897975d9_48 e = .missing ↔ gap check_cc42897975d9_48 e :=
  gap_iff check_cc42897975d9_48 e
example : tests check_cc42897975d9_48 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第三十七条（节选）　修复重要湿地应当编制湿地修复方案。
编制文件
-/
def check_39ebd596ca3b_37 : Rule := ⟨.compile, "修复重要湿地", "湿地修复方案"⟩
theorem rule_39ebd596ca3b_37 (e : Evidence) :
    review check_39ebd596ca3b_37 e = .missing ↔ gap check_39ebd596ca3b_37 e :=
  gap_iff check_39ebd596ca3b_37 e
example : tests check_39ebd596ca3b_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第三十二条（节选）　燃气单位用户应当建立健全安全管理制度，
建立与健全事项
-/
def check_df29656f29ec_32 : Rule := ⟨.both, "燃气单位用户", "安全管理制度"⟩
theorem rule_df29656f29ec_32 (e : Evidence) :
    review check_df29656f29ec_32 e = .missing ↔ gap check_df29656f29ec_32 e :=
  gap_iff check_df29656f29ec_32 e
example : tests check_df29656f29ec_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第四十六条（节选）　特种设备安全监督管理部门应当制定年度监督检查计划，
制定文件
-/
def check_d171608ee244_46 : Rule := ⟨.formulate, "特种设备安全监督管理部门", "年度监督检查计划"⟩
theorem rule_d171608ee244_46 (e : Evidence) :
    review check_d171608ee244_46 e = .missing ↔ gap check_d171608ee244_46 e :=
  gap_iff check_d171608ee244_46 e
example : tests check_d171608ee244_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十条（节选）　公务员管理部门应当将生态文明建设和生态环境保护法律法规等纳入公务员教育培训内容。
纳入或列入事项
-/
def check_23eba352c589_10 : Rule := ⟨.includeIn "公务员教育培训内容", "公务员管理部门", "生态文明建设和生态环境保护法律法规等"⟩
theorem rule_23eba352c589_10 (e : Evidence) :
    review check_23eba352c589_10 e = .missing ↔ gap check_23eba352c589_10 e :=
  gap_iff check_23eba352c589_10 e
example : tests check_23eba352c589_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十二条（节选）　教育部门应当将生态文明教育纳入学校、幼儿园教育内容，
纳入或列入事项
-/
def check_23eba352c589_12 : Rule := ⟨.includeIn "学校、幼儿园教育内容", "教育部门", "生态文明教育"⟩
theorem rule_23eba352c589_12 (e : Evidence) :
    review check_23eba352c589_12 e = .missing ↔ gap check_23eba352c589_12 e :=
  gap_iff check_23eba352c589_12 e
example : tests check_23eba352c589_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十四条（节选）　市人民政府应当将环境保护目标完成情况纳入对市人民政府负有生态环境保护监督管理职责的部门及其负责人和区人民政府及其负责人的考核评价内容，
纳入或列入事项
-/
def check_bff3b40f8659_24 : Rule := ⟨.includeIn "对市人民政府负有生态环境保护监督管理职责的部门及其负责人和区人民政府及其负责人的考核评价内容", "市人民政府", "环境保护目标完成情况"⟩
theorem rule_bff3b40f8659_24 (e : Evidence) :
    review check_bff3b40f8659_24 e = .missing ↔ gap check_bff3b40f8659_24 e :=
  gap_iff check_bff3b40f8659_24 e
example : tests check_bff3b40f8659_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十八条（节选）　市生态环境主管部门应当建立信息平台，
建立或设立事项
-/
def check_bff3b40f8659_28 : Rule := ⟨.establish, "市生态环境主管部门", "信息平台"⟩
theorem rule_bff3b40f8659_28 (e : Evidence) :
    review check_bff3b40f8659_28 e = .missing ↔ gap check_bff3b40f8659_28 e :=
  gap_iff check_bff3b40f8659_28 e
example : tests check_bff3b40f8659_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第四十六条（节选）　机关、企业事业单位、社会团体以及其他组织，应当将生活垃圾分类知识和履行分类投放义务等内容纳入本系统、本单位对工作人员日常教育和管理的内容，
纳入或列入事项
-/
def check_97e8557f0368_46 : Rule := ⟨.includeIn "本系统、本单位对工作人员日常教育和管理的内容", "机关、企业事业单位、社会团体以及其他组织，", "生活垃圾分类知识和履行分类投放义务等内容"⟩
theorem rule_97e8557f0368_46 (e : Evidence) :
    review check_97e8557f0368_46 e = .missing ↔ gap check_97e8557f0368_46 e :=
  gap_iff check_97e8557f0368_46 e
example : tests check_97e8557f0368_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第五十六条（节选）　本市建立健全厨余垃圾全程监管和执法联动机制，城市管理、市场监管、生态环境等部门应当将厨余垃圾的排放和流向纳入对餐饮服务单位的日常监督管理范围。
纳入或列入事项
-/
def check_97e8557f0368_56 : Rule := ⟨.includeIn "对餐饮服务单位的日常监督管理范围", "本市建立健全厨余垃圾全程监管和执法联动机制，城市管理、市场监管、生态环境等部门", "厨余垃圾的排放和流向"⟩
theorem rule_97e8557f0368_56 (e : Evidence) :
    review check_97e8557f0368_56 e = .missing ↔ gap check_97e8557f0368_56 e :=
  gap_iff check_97e8557f0368_56 e
example : tests check_97e8557f0368_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第六条（节选）　乡、镇人民政府应当将规模化畜禽养殖用地纳入乡、镇土地利用总体规划，
纳入或列入事项
-/
def check_51f6bbf57ecc_6 : Rule := ⟨.includeIn "乡、镇土地利用总体规划", "乡、镇人民政府", "规模化畜禽养殖用地"⟩
theorem rule_51f6bbf57ecc_6 (e : Evidence) :
    review check_51f6bbf57ecc_6 e = .missing ↔ gap check_51f6bbf57ecc_6 e :=
  gap_iff check_51f6bbf57ecc_6 e
example : tests check_51f6bbf57ecc_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第六条（节选）　市和区人民政府应当将矛盾纠纷多元化解工作相关内容纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2aa8d306f41a_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区人民政府", "矛盾纠纷多元化解工作相关内容"⟩
theorem rule_2aa8d306f41a_6 (e : Evidence) :
    review check_2aa8d306f41a_6 e = .missing ↔ gap check_2aa8d306f41a_6 e :=
  gap_iff check_2aa8d306f41a_6 e
example : tests check_2aa8d306f41a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十一条（节选）　市和区人民政府、有关单位应当建立健全重大决策风险评估机制，
建立与健全事项
-/
def check_2aa8d306f41a_21 : Rule := ⟨.both, "市和区人民政府、有关单位", "重大决策风险评估机制"⟩
theorem rule_2aa8d306f41a_21 (e : Evidence) :
    review check_2aa8d306f41a_21 e = .missing ↔ gap check_2aa8d306f41a_21 e :=
  gap_iff check_2aa8d306f41a_21 e
example : tests check_2aa8d306f41a_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十三条（节选）　各级人民政府及有关部门、有关单位应当健全矛盾纠纷排查和预警机制，
健全或完善事项
-/
def check_2aa8d306f41a_23 : Rule := ⟨.improve, "各级人民政府及有关部门、有关单位", "矛盾纠纷排查和预警机制"⟩
theorem rule_2aa8d306f41a_23 (e : Evidence) :
    review check_2aa8d306f41a_23 e = .missing ↔ gap check_2aa8d306f41a_23 e :=
  gap_iff check_2aa8d306f41a_23 e
example : tests check_2aa8d306f41a_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十二条（节选）　公安机关应当建立健全治安案件调解、道路交通事故损害赔偿争议调解等工作机制，
建立与健全事项
-/
def check_2aa8d306f41a_32 : Rule := ⟨.both, "公安机关", "治安案件调解、道路交通事故损害赔偿争议调解等工作机制"⟩
theorem rule_2aa8d306f41a_32 (e : Evidence) :
    review check_2aa8d306f41a_32 e = .missing ↔ gap check_2aa8d306f41a_32 e :=
  gap_iff check_2aa8d306f41a_32 e
example : tests check_2aa8d306f41a_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十八条（节选）　行政机关应当建立健全本机关行政调解工作制度，
建立与健全事项
-/
def check_2aa8d306f41a_38 : Rule := ⟨.both, "行政机关", "本机关行政调解工作制度"⟩
theorem rule_2aa8d306f41a_38 (e : Evidence) :
    review check_2aa8d306f41a_38 e = .missing ↔ gap check_2aa8d306f41a_38 e :=
  gap_iff check_2aa8d306f41a_38 e
example : tests check_2aa8d306f41a_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第九条（节选）　教育部门、学校应当将碳达峰、碳中和知识纳入学校教育内容，
纳入或列入事项
-/
def check_c4127df071bb_9 : Rule := ⟨.includeIn "学校教育内容", "教育部门、学校", "碳达峰、碳中和知识"⟩
theorem rule_c4127df071bb_9 (e : Evidence) :
    review check_c4127df071bb_9 e = .missing ↔ gap check_c4127df071bb_9 e :=
  gap_iff check_c4127df071bb_9 e
example : tests check_c4127df071bb_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十六条（节选）　市和区人民政府应当将突发事件应对工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_17aebc376d83_16 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区人民政府", "突发事件应对工作"⟩
theorem rule_17aebc376d83_16 (e : Evidence) :
    review check_17aebc376d83_16 e = .missing ↔ gap check_17aebc376d83_16 e :=
  gap_iff check_17aebc376d83_16 e
example : tests check_17aebc376d83_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十八条（节选）　市和区人民政府及其有关部门应当建立健全突发事件专家咨询论证制度，
建立与健全事项
-/
def check_17aebc376d83_28 : Rule := ⟨.both, "市和区人民政府及其有关部门", "突发事件专家咨询论证制度"⟩
theorem rule_17aebc376d83_28 (e : Evidence) :
    review check_17aebc376d83_28 e = .missing ↔ gap check_17aebc376d83_28 e :=
  gap_iff check_17aebc376d83_28 e
example : tests check_17aebc376d83_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十条（节选）　各级各类学校应当把应急教育纳入教育教学计划，
纳入或列入事项
-/
def check_17aebc376d83_30 : Rule := ⟨.includeIn "教育教学计划", "各级各类学校", "应急教育"⟩
theorem rule_17aebc376d83_30 (e : Evidence) :
    review check_17aebc376d83_30 e = .missing ↔ gap check_17aebc376d83_30 e :=
  gap_iff check_17aebc376d83_30 e
example : tests check_17aebc376d83_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十九条（节选）　市和区人民政府及其有关部门应当建立健全专业监测和社会监测相结合的突发事件监测制度，
建立与健全事项
-/
def check_17aebc376d83_39 : Rule := ⟨.both, "市和区人民政府及其有关部门", "专业监测和社会监测相结合的突发事件监测制度"⟩
theorem rule_17aebc376d83_39 (e : Evidence) :
    review check_17aebc376d83_39 e = .missing ↔ gap check_17aebc376d83_39 e :=
  gap_iff check_17aebc376d83_39 e
example : tests check_17aebc376d83_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四条（节选）　市和区人民政府是本行政区域红色资源保护与传承工作的责任主体，应当将红色资源保护与传承纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_73ae437a02ae_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区人民政府是本行政区域红色资源保护与传承工作的责任主体，", "红色资源保护与传承"⟩
theorem rule_73ae437a02ae_4 (e : Evidence) :
    review check_73ae437a02ae_4 e = .missing ↔ gap check_73ae437a02ae_4 e :=
  gap_iff check_73ae437a02ae_4 e
example : tests check_73ae437a02ae_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第十八条（节选）　国家机关、社会团体和企业事业组织，应当建立健全统计原始记录和统计资料审核、交接、公布、保密和档案等管理制度。
建立与健全事项
-/
def check_4f213ae6c14b_18 : Rule := ⟨.both, "国家机关、社会团体和企业事业组织，", "统计原始记录和统计资料审核、交接、公布、保密和档案等管理制度"⟩
theorem rule_4f213ae6c14b_18 (e : Evidence) :
    review check_4f213ae6c14b_18 e = .missing ↔ gap check_4f213ae6c14b_18 e :=
  gap_iff check_4f213ae6c14b_18 e
example : tests check_4f213ae6c14b_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第二十九条（节选）　市林业行政主管部门应当制定生态公益林建设技术规程。
制定文件
-/
def check_99faa2112e8c_29 : Rule := ⟨.formulate, "市林业行政主管部门", "生态公益林建设技术规程"⟩
theorem rule_99faa2112e8c_29 (e : Evidence) :
    review check_99faa2112e8c_29 e = .missing ↔ gap check_99faa2112e8c_29 e :=
  gap_iff check_99faa2112e8c_29 e
example : tests check_99faa2112e8c_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第八条（节选）　市和区人民政府应当将职业教育经费列入年度财政预算，
纳入或列入事项
-/
def check_8b2b9d4ca953_8 : Rule := ⟨.includeIn "年度财政预算", "市和区人民政府", "职业教育经费"⟩
theorem rule_8b2b9d4ca953_8 (e : Evidence) :
    review check_8b2b9d4ca953_8 e = .missing ↔ gap check_8b2b9d4ca953_8 e :=
  gap_iff check_8b2b9d4ca953_8 e
example : tests check_8b2b9d4ca953_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第二十一条（节选）　市和区人力资源和社会保障部门应当制定技工学校、职业培训机构管理制度，
制定文件
-/
def check_8b2b9d4ca953_21 : Rule := ⟨.formulate, "市和区人力资源和社会保障部门", "技工学校、职业培训机构管理制度"⟩
theorem rule_8b2b9d4ca953_21 (e : Evidence) :
    review check_8b2b9d4ca953_21 e = .missing ↔ gap check_8b2b9d4ca953_21 e :=
  gap_iff check_8b2b9d4ca953_21 e
example : tests check_8b2b9d4ca953_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第三十七条（节选）　市和区人民政府及其有关部门应当将职业教育教师的培养培训工作纳入教师队伍建设规划，
纳入或列入事项
-/
def check_8b2b9d4ca953_37 : Rule := ⟨.includeIn "教师队伍建设规划", "市和区人民政府及其有关部门", "职业教育教师的培养培训工作"⟩
theorem rule_8b2b9d4ca953_37 (e : Evidence) :
    review check_8b2b9d4ca953_37 e = .missing ↔ gap check_8b2b9d4ca953_37 e :=
  gap_iff check_8b2b9d4ca953_37 e
example : tests check_8b2b9d4ca953_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第十八条（节选）　水资源紧缺时，节水主管部门应当制定节水应急方案，
制定文件
-/
def check_4d01c3ceb63c_18 : Rule := ⟨.formulate, "水资源紧缺时，节水主管部门", "节水应急方案"⟩
theorem rule_4d01c3ceb63c_18 (e : Evidence) :
    review check_4d01c3ceb63c_18 e = .missing ↔ gap check_4d01c3ceb63c_18 e :=
  gap_iff check_4d01c3ceb63c_18 e
example : tests check_4d01c3ceb63c_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十条（节选）　市和区、县人民政府应当建立节能工作联席会议制度，
建立或设立事项
-/
def check_bd5974a5473a_10 : Rule := ⟨.establish, "市和区、县人民政府", "节能工作联席会议制度"⟩
theorem rule_bd5974a5473a_10 (e : Evidence) :
    review check_bd5974a5473a_10 e = .missing ↔ gap check_bd5974a5473a_10 e :=
  gap_iff check_bd5974a5473a_10 e
example : tests check_bd5974a5473a_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第二十六条（节选）　轨道交通运营单位应当建立巡查管理制度，
建立或设立事项
-/
def check_c1d7edb43805_26 : Rule := ⟨.establish, "轨道交通运营单位", "巡查管理制度"⟩
theorem rule_c1d7edb43805_26 (e : Evidence) :
    review check_c1d7edb43805_26 e = .missing ↔ gap check_c1d7edb43805_26 e :=
  gap_iff check_c1d7edb43805_26 e
example : tests check_c1d7edb43805_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十九条（节选）　医保部门和人社部门应当将符合规定的院前医疗急救费用纳入基本医疗保险基金和工伤保险基金支付范围，
纳入或列入事项
-/
def check_846e66bfed8a_29 : Rule := ⟨.includeIn "基本医疗保险基金和工伤保险基金支付范围", "医保部门和人社部门", "符合规定的院前医疗急救费用"⟩
theorem rule_846e66bfed8a_29 (e : Evidence) :
    review check_846e66bfed8a_29 e = .missing ↔ gap check_846e66bfed8a_29 e :=
  gap_iff check_846e66bfed8a_29 e
example : tests check_846e66bfed8a_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十七条（节选）　在预算执行中出现法定预算调整情况的，市、区人民政府应当编制预算调整方案，
编制文件
-/
def check_83d7a4b95db2_27 : Rule := ⟨.compile, "在预算执行中出现法定预算调整情况的，市、区人民政府", "预算调整方案"⟩
theorem rule_83d7a4b95db2_27 (e : Evidence) :
    review check_83d7a4b95db2_27 e = .missing ↔ gap check_83d7a4b95db2_27 e :=
  gap_iff check_83d7a4b95db2_27 e
example : tests check_83d7a4b95db2_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第十七条（节选）　滨海新区应当健全符合高质量发展要求和未来发展方向的改革创新体制机制，
健全或完善事项
-/
def check_3cc4e70e5bb8_17 : Rule := ⟨.improve, "滨海新区", "符合高质量发展要求和未来发展方向的改革创新体制机制"⟩
theorem rule_3cc4e70e5bb8_17 (e : Evidence) :
    review check_3cc4e70e5bb8_17 e = .missing ↔ gap check_3cc4e70e5bb8_17 e :=
  gap_iff check_3cc4e70e5bb8_17 e
example : tests check_3cc4e70e5bb8_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十一条（节选）　滨海新区应当建立健全涉外商事纠纷解决联动机制，
建立与健全事项
-/
def check_3cc4e70e5bb8_41 : Rule := ⟨.both, "滨海新区", "涉外商事纠纷解决联动机制"⟩
theorem rule_3cc4e70e5bb8_41 (e : Evidence) :
    review check_3cc4e70e5bb8_41 e = .missing ↔ gap check_3cc4e70e5bb8_41 e :=
  gap_iff check_3cc4e70e5bb8_41 e
example : tests check_3cc4e70e5bb8_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
