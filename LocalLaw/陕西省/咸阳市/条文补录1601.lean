import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十三条（节选）　市、库区周边县（市）人民政府应当将反映泾河流域地方特色、体现泾河流域文化精神、适宜普及推广的音乐、舞蹈、戏剧、体育等纳入公共文化服务目录，
纳入或列入事项
-/
def check_02bd70752234_23 : Rule := ⟨.includeIn "公共文化服务目录", "市、库区周边县（市）人民政府", "反映泾河流域地方特色、体现泾河流域文化精神、适宜普及推广的音乐、舞蹈、戏剧、体育等"⟩
theorem rule_02bd70752234_23 (e : Evidence) :
    review check_02bd70752234_23 e = .missing ↔ gap check_02bd70752234_23 e :=
  gap_iff check_02bd70752234_23 e
example : tests check_02bd70752234_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第二十八条（节选）　市、库区周边县（市）人民政府应当建立覆盖库区周边区域的智能化监测网络，
建立或设立事项
-/
def check_02bd70752234_28 : Rule := ⟨.establish, "市、库区周边县（市）人民政府", "覆盖库区周边区域的智能化监测网络"⟩
theorem rule_02bd70752234_28 (e : Evidence) :
    review check_02bd70752234_28 e = .missing ↔ gap check_02bd70752234_28 e :=
  gap_iff check_02bd70752234_28 e
example : tests check_02bd70752234_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立校园周边交通影响评价机制，
建立或设立事项
-/
def check_c9327c69fa52_20 : Rule := ⟨.establish, "市、县（市、区）人民政府", "校园周边交通影响评价机制"⟩
theorem rule_c9327c69fa52_20 (e : Evidence) :
    review check_c9327c69fa52_20 e = .missing ↔ gap check_c9327c69fa52_20 e :=
  gap_iff check_c9327c69fa52_20 e
example : tests check_c9327c69fa52_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十七条（节选）　备案审查机构应当建立健全备案审查工作协作机制，
建立与健全事项
-/
def check_3d27038124b3_27 : Rule := ⟨.both, "备案审查机构", "备案审查工作协作机制"⟩
theorem rule_3d27038124b3_27 (e : Evidence) :
    review check_3d27038124b3_27 e = .missing ↔ gap check_3d27038124b3_27 e :=
  gap_iff check_3d27038124b3_27 e
example : tests check_3d27038124b3_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立健全优化营商环境工作激励机制，
建立与健全事项
-/
def check_5ba6611f49a4_5 : Rule := ⟨.both, "市、县（市、区）人民政府", "优化营商环境工作激励机制"⟩
theorem rule_5ba6611f49a4_5 (e : Evidence) :
    review check_5ba6611f49a4_5 e = .missing ↔ gap check_5ba6611f49a4_5 e :=
  gap_iff check_5ba6611f49a4_5 e
example : tests check_5ba6611f49a4_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当健全一次性告知、首问责任、限时办结、容缺受理、告知承诺等制度，
健全或完善事项
-/
def check_5ba6611f49a4_26 : Rule := ⟨.improve, "市、县（市、区）人民政府", "一次性告知、首问责任、限时办结、容缺受理、告知承诺等制度"⟩
theorem rule_5ba6611f49a4_26 (e : Evidence) :
    review check_5ba6611f49a4_26 e = .missing ↔ gap check_5ba6611f49a4_26 e :=
  gap_iff check_5ba6611f49a4_26 e
example : tests check_5ba6611f49a4_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第三十一条（节选）　财政部门和相关工作部门，应当完善财政资金直达机制，
健全或完善事项
-/
def check_5ba6611f49a4_31 : Rule := ⟨.improve, "财政部门和相关工作部门，", "财政资金直达机制"⟩
theorem rule_5ba6611f49a4_31 (e : Evidence) :
    review check_5ba6611f49a4_31 e = .missing ↔ gap check_5ba6611f49a4_31 e :=
  gap_iff check_5ba6611f49a4_31 e
example : tests check_5ba6611f49a4_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十二条（节选）　市、县（市、区）人民政府有关部门应当建立信用分级分类管理制度，
建立或设立事项
-/
def check_5ba6611f49a4_42 : Rule := ⟨.establish, "市、县（市、区）人民政府有关部门", "信用分级分类管理制度"⟩
theorem rule_5ba6611f49a4_42 (e : Evidence) :
    review check_5ba6611f49a4_42 e = .missing ↔ gap check_5ba6611f49a4_42 e :=
  gap_iff check_5ba6611f49a4_42 e
example : tests check_5ba6611f49a4_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第五十二条（节选）　市、县（市、区）人民政府应当建立普惠均等、便捷高效、智能精准的公共法律服务体系，
建立或设立事项
-/
def check_5ba6611f49a4_52 : Rule := ⟨.establish, "市、县（市、区）人民政府", "普惠均等、便捷高效、智能精准的公共法律服务体系"⟩
theorem rule_5ba6611f49a4_52 (e : Evidence) :
    review check_5ba6611f49a4_52 e = .missing ↔ gap check_5ba6611f49a4_52 e :=
  gap_iff check_5ba6611f49a4_52 e
