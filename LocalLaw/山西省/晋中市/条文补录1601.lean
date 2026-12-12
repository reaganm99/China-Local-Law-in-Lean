import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《平遥推光漆器髹饰技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a
原文节选
第十四条（节选）　县人民政府文化和旅游主管部门应当建立平遥推光漆器髹饰技艺档案和数据库，
建立或设立事项
-/
def check_bee3c3390662_14 : Rule := ⟨.establish, "县人民政府文化和旅游主管部门", "平遥推光漆器髹饰技艺档案和数据库"⟩
theorem rule_bee3c3390662_14 (e : Evidence) :
    review check_bee3c3390662_14 e = .missing ↔ gap check_bee3c3390662_14 e :=
  gap_iff check_bee3c3390662_14 e
example : tests check_bee3c3390662_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e
原文节选
第五条（节选）　市、县（市、区）人民政府应当将医疗废物污染防治工作纳入经济和社会发展专项规划。
纳入或列入事项
-/
def check_d9b4fb1db304_5 : Rule := ⟨.includeIn "经济和社会发展专项规划", "市、县（市、区）人民政府", "医疗废物污染防治工作"⟩
theorem rule_d9b4fb1db304_5 (e : Evidence) :
    review check_d9b4fb1db304_5 e = .missing ↔ gap check_d9b4fb1db304_5 e :=
  gap_iff check_d9b4fb1db304_5 e
example : tests check_d9b4fb1db304_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第十二条（节选）　市、县（市、区）人民政府应当建立国家湿地公园生态补水协调机制，
建立或设立事项
-/
def check_fab9b548bbe1_12 : Rule := ⟨.establish, "市、县（市、区）人民政府", "国家湿地公园生态补水协调机制"⟩
theorem rule_fab9b548bbe1_12 (e : Evidence) :
    review check_fab9b548bbe1_12 e = .missing ↔ gap check_fab9b548bbe1_12 e :=
  gap_iff check_fab9b548bbe1_12 e
example : tests check_fab9b548bbe1_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第十八条（节选）　县（市、区）人民政府林业主管部门应当建立湿地野生动物救护制度，
建立或设立事项
-/
def check_fab9b548bbe1_18 : Rule := ⟨.establish, "县（市、区）人民政府林业主管部门", "湿地野生动物救护制度"⟩
theorem rule_fab9b548bbe1_18 (e : Evidence) :
    review check_fab9b548bbe1_18 e = .missing ↔ gap check_fab9b548bbe1_18 e :=
  gap_iff check_fab9b548bbe1_18 e
example : tests check_fab9b548bbe1_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第四条（节选）　市、县（市、区）人民政府应当将城市集中供热纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_68e3f826fcbd_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市集中供热"⟩
theorem rule_68e3f826fcbd_4 (e : Evidence) :
    review check_68e3f826fcbd_4 e = .missing ↔ gap check_68e3f826fcbd_4 e :=
  gap_iff check_68e3f826fcbd_4 e
example : tests check_68e3f826fcbd_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第八条（节选）　市、县（市、区）人民政府规划和自然资源主管部门应当将集中供热专项规划主要内容纳入详细规划，
纳入或列入事项
-/
def check_68e3f826fcbd_8 : Rule := ⟨.includeIn "详细规划", "市、县（市、区）人民政府规划和自然资源主管部门", "集中供热专项规划主要内容"⟩
theorem rule_68e3f826fcbd_8 (e : Evidence) :
    review check_68e3f826fcbd_8 e = .missing ↔ gap check_68e3f826fcbd_8 e :=
  gap_iff check_68e3f826fcbd_8 e
example : tests check_68e3f826fcbd_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第六条（节选）　市、县人民政府应当将红色文化遗址保护利用纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_833689853cc3_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县人民政府", "红色文化遗址保护利用"⟩
theorem rule_833689853cc3_6 (e : Evidence) :
    review check_833689853cc3_6 e = .missing ↔ gap check_833689853cc3_6 e :=
  gap_iff check_833689853cc3_6 e
