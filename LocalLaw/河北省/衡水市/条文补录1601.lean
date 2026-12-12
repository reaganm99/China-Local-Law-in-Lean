import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四条（节选）　市、县级人民政府应当建立养老服务联席会议制度，
建立或设立事项
-/
def check_43f60a68e5f4_4 : Rule := ⟨.establish, "市、县级人民政府", "养老服务联席会议制度"⟩
theorem rule_43f60a68e5f4_4 (e : Evidence) :
    review check_43f60a68e5f4_4 e = .missing ↔ gap check_43f60a68e5f4_4 e :=
  gap_iff check_43f60a68e5f4_4 e
example : tests check_43f60a68e5f4_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第九条（节选）　市、县级人民政府应当将养老服务设施建设用地纳入国土空间总体规划，
纳入或列入事项
-/
def check_43f60a68e5f4_9 : Rule := ⟨.includeIn "国土空间总体规划", "市、县级人民政府", "养老服务设施建设用地"⟩
theorem rule_43f60a68e5f4_9 (e : Evidence) :
    review check_43f60a68e5f4_9 e = .missing ↔ gap check_43f60a68e5f4_9 e :=
  gap_iff check_43f60a68e5f4_9 e
example : tests check_43f60a68e5f4_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十四条（节选）　市、县级人民政府应当完善养老服务综合监管制度，
健全或完善事项
-/
def check_43f60a68e5f4_44 : Rule := ⟨.improve, "市、县级人民政府", "养老服务综合监管制度"⟩
theorem rule_43f60a68e5f4_44 (e : Evidence) :
    review check_43f60a68e5f4_44 e = .missing ↔ gap check_43f60a68e5f4_44 e :=
  gap_iff check_43f60a68e5f4_44 e
example : tests check_43f60a68e5f4_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第四十六条（节选）　民政、卫生健康等有关部门应当建立养老服务举报投诉制度，
建立或设立事项
-/
def check_43f60a68e5f4_46 : Rule := ⟨.establish, "民政、卫生健康等有关部门", "养老服务举报投诉制度"⟩
theorem rule_43f60a68e5f4_46 (e : Evidence) :
    review check_43f60a68e5f4_46 e = .missing ↔ gap check_43f60a68e5f4_46 e :=
  gap_iff check_43f60a68e5f4_46 e
example : tests check_43f60a68e5f4_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第四十条（节选）　市、县级人民政府水行政、生态环境等主管部门应当建立从事地下水节约、保护、利用活动的单位和个人的诚信档案，
建立或设立事项
-/
def check_c03a27a1bde6_40 : Rule := ⟨.establish, "市、县级人民政府水行政、生态环境等主管部门", "从事地下水节约、保护、利用活动的单位和个人的诚信档案"⟩
theorem rule_c03a27a1bde6_40 (e : Evidence) :
    review check_c03a27a1bde6_40 e = .missing ↔ gap check_c03a27a1bde6_40 e :=
  gap_iff check_c03a27a1bde6_40 e
example : tests check_c03a27a1bde6_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_08883c70dd4b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市供水事业"⟩
theorem rule_08883c70dd4b_4 (e : Evidence) :
    review check_08883c70dd4b_4 e = .missing ↔ gap check_08883c70dd4b_4 e :=
  gap_iff check_08883c70dd4b_4 e
example : tests check_08883c70dd4b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第六条（节选）　市、县（市、区）人民政府城市供水行政主管部门应当建立城市供水应急管理制度，
建立或设立事项
-/
def check_08883c70dd4b_6 : Rule := ⟨.establish, "市、县（市、区）人民政府城市供水行政主管部门", "城市供水应急管理制度"⟩
theorem rule_08883c70dd4b_6 (e : Evidence) :
    review check_08883c70dd4b_6 e = .missing ↔ gap check_08883c70dd4b_6 e :=
  gap_iff check_08883c70dd4b_6 e
example : tests check_08883c70dd4b_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第四条（节选）　市、县级人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9eefe054f758_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "大气污染防治工作"⟩
theorem rule_9eefe054f758_4 (e : Evidence) :
    review check_9eefe054f758_4 e = .missing ↔ gap check_9eefe054f758_4 e :=
  gap_iff check_9eefe054f758_4 e
