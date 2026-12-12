import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第七条（节选）　教育主管部门应当将环境卫生和生活垃圾分类减量等知识纳入学校教育和社会实践内容。
纳入或列入事项
-/
def check_1e8ce9ade0f5_7 : Rule := ⟨.includeIn "学校教育和社会实践内容", "教育主管部门", "环境卫生和生活垃圾分类减量等知识"⟩
theorem rule_1e8ce9ade0f5_7 (e : Evidence) :
    review check_1e8ce9ade0f5_7 e = .missing ↔ gap check_1e8ce9ade0f5_7 e :=
  gap_iff check_1e8ce9ade0f5_7 e
example : tests check_1e8ce9ade0f5_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十五条（节选）　从事农村生活垃圾收集、运输、处置的单位，应当建立农村生活垃圾管理台账，
建立或设立事项
-/
def check_1e8ce9ade0f5_25 : Rule := ⟨.establish, "从事农村生活垃圾收集、运输、处置的单位，", "农村生活垃圾管理台账"⟩
theorem rule_1e8ce9ade0f5_25 (e : Evidence) :
    review check_1e8ce9ade0f5_25 e = .missing ↔ gap check_1e8ce9ade0f5_25 e :=
  gap_iff check_1e8ce9ade0f5_25 e
example : tests check_1e8ce9ade0f5_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将农村生活垃圾治理经费纳入财政预算，
纳入或列入事项
-/
def check_1e8ce9ade0f5_28 : Rule := ⟨.includeIn "财政预算", "市、县（市、区）人民政府", "农村生活垃圾治理经费"⟩
theorem rule_1e8ce9ade0f5_28 (e : Evidence) :
    review check_1e8ce9ade0f5_28 e = .missing ↔ gap check_1e8ce9ade0f5_28 e :=
  gap_iff check_1e8ce9ade0f5_28 e
example : tests check_1e8ce9ade0f5_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第三十四条（节选）　市、县（市、区）环境卫生主管部门应当建立农村生活垃圾治理监督管理制度和绩效评价机制，
建立或设立事项
-/
def check_1e8ce9ade0f5_34 : Rule := ⟨.establish, "市、县（市、区）环境卫生主管部门", "农村生活垃圾治理监督管理制度和绩效评价机制"⟩
theorem rule_1e8ce9ade0f5_34 (e : Evidence) :
    review check_1e8ce9ade0f5_34 e = .missing ↔ gap check_1e8ce9ade0f5_34 e :=
  gap_iff check_1e8ce9ade0f5_34 e
example : tests check_1e8ce9ade0f5_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将古桂花树保护纳入国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_1d395759dc42_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府", "古桂花树保护"⟩
theorem rule_1d395759dc42_4 (e : Evidence) :
    review check_1d395759dc42_4 e = .missing ↔ gap check_1d395759dc42_4 e :=
  gap_iff check_1d395759dc42_4 e
example : tests check_1d395759dc42_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十六条（节选）　市、县（市、区）人民政府应当建立健全古桂花树保护工作考核评价制度，
建立与健全事项
-/
def check_1d395759dc42_16 : Rule := ⟨.both, "市、县（市、区）人民政府", "古桂花树保护工作考核评价制度"⟩
theorem rule_1d395759dc42_16 (e : Evidence) :
    review check_1d395759dc42_16 e = .missing ↔ gap check_1d395759dc42_16 e :=
  gap_iff check_1d395759dc42_16 e
example : tests check_1d395759dc42_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第五条（节选）　市、县（市、区）人民政府应当将古民居保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d2cb3a6c9dc7_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "古民居保护"⟩
theorem rule_d2cb3a6c9dc7_5 (e : Evidence) :
    review check_d2cb3a6c9dc7_5 e = .missing ↔ gap check_d2cb3a6c9dc7_5 e :=
  gap_iff check_d2cb3a6c9dc7_5 e
example : tests check_d2cb3a6c9dc7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第六条（节选）　市、县（市、区）人民政府应当将地热资源的保护和利用纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_78057e6cea68_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "地热资源的保护和利用"⟩
theorem rule_78057e6cea68_6 (e : Evidence) :
    review check_78057e6cea68_6 e = .missing ↔ gap check_78057e6cea68_6 e :=
  gap_iff check_78057e6cea68_6 e
example : tests check_78057e6cea68_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十二条（节选）　市、县（市、区）人民政府应当建立地热资源保护区制度，
建立或设立事项
-/
def check_78057e6cea68_12 : Rule := ⟨.establish, "市、县（市、区）人民政府", "地热资源保护区制度"⟩
theorem rule_78057e6cea68_12 (e : Evidence) :
    review check_78057e6cea68_12 e = .missing ↔ gap check_78057e6cea68_12 e :=
  gap_iff check_78057e6cea68_12 e
