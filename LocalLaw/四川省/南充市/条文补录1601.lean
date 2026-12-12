import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南充市《四川省嘉陵江流域生态环境保护条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95
原文节选
第三条（节选）　市、县（市、区）人民政府应当将嘉陵江流域生态环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ca9bca9bef45_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "嘉陵江流域生态环境保护工作"⟩
theorem rule_ca9bca9bef45_3 (e : Evidence) :
    review check_ca9bca9bef45_3 e = .missing ↔ gap check_ca9bca9bef45_3 e :=
  gap_iff check_ca9bca9bef45_3 e
example : tests check_ca9bca9bef45_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市传统地方戏剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc
原文节选
第五条（节选）　市、县（市、区）人民政府应当将传统地方戏剧保护工作纳入本级文化发展规划和国土空间规划，
纳入或列入事项
-/
def check_4b4f180cab7f_5 : Rule := ⟨.includeIn "本级文化发展规划和国土空间规划", "市、县（市、区）人民政府", "传统地方戏剧保护工作"⟩
theorem rule_4b4f180cab7f_5 (e : Evidence) :
    review check_4b4f180cab7f_5 e = .missing ↔ gap check_4b4f180cab7f_5 e :=
  gap_iff check_4b4f180cab7f_5 e
example : tests check_4b4f180cab7f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市园林绿化纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_76e0923632b9_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市园林绿化"⟩
theorem rule_76e0923632b9_4 (e : Evidence) :
    review check_76e0923632b9_4 e = .missing ↔ gap check_76e0923632b9_4 e :=
  gap_iff check_76e0923632b9_4 e
example : tests check_76e0923632b9_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五条（节选）　市、市辖区人民政府应当将城市景观风貌保护工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_cff42ec3936d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、市辖区人民政府", "城市景观风貌保护工作"⟩
theorem rule_cff42ec3936d_5 (e : Evidence) :
    review check_cff42ec3936d_5 e = .missing ↔ gap check_cff42ec3936d_5 e :=
  gap_iff check_cff42ec3936d_5 e
example : tests check_cff42ec3936d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第二十八条（节选）　市、市辖区人民政府应当建立山体自然灾害监测制度，
建立或设立事项
-/
def check_cff42ec3936d_28 : Rule := ⟨.establish, "市、市辖区人民政府", "山体自然灾害监测制度"⟩
theorem rule_cff42ec3936d_28 (e : Evidence) :
    review check_cff42ec3936d_28 e = .missing ↔ gap check_cff42ec3936d_28 e :=
  gap_iff check_cff42ec3936d_28 e
example : tests check_cff42ec3936d_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第六条（节选）　市、县（市、区）人民政府应当将城镇环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_421bb1e539e8_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城镇环境卫生事业"⟩
theorem rule_421bb1e539e8_6 (e : Evidence) :
    review check_421bb1e539e8_6 e = .missing ↔ gap check_421bb1e539e8_6 e :=
  gap_iff check_421bb1e539e8_6 e
example : tests check_421bb1e539e8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第三十八条（节选）　集贸市场的开办者、管理者应当建立健全环境卫生制度，
建立与健全事项
-/
def check_421bb1e539e8_38 : Rule := ⟨.both, "集贸市场的开办者、管理者", "环境卫生制度"⟩
theorem rule_421bb1e539e8_38 (e : Evidence) :
    review check_421bb1e539e8_38 e = .missing ↔ gap check_421bb1e539e8_38 e :=
  gap_iff check_421bb1e539e8_38 e
example : tests check_421bb1e539e8_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03
原文节选
第十七条（节选）　市、县（市、区）精神文明建设指导机构应当建立文明行为促进工作责任落实机制，
建立或设立事项
-/
def check_8d200477b451_17 : Rule := ⟨.establish, "市、县（市、区）精神文明建设指导机构", "文明行为促进工作责任落实机制"⟩
theorem rule_8d200477b451_17 (e : Evidence) :
    review check_8d200477b451_17 e = .missing ↔ gap check_8d200477b451_17 e :=
  gap_iff check_8d200477b451_17 e
