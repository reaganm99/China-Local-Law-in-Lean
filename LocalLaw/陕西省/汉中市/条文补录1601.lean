import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第二十条（节选）　物业服务行业协会应当建立健全行业信用承诺制度，
建立与健全事项
-/
def check_6e1c84881818_20 : Rule := ⟨.both, "物业服务行业协会", "行业信用承诺制度"⟩
theorem rule_6e1c84881818_20 (e : Evidence) :
    review check_6e1c84881818_20 e = .missing ↔ gap check_6e1c84881818_20 e :=
  gap_iff check_6e1c84881818_20 e
example : tests check_6e1c84881818_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十四条（节选）　市、县（区）人民政府应当建立健全物业服务区域内违法行为投诉举报制度，
建立与健全事项
-/
def check_6e1c84881818_44 : Rule := ⟨.both, "市、县（区）人民政府", "物业服务区域内违法行为投诉举报制度"⟩
theorem rule_6e1c84881818_44 (e : Evidence) :
    review check_6e1c84881818_44 e = .missing ↔ gap check_6e1c84881818_44 e :=
  gap_iff check_6e1c84881818_44 e
example : tests check_6e1c84881818_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第十九条（节选）　供水工程的运行管护主体应当建立健全农村供水设施管理、维护、巡查、事故处理等制度，
建立与健全事项
-/
def check_30ee02ec2b22_19 : Rule := ⟨.both, "供水工程的运行管护主体", "农村供水设施管理、维护、巡查、事故处理等制度"⟩
theorem rule_30ee02ec2b22_19 (e : Evidence) :
    review check_30ee02ec2b22_19 e = .missing ↔ gap check_30ee02ec2b22_19 e :=
  gap_iff check_30ee02ec2b22_19 e
example : tests check_30ee02ec2b22_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第二十一条（节选）　县级以上人民政府对列入政府定价目录管理的农村集中式供水工程供水价格，应当建立水价标准调整机制，
建立或设立事项
-/
def check_30ee02ec2b22_21 : Rule := ⟨.establish, "县级以上人民政府对列入政府定价目录管理的农村集中式供水工程供水价格，", "水价标准调整机制"⟩
theorem rule_30ee02ec2b22_21 (e : Evidence) :
    review check_30ee02ec2b22_21 e = .missing ↔ gap check_30ee02ec2b22_21 e :=
  gap_iff check_30ee02ec2b22_21 e
example : tests check_30ee02ec2b22_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第十八条（节选）　本市各级人民政府应当建立散煤管理制度，
建立或设立事项
-/
def check_dec71b6852e1_18 : Rule := ⟨.establish, "本市各级人民政府", "散煤管理制度"⟩
theorem rule_dec71b6852e1_18 (e : Evidence) :
    review check_dec71b6852e1_18 e = .missing ↔ gap check_dec71b6852e1_18 e :=
  gap_iff check_dec71b6852e1_18 e
example : tests check_dec71b6852e1_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第二十条（节选）　利用张骞墓举办大型活动、拍摄电影、电视和其他音像资料的，举办者、拍摄者应当制定符合张骞墓保护管理机构要求的文物和生态环境保护方案。
制定文件
-/
def check_cdf153830a86_20 : Rule := ⟨.formulate, "利用张骞墓举办大型活动、拍摄电影、电视和其他音像资料的，举办者、拍摄者", "符合张骞墓保护管理机构要求的文物和生态环境保护方案"⟩
theorem rule_cdf153830a86_20 (e : Evidence) :
    review check_cdf153830a86_20 e = .missing ↔ gap check_cdf153830a86_20 e :=
  gap_iff check_cdf153830a86_20 e
example : tests check_cdf153830a86_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_a28afd057b94_5 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_a28afd057b94_5 (e : Evidence) :
    review check_a28afd057b94_5 e = .missing ↔ gap check_a28afd057b94_5 e :=
  gap_iff check_a28afd057b94_5 e
example : tests check_a28afd057b94_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913
原文节选
第二十五条（节选）　本市各级人民政府及其有关部门、公共服务机构应当制定文明服务规范，
制定文件
-/
def check_a28afd057b94_25 : Rule := ⟨.formulate, "本市各级人民政府及其有关部门、公共服务机构", "文明服务规范"⟩
theorem rule_a28afd057b94_25 (e : Evidence) :
    review check_a28afd057b94_25 e = .missing ↔ gap check_a28afd057b94_25 e :=
  gap_iff check_a28afd057b94_25 e