example : tests check_5ba6611f49a4_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第七条（节选）　市、县（市、区）人民政府及其科学技术主管部门应当建立有利于促进科技成果转化的绩效考核评价和督查检查制度，
建立或设立事项
-/
def check_736701d5a470_7 : Rule := ⟨.establish, "市、县（市、区）人民政府及其科学技术主管部门", "有利于促进科技成果转化的绩效考核评价和督查检查制度"⟩
theorem rule_736701d5a470_7 (e : Evidence) :
    review check_736701d5a470_7 e = .missing ↔ gap check_736701d5a470_7 e :=
  gap_iff check_736701d5a470_7 e
example : tests check_736701d5a470_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立科技咨询机制，
建立或设立事项
-/
def check_736701d5a470_14 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科技咨询机制"⟩
theorem rule_736701d5a470_14 (e : Evidence) :
    review check_736701d5a470_14 e = .missing ↔ gap check_736701d5a470_14 e :=
  gap_iff check_736701d5a470_14 e
example : tests check_736701d5a470_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当建立新型研究开发机构的认定、支持、奖励等制度，
建立或设立事项
-/
def check_736701d5a470_22 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "新型研究开发机构的认定、支持、奖励等制度"⟩
theorem rule_736701d5a470_22 (e : Evidence) :
    review check_736701d5a470_22 e = .missing ↔ gap check_736701d5a470_22 e :=
  gap_iff check_736701d5a470_22 e
example : tests check_736701d5a470_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立科技成果转化服务体系，
建立或设立事项
-/
def check_736701d5a470_27 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科技成果转化服务体系"⟩
theorem rule_736701d5a470_27 (e : Evidence) :
    review check_736701d5a470_27 e = .missing ↔ gap check_736701d5a470_27 e :=
  gap_iff check_736701d5a470_27 e
example : tests check_736701d5a470_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十条（节选）　市、县（市、区）人民政府及其有关部门应当完善科技人才服务和管理体系，
健全或完善事项
-/
def check_736701d5a470_40 : Rule := ⟨.improve, "市、县（市、区）人民政府及其有关部门", "科技人才服务和管理体系"⟩
theorem rule_736701d5a470_40 (e : Evidence) :
    review check_736701d5a470_40 e = .missing ↔ gap check_736701d5a470_40 e :=
  gap_iff check_736701d5a470_40 e
example : tests check_736701d5a470_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十一条（节选）　利用财政资金设立的研究开发机构、高等院校应当建立符合科技成果转化工作特点的岗位管理、人员选聘、职称评审和考核评价制度，
建立或设立事项
-/
def check_736701d5a470_41 : Rule := ⟨.establish, "利用财政资金设立的研究开发机构、高等院校", "符合科技成果转化工作特点的岗位管理、人员选聘、职称评审和考核评价制度"⟩
theorem rule_736701d5a470_41 (e : Evidence) :
    review check_736701d5a470_41 e = .missing ↔ gap check_736701d5a470_41 e :=
  gap_iff check_736701d5a470_41 e
example : tests check_736701d5a470_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_56768805f4ca_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_56768805f4ca_4 (e : Evidence) :
    review check_56768805f4ca_4 e = .missing ↔ gap check_56768805f4ca_4 e :=
  gap_iff check_56768805f4ca_4 e
example : tests check_56768805f4ca_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立大气环境质量目标责任考核评价制度，
建立或设立事项
-/
def check_56768805f4ca_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "大气环境质量目标责任考核评价制度"⟩
theorem rule_56768805f4ca_6 (e : Evidence) :
    review check_56768805f4ca_6 e = .missing ↔ gap check_56768805f4ca_6 e :=
  gap_iff check_56768805f4ca_6 e
example : tests check_56768805f4ca_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当制定推广使用清洁能源车辆计划，
制定文件
-/
def check_56768805f4ca_31 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "推广使用清洁能源车辆计划"⟩
theorem rule_56768805f4ca_31 (e : Evidence) :
    review check_56768805f4ca_31 e = .missing ↔ gap check_56768805f4ca_31 e :=
  gap_iff check_56768805f4ca_31 e
example : tests check_56768805f4ca_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立生态环境主管部门检测取证、公安机关交通管理部门实施处罚、交通运输主管部门监督维修的机动车排放污染防治联动执法和信息数据共享机制。
建立或设立事项
-/
def check_56768805f4ca_32 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生态环境主管部门检测取证、公安机关交通管理部门实施处罚、交通运输主管部门监督维修的机动车排放污染防治联动执法和信息数据共享机制"⟩
theorem rule_56768805f4ca_32 (e : Evidence) :
    review check_56768805f4ca_32 e = .missing ↔ gap check_56768805f4ca_32 e :=
  gap_iff check_56768805f4ca_32 e