example : tests check_8d200477b451_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市朱德纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89
原文节选
第四条（节选）　南充市、仪陇县人民政府应当将朱德纪念地保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2e0867b974c7_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "南充市、仪陇县人民政府", "朱德纪念地保护工作"⟩
theorem rule_2e0867b974c7_4 (e : Evidence) :
    review check_2e0867b974c7_4 e = .missing ↔ gap check_2e0867b974c7_4 e :=
  gap_iff check_2e0867b974c7_4 e
example : tests check_2e0867b974c7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第四条（节选）　市、县（市、区）人民政府是海绵城市建设管理的责任主体，应当将海绵城市建设纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_5e3af66f11c0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府是海绵城市建设管理的责任主体，", "海绵城市建设"⟩
theorem rule_5e3af66f11c0_4 (e : Evidence) :
    review check_5e3af66f11c0_4 e = .missing ↔ gap check_5e3af66f11c0_4 e :=
  gap_iff check_5e3af66f11c0_4 e
example : tests check_5e3af66f11c0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第六条（节选）　市、县（市、区）人民政府应当设立海绵城市建设专家委员会，
建立或设立事项
-/
def check_5e3af66f11c0_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "海绵城市建设专家委员会"⟩
theorem rule_5e3af66f11c0_6 (e : Evidence) :
    review check_5e3af66f11c0_6 e = .missing ↔ gap check_5e3af66f11c0_6 e :=
  gap_iff check_5e3af66f11c0_6 e
example : tests check_5e3af66f11c0_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将政府投资的海绵城市相关建设管理资金纳入同级预算。
纳入或列入事项
-/
def check_5e3af66f11c0_29 : Rule := ⟨.includeIn "同级预算", "市、县（市、区）人民政府", "政府投资的海绵城市相关建设管理资金"⟩
theorem rule_5e3af66f11c0_29 (e : Evidence) :
    review check_5e3af66f11c0_29 e = .missing ↔ gap check_5e3af66f11c0_29 e :=
  gap_iff check_5e3af66f11c0_29 e
example : tests check_5e3af66f11c0_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当建立健全海绵城市建设管理、海绵设施运行维护评估考核制度，
建立与健全事项
-/
def check_5e3af66f11c0_32 : Rule := ⟨.both, "市、县（市、区）人民政府", "海绵城市建设管理、海绵设施运行维护评估考核制度"⟩
theorem rule_5e3af66f11c0_32 (e : Evidence) :
    review check_5e3af66f11c0_32 e = .missing ↔ gap check_5e3af66f11c0_32 e :=
  gap_iff check_5e3af66f11c0_32 e
example : tests check_5e3af66f11c0_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三十九条（节选）　县（市、区）人民政府应当建立健全物业管理违法行为投诉、举报处理制度，
建立与健全事项
-/
def check_9f4dbcbcf9e2_39 : Rule := ⟨.both, "县（市、区）人民政府", "物业管理违法行为投诉、举报处理制度"⟩
theorem rule_9f4dbcbcf9e2_39 (e : Evidence) :
    review check_9f4dbcbcf9e2_39 e = .missing ↔ gap check_9f4dbcbcf9e2_39 e :=
  gap_iff check_9f4dbcbcf9e2_39 e
example : tests check_9f4dbcbcf9e2_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第二十九条（节选）　学校、幼儿园等应当将生活垃圾分类知识纳入教育内容，
纳入或列入事项
-/
def check_5c8363c90964_29 : Rule := ⟨.includeIn "教育内容", "学校、幼儿园等", "生活垃圾分类知识"⟩
theorem rule_5c8363c90964_29 (e : Evidence) :
    review check_5c8363c90964_29 e = .missing ↔ gap check_5c8363c90964_29 e :=
  gap_iff check_5c8363c90964_29 e
example : tests check_5c8363c90964_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第三十七条（节选）　市、县（市、区）精神文明建设工作机构应当将红色资源保护传承情况纳入精神文明建设考核评价体系，
纳入或列入事项
-/
def check_fc50e20508c1_37 : Rule := ⟨.includeIn "精神文明建设考核评价体系", "市、县（市、区）精神文明建设工作机构", "红色资源保护传承情况"⟩
theorem rule_fc50e20508c1_37 (e : Evidence) :
    review check_fc50e20508c1_37 e = .missing ↔ gap check_fc50e20508c1_37 e :=
  gap_iff check_fc50e20508c1_37 e
example : tests check_fc50e20508c1_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
