import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四条（节选）　市、县（区）人民政府应当将市容环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_aca150766727_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "市容环境卫生事业"⟩
theorem rule_aca150766727_4 (e : Evidence) :
    review check_aca150766727_4 e = .missing ↔ gap check_aca150766727_4 e :=
  gap_iff check_aca150766727_4 e
example : tests check_aca150766727_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十二条（节选）　市、县（区）人民政府应当将盲道、缘石坡道、电梯等无障碍设施的规划、建设和改造纳入市政基础设施专项规划。
纳入或列入事项
-/
def check_e4ea37d0610d_22 : Rule := ⟨.includeIn "市政基础设施专项规划", "市、县（区）人民政府", "盲道、缘石坡道、电梯等无障碍设施的规划、建设和改造"⟩
theorem rule_e4ea37d0610d_22 (e : Evidence) :
    review check_e4ea37d0610d_22 e = .missing ↔ gap check_e4ea37d0610d_22 e :=
  gap_iff check_e4ea37d0610d_22 e
example : tests check_e4ea37d0610d_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第二十五条（节选）　教育主管部门和教育机构应当将文明行为规范列入教育教学内容，
纳入或列入事项
-/
def check_e4ea37d0610d_25 : Rule := ⟨.includeIn "教育教学内容", "教育主管部门和教育机构", "文明行为规范"⟩
theorem rule_e4ea37d0610d_25 (e : Evidence) :
    review check_e4ea37d0610d_25 e = .missing ↔ gap check_e4ea37d0610d_25 e :=
  gap_iff check_e4ea37d0610d_25 e
example : tests check_e4ea37d0610d_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十三条（节选）　市、县（区）人民政府水行政、公安、自然资源、生态环境、交通运输、农业农村、林业草原等部门应当建立采砂、运砂以及砂石销售的跨部门综合监管机制。
建立或设立事项
-/
def check_0bb8b763f17f_23 : Rule := ⟨.establish, "市、县（区）人民政府水行政、公安、自然资源、生态环境、交通运输、农业农村、林业草原等部门", "采砂、运砂以及砂石销售的跨部门综合监管机制"⟩
theorem rule_0bb8b763f17f_23 (e : Evidence) :
    review check_0bb8b763f17f_23 e = .missing ↔ gap check_0bb8b763f17f_23 e :=
  gap_iff check_0bb8b763f17f_23 e
example : tests check_0bb8b763f17f_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十五条（节选）　市、县（区）人民政府水行政主管部门应当建立河道采砂公示制度和违法行为举报制度，
建立或设立事项
-/
def check_0bb8b763f17f_25 : Rule := ⟨.establish, "市、县（区）人民政府水行政主管部门", "河道采砂公示制度和违法行为举报制度"⟩
theorem rule_0bb8b763f17f_25 (e : Evidence) :
    review check_0bb8b763f17f_25 e = .missing ↔ gap check_0bb8b763f17f_25 e :=
  gap_iff check_0bb8b763f17f_25 e
example : tests check_0bb8b763f17f_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十八条（节选）　市、县（区）人民政府水行政主管部门应当建立河道采砂信用管理机制，
建立或设立事项
-/
def check_0bb8b763f17f_28 : Rule := ⟨.establish, "市、县（区）人民政府水行政主管部门", "河道采砂信用管理机制"⟩
theorem rule_0bb8b763f17f_28 (e : Evidence) :
    review check_0bb8b763f17f_28 e = .missing ↔ gap check_0bb8b763f17f_28 e :=
  gap_iff check_0bb8b763f17f_28 e
example : tests check_0bb8b763f17f_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第三十三条（节选）　市、县（区）人民政府应当将红色资源传承利用纳入文化旅游发展规划，
纳入或列入事项
-/
def check_4524668c2df9_33 : Rule := ⟨.includeIn "文化旅游发展规划", "市、县（区）人民政府", "红色资源传承利用"⟩
theorem rule_4524668c2df9_33 (e : Evidence) :
    review check_4524668c2df9_33 e = .missing ↔ gap check_4524668c2df9_33 e :=
  gap_iff check_4524668c2df9_33 e
example : tests check_4524668c2df9_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第十一条（节选）　对芒康盐井古盐田进行保护修缮，应当制定文物保护工程方案，
制定文件
-/
def check_32a775fc5d39_11 : Rule := ⟨.formulate, "对芒康盐井古盐田进行保护修缮，", "文物保护工程方案"⟩
theorem rule_32a775fc5d39_11 (e : Evidence) :
    review check_32a775fc5d39_11 e = .missing ↔ gap check_32a775fc5d39_11 e :=
  gap_iff check_32a775fc5d39_11 e
example : tests check_32a775fc5d39_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