example : tests check_a28afd057b94_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第五条（节选）　市、县（区）人民政府应当将汉江流域水质保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_119ab8d99c60_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "汉江流域水质保护工作"⟩
theorem rule_119ab8d99c60_5 (e : Evidence) :
    review check_119ab8d99c60_5 e = .missing ↔ gap check_119ab8d99c60_5 e :=
  gap_iff check_119ab8d99c60_5 e
example : tests check_119ab8d99c60_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第六条（节选）　市、县（区）、镇人民政府、街道办事处应当建立汉江流域水环境保护目标责任制和考核评价制度，
建立或设立事项
-/
def check_119ab8d99c60_6 : Rule := ⟨.establish, "市、县（区）、镇人民政府、街道办事处", "汉江流域水环境保护目标责任制和考核评价制度"⟩
theorem rule_119ab8d99c60_6 (e : Evidence) :
    review check_119ab8d99c60_6 e = .missing ↔ gap check_119ab8d99c60_6 e :=
  gap_iff check_119ab8d99c60_6 e
example : tests check_119ab8d99c60_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立汉江流域漂浮物打捞责任机制。
建立或设立事项
-/
def check_119ab8d99c60_23 : Rule := ⟨.establish, "市、县（区）人民政府", "汉江流域漂浮物打捞责任机制"⟩
theorem rule_119ab8d99c60_23 (e : Evidence) :
    review check_119ab8d99c60_23 e = .missing ↔ gap check_119ab8d99c60_23 e :=
  gap_iff check_119ab8d99c60_23 e
example : tests check_119ab8d99c60_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十五条（节选）　市、县（区）人民政府应当建立完善汉江流域水质监测网络体系，
建立与健全事项
-/
def check_119ab8d99c60_25 : Rule := ⟨.both, "市、县（区）人民政府", "汉江流域水质监测网络体系"⟩
theorem rule_119ab8d99c60_25 (e : Evidence) :
    review check_119ab8d99c60_25 e = .missing ↔ gap check_119ab8d99c60_25 e :=
  gap_iff check_119ab8d99c60_25 e
example : tests check_119ab8d99c60_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十七条（节选）　矿产资源开发企业应当编制矿山地质环境保护与土地复垦方案、生态环境恢复治理方案、水土保持方案，
编制文件
-/
def check_119ab8d99c60_27 : Rule := ⟨.compile, "矿产资源开发企业", "矿山地质环境保护与土地复垦方案、生态环境恢复治理方案、水土保持方案"⟩
theorem rule_119ab8d99c60_27 (e : Evidence) :
    review check_119ab8d99c60_27 e = .missing ↔ gap check_119ab8d99c60_27 e :=
  gap_iff check_119ab8d99c60_27 e
example : tests check_119ab8d99c60_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十八条（节选）　市、县（区）人民政府应当建立城镇污水集中处理设施建设运行和保障机制，
建立或设立事项
-/
def check_119ab8d99c60_28 : Rule := ⟨.establish, "市、县（区）人民政府", "城镇污水集中处理设施建设运行和保障机制"⟩
theorem rule_119ab8d99c60_28 (e : Evidence) :
    review check_119ab8d99c60_28 e = .missing ↔ gap check_119ab8d99c60_28 e :=
  gap_iff check_119ab8d99c60_28 e
example : tests check_119ab8d99c60_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第六条（节选）　电动车销售者应当建立实名制销售台账，
建立或设立事项
-/
def check_9a52990f049d_6 : Rule := ⟨.establish, "电动车销售者", "实名制销售台账"⟩
theorem rule_9a52990f049d_6 (e : Evidence) :
    review check_9a52990f049d_6 e = .missing ↔ gap check_9a52990f049d_6 e :=
  gap_iff check_9a52990f049d_6 e
example : tests check_9a52990f049d_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《汉中市青木川历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57
原文节选
第十九条（节选）　市人民政府、宁强县人民政府应当制定青木川名镇利用实施方案，
制定文件
-/
def check_eba5f5834ae0_19 : Rule := ⟨.formulate, "市人民政府、宁强县人民政府", "青木川名镇利用实施方案"⟩
theorem rule_eba5f5834ae0_19 (e : Evidence) :
    review check_eba5f5834ae0_19 e = .missing ↔ gap check_eba5f5834ae0_19 e :=
  gap_iff check_eba5f5834ae0_19 e
example : tests check_eba5f5834ae0_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