example : tests check_9eefe054f758_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第三条（节选）　市、县（市、区）人民政府应当将快递业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_fcc82348d1ae_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "快递业发展"⟩
theorem rule_fcc82348d1ae_3 (e : Evidence) :
    review check_fcc82348d1ae_3 e = .missing ↔ gap check_fcc82348d1ae_3 e :=
  gap_iff check_fcc82348d1ae_3 e
example : tests check_fcc82348d1ae_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十六条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设委员会及其办事机构，应当建立健全文明行为促进与保障工作长效机制，
建立与健全事项
-/
def check_a072fd6734b9_26 : Rule := ⟨.both, "市、县（市、区）人民政府及有关部门、精神文明建设委员会及其办事机构，", "文明行为促进与保障工作长效机制"⟩
theorem rule_a072fd6734b9_26 (e : Evidence) :
    review check_a072fd6734b9_26 e = .missing ↔ gap check_a072fd6734b9_26 e :=
  gap_iff check_a072fd6734b9_26 e
example : tests check_a072fd6734b9_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十七条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设委员会及其办事机构，应当建立健全表彰奖励制度，
建立与健全事项
-/
def check_a072fd6734b9_27 : Rule := ⟨.both, "市、县（市、区）人民政府及有关部门、精神文明建设委员会及其办事机构，", "表彰奖励制度"⟩
theorem rule_a072fd6734b9_27 (e : Evidence) :
    review check_a072fd6734b9_27 e = .missing ↔ gap check_a072fd6734b9_27 e :=
  gap_iff check_a072fd6734b9_27 e
example : tests check_a072fd6734b9_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第六条（节选）　市、县（市、区）人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_ccd1e62d2979_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（市、区）人民政府", "文物保护事业"⟩
theorem rule_ccd1e62d2979_6 (e : Evidence) :
    review check_ccd1e62d2979_6 e = .missing ↔ gap check_ccd1e62d2979_6 e :=
  gap_iff check_ccd1e62d2979_6 e
example : tests check_ccd1e62d2979_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十条（节选）　市、县（市、区）人民政府应当将本行政区域内的不可移动文物纳入保护名录，
纳入或列入事项
-/
def check_ccd1e62d2979_10 : Rule := ⟨.includeIn "保护名录", "市、县（市、区）人民政府", "本行政区域内的不可移动文物"⟩
theorem rule_ccd1e62d2979_10 (e : Evidence) :
    review check_ccd1e62d2979_10 e = .missing ↔ gap check_ccd1e62d2979_10 e :=
  gap_iff check_ccd1e62d2979_10 e
example : tests check_ccd1e62d2979_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第四条（节选）　市、县级人民政府应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a9f786702985_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "海绵城市建设"⟩
theorem rule_a9f786702985_4 (e : Evidence) :
    review check_a9f786702985_4 e = .missing ↔ gap check_a9f786702985_4 e :=
  gap_iff check_a9f786702985_4 e
example : tests check_a9f786702985_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第二十三条（节选）　市、县级人民政府应当建立海绵城市建设管理工作通报制度，
建立或设立事项
-/
def check_a9f786702985_23 : Rule := ⟨.establish, "市、县级人民政府", "海绵城市建设管理工作通报制度"⟩
theorem rule_a9f786702985_23 (e : Evidence) :
    review check_a9f786702985_23 e = .missing ↔ gap check_a9f786702985_23 e :=
  gap_iff check_a9f786702985_23 e
example : tests check_a9f786702985_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第十九条（节选）　市、县级爱卫会应当建立健全病媒生物预防控制工作机制，
建立与健全事项
-/
def check_2373aea15ba2_19 : Rule := ⟨.both, "市、县级爱卫会", "病媒生物预防控制工作机制"⟩
theorem rule_2373aea15ba2_19 (e : Evidence) :
    review check_2373aea15ba2_19 e = .missing ↔ gap check_2373aea15ba2_19 e :=
  gap_iff check_2373aea15ba2_19 e
