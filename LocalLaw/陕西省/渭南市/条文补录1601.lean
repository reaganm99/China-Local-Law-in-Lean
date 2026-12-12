import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第十八条（节选）　市、县（市、区）体育主管部门应当建立和完善社会体育指导员制度。
建立与健全事项
-/
def check_c77e3f17aa62_18 : Rule := ⟨.both, "市、县（市、区）体育主管部门", "社会体育指导员制度"⟩
theorem rule_c77e3f17aa62_18 (e : Evidence) :
    review check_c77e3f17aa62_18 e = .missing ↔ gap check_c77e3f17aa62_18 e :=
  gap_iff check_c77e3f17aa62_18 e
example : tests check_c77e3f17aa62_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第七条（节选）　市、县（市）人民政府应当将北部山区生态环境保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0373655375c3_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "北部山区生态环境保护"⟩
theorem rule_0373655375c3_7 (e : Evidence) :
    review check_0373655375c3_7 e = .missing ↔ gap check_0373655375c3_7 e :=
  gap_iff check_0373655375c3_7 e
example : tests check_0373655375c3_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十二条（节选）　景区管理机构应当制定旅游景区生态环境保护方案，
制定文件
-/
def check_0373655375c3_42 : Rule := ⟨.formulate, "景区管理机构", "旅游景区生态环境保护方案"⟩
theorem rule_0373655375c3_42 (e : Evidence) :
    review check_0373655375c3_42 e = .missing ↔ gap check_0373655375c3_42 e :=
  gap_iff check_0373655375c3_42 e
example : tests check_0373655375c3_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第五十一条（节选）　市、县（市）人民政府应当将北部山区生态环境保护工作纳入年度目标责任考核的内容，
纳入或列入事项
-/
def check_0373655375c3_51 : Rule := ⟨.includeIn "年度目标责任考核的内容", "市、县（市）人民政府", "北部山区生态环境保护工作"⟩
theorem rule_0373655375c3_51 (e : Evidence) :
    review check_0373655375c3_51 e = .missing ↔ gap check_0373655375c3_51 e :=
  gap_iff check_0373655375c3_51 e
example : tests check_0373655375c3_51 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第六条（节选）　市、县（市、区）人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_b8fd2ca845e3_6 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_b8fd2ca845e3_6 (e : Evidence) :
    review check_b8fd2ca845e3_6 e = .missing ↔ gap check_b8fd2ca845e3_6 e :=
  gap_iff check_b8fd2ca845e3_6 e
example : tests check_b8fd2ca845e3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66b8cd43559
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立生活垃圾分类投放、收集、运输和处置制度，
建立或设立事项
-/
def check_b8fd2ca845e3_35 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生活垃圾分类投放、收集、运输和处置制度"⟩
theorem rule_b8fd2ca845e3_35 (e : Evidence) :
    review check_b8fd2ca845e3_35 e = .missing ↔ gap check_b8fd2ca845e3_35 e :=
  gap_iff check_b8fd2ca845e3_35 e
example : tests check_b8fd2ca845e3_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第五条（节选）　市、县（市、区）人民政府是海绵城市建设的责任主体，应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8e637a517c4f_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府是海绵城市建设的责任主体，", "海绵城市建设"⟩
theorem rule_8e637a517c4f_5 (e : Evidence) :
    review check_8e637a517c4f_5 e = .missing ↔ gap check_8e637a517c4f_5 e :=
  gap_iff check_8e637a517c4f_5 e
example : tests check_8e637a517c4f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市城海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b3b26870e0f
原文节选
第七条（节选）　市、县（市、区）人民政府应当将海绵城市建设管理资金列入同级财政预算。
纳入或列入事项
-/
def check_8e637a517c4f_7 : Rule := ⟨.includeIn "同级财政预算", "市、县（市、区）人民政府", "海绵城市建设管理资金"⟩
theorem rule_8e637a517c4f_7 (e : Evidence) :
    review check_8e637a517c4f_7 e = .missing ↔ gap check_8e637a517c4f_7 e :=
  gap_iff check_8e637a517c4f_7 e
example : tests check_8e637a517c4f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第五条（节选）　市、县（市、区）人民政府应当将大气污染防治工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_baec4ad0fda2_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "大气污染防治工作"⟩
theorem rule_baec4ad0fda2_5 (e : Evidence) :
    review check_baec4ad0fda2_5 e = .missing ↔ gap check_baec4ad0fda2_5 e :=
  gap_iff check_baec4ad0fda2_5 e