example : tests check_56768805f4ca_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三十五条（节选）　市、县（市、区）生态环境、住房和城乡建设、城市管理执法、市场监督管理、应急管理、交通运输、自然资源、林业、水利等主管部门和农机管理机构应当建立非道路移动机械管理档案以及相应的行业管理制度，
建立或设立事项
-/
def check_56768805f4ca_35 : Rule := ⟨.establish, "市、县（市、区）生态环境、住房和城乡建设、城市管理执法、市场监督管理、应急管理、交通运输、自然资源、林业、水利等主管部门和农机管理机构", "非道路移动机械管理档案以及相应的行业管理制度"⟩
theorem rule_56768805f4ca_35 (e : Evidence) :
    review check_56768805f4ca_35 e = .missing ↔ gap check_56768805f4ca_35 e :=
  gap_iff check_56768805f4ca_35 e
example : tests check_56768805f4ca_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第四十七条（节选）　市、县（市、区）人民政府农业农村主管部门应当制定农业面源污染防治计划和措施，
制定文件
-/
def check_56768805f4ca_47 : Rule := ⟨.formulate, "市、县（市、区）人民政府农业农村主管部门", "农业面源污染防治计划和措施"⟩
theorem rule_56768805f4ca_47 (e : Evidence) :
    review check_56768805f4ca_47 e = .missing ↔ gap check_56768805f4ca_47 e :=
  gap_iff check_56768805f4ca_47 e
example : tests check_56768805f4ca_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第四条（节选）　彬州市人民政府应当将大佛寺石窟保护管理所需经费列入本级预算，
纳入或列入事项
-/
def check_09534db470f8_4 : Rule := ⟨.includeIn "本级预算", "彬州市人民政府", "大佛寺石窟保护管理所需经费"⟩
theorem rule_09534db470f8_4 (e : Evidence) :
    review check_09534db470f8_4 e = .missing ↔ gap check_09534db470f8_4 e :=
  gap_iff check_09534db470f8_4 e
example : tests check_09534db470f8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市彬州大佛寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e531dc40db1
原文节选
第十七条（节选）　大佛寺石窟保护管理机构应当建立智能监测体系，
建立或设立事项
-/
def check_09534db470f8_17 : Rule := ⟨.establish, "大佛寺石窟保护管理机构", "智能监测体系"⟩
theorem rule_09534db470f8_17 (e : Evidence) :
    review check_09534db470f8_17 e = .missing ↔ gap check_09534db470f8_17 e :=
  gap_iff check_09534db470f8_17 e
example : tests check_09534db470f8_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立健全生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类体系，
建立与健全事项
-/
def check_ae5fe15a34b6_6 : Rule := ⟨.both, "市、县（市、区）人民政府", "生活垃圾分类投放、分类收集、分类运输、分类处理的全程分类体系"⟩
theorem rule_ae5fe15a34b6_6 (e : Evidence) :
    review check_ae5fe15a34b6_6 e = .missing ↔ gap check_ae5fe15a34b6_6 e :=
  gap_iff check_ae5fe15a34b6_6 e
example : tests check_ae5fe15a34b6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制。
建立或设立事项
-/
def check_ae5fe15a34b6_26 : Rule := ⟨.establish, "市、县（市、区）人民政府", "涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制"⟩
theorem rule_ae5fe15a34b6_26 (e : Evidence) :
    review check_ae5fe15a34b6_26 e = .missing ↔ gap check_ae5fe15a34b6_26 e :=
  gap_iff check_ae5fe15a34b6_26 e
example : tests check_ae5fe15a34b6_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立传承工作补助制度，
建立或设立事项
-/
def check_f014826b5d4c_5 : Rule := ⟨.establish, "市、县（市、区）人民政府", "传承工作补助制度"⟩
theorem rule_f014826b5d4c_5 (e : Evidence) :
    review check_f014826b5d4c_5 e = .missing ↔ gap check_f014826b5d4c_5 e :=
  gap_iff check_f014826b5d4c_5 e
example : tests check_f014826b5d4c_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第十八条（节选）　市、县（市、区）人民政府应当将非物质文化遗产法律法规的宣传教育纳入普法规划和年度普法计划，
纳入或列入事项
-/
def check_f014826b5d4c_18 : Rule := ⟨.includeIn "普法规划和年度普法计划", "市、县（市、区）人民政府", "非物质文化遗产法律法规的宣传教育"⟩
theorem rule_f014826b5d4c_18 (e : Evidence) :
    review check_f014826b5d4c_18 e = .missing ↔ gap check_f014826b5d4c_18 e :=
  gap_iff check_f014826b5d4c_18 e
example : tests check_f014826b5d4c_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