example : tests check_2373aea15ba2_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第三条（节选）　市、县（市、区）人民政府应当将物业管理纳入现代服务业发展规划和社区治理体系，
纳入或列入事项
-/
def check_56d1cfab6dd6_3 : Rule := ⟨.includeIn "现代服务业发展规划和社区治理体系", "市、县（市、区）人民政府", "物业管理"⟩
theorem rule_56d1cfab6dd6_3 (e : Evidence) :
    review check_56d1cfab6dd6_3 e = .missing ↔ gap check_56d1cfab6dd6_3 e :=
  gap_iff check_56d1cfab6dd6_3 e
example : tests check_56d1cfab6dd6_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和其他组织应当将生态环境教育纳入年度工作计划，
纳入或列入事项
-/
def check_64c2593cbcf4_8 : Rule := ⟨.includeIn "年度工作计划", "国家机关、社会团体、企业事业单位和其他组织", "生态环境教育"⟩
theorem rule_64c2593cbcf4_8 (e : Evidence) :
    review check_64c2593cbcf4_8 e = .missing ↔ gap check_64c2593cbcf4_8 e :=
  gap_iff check_64c2593cbcf4_8 e
example : tests check_64c2593cbcf4_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十八条（节选）　市、县级人民政府统计、水行政、城市管理、住房城乡建设等有关部门，应当建立健全用水统计调查制度，
建立与健全事项
-/
def check_3c866d3e024b_18 : Rule := ⟨.both, "市、县级人民政府统计、水行政、城市管理、住房城乡建设等有关部门，", "用水统计调查制度"⟩
theorem rule_3c866d3e024b_18 (e : Evidence) :
    review check_3c866d3e024b_18 e = .missing ↔ gap check_3c866d3e024b_18 e :=
  gap_iff check_3c866d3e024b_18 e
example : tests check_3c866d3e024b_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第四十二条（节选）　市、县级人民政府应当将再生水利用纳入当地发展规划，
纳入或列入事项
-/
def check_3c866d3e024b_42 : Rule := ⟨.includeIn "当地发展规划", "市、县级人民政府", "再生水利用"⟩
theorem rule_3c866d3e024b_42 (e : Evidence) :
    review check_3c866d3e024b_42 e = .missing ↔ gap check_3c866d3e024b_42 e :=
  gap_iff check_3c866d3e024b_42 e
example : tests check_3c866d3e024b_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十四条（节选）　市、县（市、区）文化主管部门应当建立履职评估制度，
建立或设立事项
-/
def check_21ca395ce06e_14 : Rule := ⟨.establish, "市、县（市、区）文化主管部门", "履职评估制度"⟩
theorem rule_21ca395ce06e_14 (e : Evidence) :
    review check_21ca395ce06e_14 e = .missing ↔ gap check_21ca395ce06e_14 e :=
  gap_iff check_21ca395ce06e_14 e
example : tests check_21ca395ce06e_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第四条（节选）　市、有关县级人民政府应当将衡水湖水质保护工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_d15d64d8fec7_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、有关县级人民政府", "衡水湖水质保护工作"⟩
theorem rule_d15d64d8fec7_4 (e : Evidence) :
    review check_d15d64d8fec7_4 e = .missing ↔ gap check_d15d64d8fec7_4 e :=
  gap_iff check_d15d64d8fec7_4 e
example : tests check_d15d64d8fec7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第十四条（节选）　市人民政府应当制定衡水湖及入湖引水河道水污染突发事件总体应急预案，
制定文件
-/
def check_d15d64d8fec7_14 : Rule := ⟨.formulate, "市人民政府", "衡水湖及入湖引水河道水污染突发事件总体应急预案"⟩
theorem rule_d15d64d8fec7_14 (e : Evidence) :
    review check_d15d64d8fec7_14 e = .missing ↔ gap check_d15d64d8fec7_14 e :=
  gap_iff check_d15d64d8fec7_14 e
example : tests check_d15d64d8fec7_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第十八条（节选）　市、有关县级人民政府应当建立衡水湖、入湖引水河道的生态保护补偿机制，
建立或设立事项
-/
def check_d15d64d8fec7_18 : Rule := ⟨.establish, "市、有关县级人民政府", "衡水湖、入湖引水河道的生态保护补偿机制"⟩
theorem rule_d15d64d8fec7_18 (e : Evidence) :
    review check_d15d64d8fec7_18 e = .missing ↔ gap check_d15d64d8fec7_18 e :=
  gap_iff check_d15d64d8fec7_18 e
example : tests check_d15d64d8fec7_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