example : tests check_baec4ad0fda2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十五条（节选）　生态环境、住房和城乡建设、农业农村、城市管理执法、市场监督管理、应急、交通运输、自然资源和规划、林业、水务等部门应当建立非道路移动机械行业管理档案，
建立或设立事项
-/
def check_baec4ad0fda2_25 : Rule := ⟨.establish, "生态环境、住房和城乡建设、农业农村、城市管理执法、市场监督管理、应急、交通运输、自然资源和规划、林业、水务等部门", "非道路移动机械行业管理档案"⟩
theorem rule_baec4ad0fda2_25 (e : Evidence) :
    review check_baec4ad0fda2_25 e = .missing ↔ gap check_baec4ad0fda2_25 e :=
  gap_iff check_baec4ad0fda2_25 e
example : tests check_baec4ad0fda2_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第三十一条（节选）　市、县（市、区）人民政府确定的管理部门应当制定道路清扫保洁规程，
制定文件
-/
def check_baec4ad0fda2_31 : Rule := ⟨.formulate, "市、县（市、区）人民政府确定的管理部门", "道路清扫保洁规程"⟩
theorem rule_baec4ad0fda2_31 (e : Evidence) :
    review check_baec4ad0fda2_31 e = .missing ↔ gap check_baec4ad0fda2_31 e :=
  gap_iff check_baec4ad0fda2_31 e
example : tests check_baec4ad0fda2_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第七条（节选）　渭南市人民政府、韩城市人民政府应当将韩城古城保护工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_8710586137b1_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "渭南市人民政府、韩城市人民政府", "韩城古城保护工作"⟩
theorem rule_8710586137b1_7 (e : Evidence) :
    review check_8710586137b1_7 e = .missing ↔ gap check_8710586137b1_7 e :=
  gap_iff check_8710586137b1_7 e
example : tests check_8710586137b1_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十一条（节选）　县（市、区）人民政府应当建立健全分散式饮用水水源地管理机制。
建立与健全事项
-/
def check_a51a1a7c7a97_11 : Rule := ⟨.both, "县（市、区）人民政府", "分散式饮用水水源地管理机制"⟩
theorem rule_a51a1a7c7a97_11 (e : Evidence) :
    review check_a51a1a7c7a97_11 e = .missing ↔ gap check_a51a1a7c7a97_11 e :=
  gap_iff check_a51a1a7c7a97_11 e
example : tests check_a51a1a7c7a97_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd665827038a5
原文节选
第十二条（节选）　县（市、区）人民政府应当设立专项资金，
建立或设立事项
-/
def check_a51a1a7c7a97_12 : Rule := ⟨.establish, "县（市、区）人民政府", "专项资金"⟩
theorem rule_a51a1a7c7a97_12 (e : Evidence) :
    review check_a51a1a7c7a97_12 e = .missing ↔ gap check_a51a1a7c7a97_12 e :=
  gap_iff check_a51a1a7c7a97_12 e
example : tests check_a51a1a7c7a97_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第五条（节选）　市、魏长城所在地的县（市）人民政府应当将魏长城保护经费纳入本级财政预算。
纳入或列入事项
-/
def check_96824477e22c_5 : Rule := ⟨.includeIn "本级财政预算", "市、魏长城所在地的县（市）人民政府", "魏长城保护经费"⟩
theorem rule_96824477e22c_5 (e : Evidence) :
    review check_96824477e22c_5 e = .missing ↔ gap check_96824477e22c_5 e :=
  gap_iff check_96824477e22c_5 e
example : tests check_96824477e22c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第二十三条（节选）　市、魏长城所在地的县（市）人民政府及其文物主管部门应当建立魏长城保护管理、传承利用相关的意见征集和投诉举报制度，
建立或设立事项
-/
def check_96824477e22c_23 : Rule := ⟨.establish, "市、魏长城所在地的县（市）人民政府及其文物主管部门", "魏长城保护管理、传承利用相关的意见征集和投诉举报制度"⟩
theorem rule_96824477e22c_23 (e : Evidence) :
    review check_96824477e22c_23 e = .missing ↔ gap check_96824477e22c_23 e :=
  gap_iff check_96824477e22c_23 e
example : tests check_96824477e22c_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