example : tests check_78057e6cea68_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第七条（节选）　市、县（市、区）人民政府及城市管理相关单位应当将城市管理事项纳入网格化管理，
纳入或列入事项
-/
def check_750efd66a66d_7 : Rule := ⟨.includeIn "网格化管理", "市、县（市、区）人民政府及城市管理相关单位", "城市管理事项"⟩
theorem rule_750efd66a66d_7 (e : Evidence) :
    review check_750efd66a66d_7 e = .missing ↔ gap check_750efd66a66d_7 e :=
  gap_iff check_750efd66a66d_7 e
example : tests check_750efd66a66d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立健全垃圾分类投放和处理制度，
建立与健全事项
-/
def check_750efd66a66d_17 : Rule := ⟨.both, "市、县（市、区）人民政府", "垃圾分类投放和处理制度"⟩
theorem rule_750efd66a66d_17 (e : Evidence) :
    review check_750efd66a66d_17 e = .missing ↔ gap check_750efd66a66d_17 e :=
  gap_iff check_750efd66a66d_17 e
example : tests check_750efd66a66d_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十七条（节选）　市、县（市、区）精神文明建设指导机构的办事机构应当制定完善市民公约，
制定文件
-/
def check_fadb820f5d6d_37 : Rule := ⟨.formulate, "市、县（市、区）精神文明建设指导机构的办事机构", "完善市民公约"⟩
theorem rule_fadb820f5d6d_37 (e : Evidence) :
    review check_fadb820f5d6d_37 e = .missing ↔ gap check_fadb820f5d6d_37 e :=
  gap_iff check_fadb820f5d6d_37 e
example : tests check_fadb820f5d6d_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市淦河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167
原文节选
第二十二条（节选）　市、流域区（县）人民政府水行政主管部门应当将生态水量纳入年度水量调度计划，
纳入或列入事项
-/
def check_a89886fb643f_22 : Rule := ⟨.includeIn "年度水量调度计划", "市、流域区（县）人民政府水行政主管部门", "生态水量"⟩
theorem rule_a89886fb643f_22 (e : Evidence) :
    review check_a89886fb643f_22 e = .missing ↔ gap check_a89886fb643f_22 e :=
  gap_iff check_a89886fb643f_22 e
example : tests check_a89886fb643f_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第八条（节选）　市、流域县（市、区）人民政府及其有关主管部门和西凉湖综合管理执法机构应当建立健全西凉湖保护信息共享、联防联控、联合执法、案件移送、突发事件应急处置等机制，
建立与健全事项
-/
def check_d9d13e4a2565_8 : Rule := ⟨.both, "市、流域县（市、区）人民政府及其有关主管部门和西凉湖综合管理执法机构", "西凉湖保护信息共享、联防联控、联合执法、案件移送、突发事件应急处置等机制"⟩
theorem rule_d9d13e4a2565_8 (e : Evidence) :
    review check_d9d13e4a2565_8 e = .missing ↔ gap check_d9d13e4a2565_8 e :=
  gap_iff check_d9d13e4a2565_8 e
example : tests check_d9d13e4a2565_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第五条（节选）　市、流域县（市）人民政府应当将流域保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4f9ed77475b2_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、流域县（市）人民政府", "流域保护工作"⟩
theorem rule_4f9ed77475b2_5 (e : Evidence) :
    review check_4f9ed77475b2_5 e = .missing ↔ gap check_4f9ed77475b2_5 e :=
  gap_iff check_4f9ed77475b2_5 e
example : tests check_4f9ed77475b2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二十五条（节选）　市、流域县（市）人民政府生态环境主管部门应当建立入河排污口档案制度和统计制度，
建立或设立事项
-/
def check_4f9ed77475b2_25 : Rule := ⟨.establish, "市、流域县（市）人民政府生态环境主管部门", "入河排污口档案制度和统计制度"⟩
theorem rule_4f9ed77475b2_25 (e : Evidence) :
    review check_4f9ed77475b2_25 e = .missing ↔ gap check_4f9ed77475b2_25 e :=
  gap_iff check_4f9ed77475b2_25 e
example : tests check_4f9ed77475b2_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第二十六条（节选）　市、流域县（市）人民政府生态环境主管部门应当建立重点排污单位名录制度。
建立或设立事项
-/
def check_4f9ed77475b2_26 : Rule := ⟨.establish, "市、流域县（市）人民政府生态环境主管部门", "重点排污单位名录制度"⟩
theorem rule_4f9ed77475b2_26 (e : Evidence) :
    review check_4f9ed77475b2_26 e = .missing ↔ gap check_4f9ed77475b2_26 e :=
  gap_iff check_4f9ed77475b2_26 e
example : tests check_4f9ed77475b2_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第四十六条（节选）　市、流域县（市）人民政府应当建立健全信息公开和数据共享机制，
建立与健全事项
-/
def check_4f9ed77475b2_46 : Rule := ⟨.both, "市、流域县（市）人民政府", "信息公开和数据共享机制"⟩
theorem rule_4f9ed77475b2_46 (e : Evidence) :
    review check_4f9ed77475b2_46 e = .missing ↔ gap check_4f9ed77475b2_46 e :=
  gap_iff check_4f9ed77475b2_46 e
example : tests check_4f9ed77475b2_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