example : tests check_833689853cc3_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第二十八条（节选）　市、县人民政府应当将红色文化遗址利用纳入本级行政区域旅游发展规划，
纳入或列入事项
-/
def check_833689853cc3_28 : Rule := ⟨.includeIn "本级行政区域旅游发展规划", "市、县人民政府", "红色文化遗址利用"⟩
theorem rule_833689853cc3_28 (e : Evidence) :
    review check_833689853cc3_28 e = .missing ↔ gap check_833689853cc3_28 e :=
  gap_iff check_833689853cc3_28 e
example : tests check_833689853cc3_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第二十二条（节选）　县人民政府发展改革、工业和信息化、市场监督管理等部门应当建立联动协作机制，
建立或设立事项
-/
def check_57375bba726f_22 : Rule := ⟨.establish, "县人民政府发展改革、工业和信息化、市场监督管理等部门", "联动协作机制"⟩
theorem rule_57375bba726f_22 (e : Evidence) :
    review check_57375bba726f_22 e = .missing ↔ gap check_57375bba726f_22 e :=
  gap_iff check_57375bba726f_22 e
example : tests check_57375bba726f_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第二十六条（节选）　国家机关、企事业单位、人民团体、社会组织等，应当制定单位内部文明行为促进措施，
制定文件
-/
def check_57b87593fd10_26 : Rule := ⟨.formulate, "国家机关、企事业单位、人民团体、社会组织等，", "单位内部文明行为促进措施"⟩
theorem rule_57b87593fd10_26 (e : Evidence) :
    review check_57b87593fd10_26 e = .missing ↔ gap check_57b87593fd10_26 e :=
  gap_iff check_57b87593fd10_26 e
example : tests check_57b87593fd10_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第四条（节选）　市、县（市、区）人民政府应当将海绵城市建设工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f015a54d8ddb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "海绵城市建设工作"⟩
theorem rule_f015a54d8ddb_4 (e : Evidence) :
    review check_f015a54d8ddb_4 e = .missing ↔ gap check_f015a54d8ddb_4 e :=
  gap_iff check_f015a54d8ddb_4 e
example : tests check_f015a54d8ddb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第四条（节选）　市、县（市、区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9dc24a9dc065_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_9dc24a9dc065_4 (e : Evidence) :
    review check_9dc24a9dc065_4 e = .missing ↔ gap check_9dc24a9dc065_4 e :=
  gap_iff check_9dc24a9dc065_4 e
example : tests check_9dc24a9dc065_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立涵盖生产、流通、消费等环节的生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_9dc24a9dc065_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "涵盖生产、流通、消费等环节的生活垃圾源头减量工作机制"⟩
theorem rule_9dc24a9dc065_6 (e : Evidence) :
    review check_9dc24a9dc065_6 e = .missing ↔ gap check_9dc24a9dc065_6 e :=
  gap_iff check_9dc24a9dc065_6 e
example : tests check_9dc24a9dc065_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当建立和完善生活垃圾分类管理考核评价制度。
建立与健全事项
-/
def check_9dc24a9dc065_22 : Rule := ⟨.both, "市、县（市、区）人民政府", "生活垃圾分类管理考核评价制度"⟩
theorem rule_9dc24a9dc065_22 (e : Evidence) :
    review check_9dc24a9dc065_22 e = .missing ↔ gap check_9dc24a9dc065_22 e :=
  gap_iff check_9dc24a9dc065_22 e
example : tests check_9dc24a9dc065_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第六条（节选）　教育行政部门、学校应当将电动自行车道路交通安全和消防安全教育纳入法治教育内容。
纳入或列入事项
-/
def check_3bd5ade0056f_6 : Rule := ⟨.includeIn "法治教育内容", "教育行政部门、学校", "电动自行车道路交通安全和消防安全教育"⟩
theorem rule_3bd5ade0056f_6 (e : Evidence) :
    review check_3bd5ade0056f_6 e = .missing ↔ gap check_3bd5ade0056f_6 e :=
  gap_iff check_3bd5ade0056f_6 e
example : tests check_3bd5ade0056f_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
