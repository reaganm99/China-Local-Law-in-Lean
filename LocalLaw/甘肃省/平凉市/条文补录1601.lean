import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第二十四条（节选）　县（市、区）古树名木行政主管部门应当建立古树名木保护巡查、检查制度，
建立或设立事项
-/
def check_a498fa4a2b5b_24 : Rule := ⟨.establish, "县（市、区）古树名木行政主管部门", "古树名木保护巡查、检查制度"⟩
theorem rule_a498fa4a2b5b_24 (e : Evidence) :
    review check_a498fa4a2b5b_24 e = .missing ↔ gap check_a498fa4a2b5b_24 e :=
  gap_iff check_a498fa4a2b5b_24 e
example : tests check_a498fa4a2b5b_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第七条（节选）　市、县（市、区）人民政府应当将重污染天气应对纳入突发事件应急管理体系，
纳入或列入事项
-/
def check_73e2ce57868f_7 : Rule := ⟨.includeIn "突发事件应急管理体系", "市、县（市、区）人民政府", "重污染天气应对"⟩
theorem rule_73e2ce57868f_7 (e : Evidence) :
    review check_73e2ce57868f_7 e = .missing ↔ gap check_73e2ce57868f_7 e :=
  gap_iff check_73e2ce57868f_7 e
example : tests check_73e2ce57868f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6
原文节选
第十五条（节选）　采矿、采砂和开采其他矿产、取土排土用地的，应当制定生态保护和恢复治理方案，
制定文件
-/
def check_73e2ce57868f_15 : Rule := ⟨.formulate, "采矿、采砂和开采其他矿产、取土排土用地的，", "生态保护和恢复治理方案"⟩
theorem rule_73e2ce57868f_15 (e : Evidence) :
    review check_73e2ce57868f_15 e = .missing ↔ gap check_73e2ce57868f_15 e :=
  gap_iff check_73e2ce57868f_15 e
example : tests check_73e2ce57868f_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十二条（节选）　市、县（市、区）精神文明建设牵头协调部门应当建立健全文明行为促进与保障工作机制，
建立与健全事项
-/
def check_b9227ab85a19_22 : Rule := ⟨.both, "市、县（市、区）精神文明建设牵头协调部门", "文明行为促进与保障工作机制"⟩
theorem rule_b9227ab85a19_22 (e : Evidence) :
    review check_b9227ab85a19_22 e = .missing ↔ gap check_b9227ab85a19_22 e :=
  gap_iff check_b9227ab85a19_22 e
example : tests check_b9227ab85a19_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第十九条（节选）　市、县（市、区）人民政府在法定节假日、旅游旺季期间，应当制定停车专项管理方案，
制定文件
-/
def check_32af51031136_19 : Rule := ⟨.formulate, "市、县（市、区）人民政府在法定节假日、旅游旺季期间，", "停车专项管理方案"⟩
theorem rule_32af51031136_19 (e : Evidence) :
    review check_32af51031136_19 e = .missing ↔ gap check_32af51031136_19 e :=
  gap_iff check_32af51031136_19 e
example : tests check_32af51031136_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第五条（节选）　市、县（市、区）人民政府是海绵城市建设管理的责任主体，应当将海绵城市建设纳入国民经济发展规划和年度计划，
纳入或列入事项
-/
def check_472b7fc01d59_5 : Rule := ⟨.includeIn "国民经济发展规划和年度计划", "市、县（市、区）人民政府是海绵城市建设管理的责任主体，", "海绵城市建设"⟩
theorem rule_472b7fc01d59_5 (e : Evidence) :
    review check_472b7fc01d59_5 e = .missing ↔ gap check_472b7fc01d59_5 e :=
  gap_iff check_472b7fc01d59_5 e
example : tests check_472b7fc01d59_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第二十条（节选）　市、县（市、区）人民政府住房和城乡建设、交通运输、水务等部门应当将海绵城市建设内容纳入工程质量监督范围，
纳入或列入事项
-/
def check_472b7fc01d59_20 : Rule := ⟨.includeIn "工程质量监督范围", "市、县（市、区）人民政府住房和城乡建设、交通运输、水务等部门", "海绵城市建设内容"⟩
theorem rule_472b7fc01d59_20 (e : Evidence) :
    review check_472b7fc01d59_20 e = .missing ↔ gap check_472b7fc01d59_20 e :=
  gap_iff check_472b7fc01d59_20 e
example : tests check_472b7fc01d59_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
