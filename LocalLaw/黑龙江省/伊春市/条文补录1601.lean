import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第六条（节选）　市、县（市）人民政府应当设立城乡规划委员会。
建立或设立事项
-/
def check_e661935c6fa3_6 : Rule := ⟨.establish, "市、县（市）人民政府", "城乡规划委员会"⟩
theorem rule_e661935c6fa3_6 (e : Evidence) :
    review check_e661935c6fa3_6 e = .missing ↔ gap check_e661935c6fa3_6 e :=
  gap_iff check_e661935c6fa3_6 e
example : tests check_e661935c6fa3_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第五条（节选）　市、县（市）、区人民政府应当将城市绿化的建设和维护纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_e84057daca7b_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市）、区人民政府", "城市绿化的建设和维护"⟩
theorem rule_e84057daca7b_5 (e : Evidence) :
    review check_e84057daca7b_5 e = .missing ↔ gap check_e84057daca7b_5 e :=
  gap_iff check_e84057daca7b_5 e
example : tests check_e84057daca7b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第三十一条（节选）　城市绿化行政主管部门、城市管理行政执法部门和相关部门应当建立联合执法协作机制，
建立或设立事项
-/
def check_e84057daca7b_31 : Rule := ⟨.establish, "城市绿化行政主管部门、城市管理行政执法部门和相关部门", "联合执法协作机制"⟩
theorem rule_e84057daca7b_31 (e : Evidence) :
    review check_e84057daca7b_31 e = .missing ↔ gap check_e84057daca7b_31 e :=
  gap_iff check_e84057daca7b_31 e
example : tests check_e84057daca7b_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第四条（节选）　市、县（市）区人民政府应当将废弃食用菌包污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划。
纳入或列入事项
-/
def check_104cfee60a20_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、县（市）区人民政府", "废弃食用菌包污染环境防治工作"⟩
theorem rule_104cfee60a20_4 (e : Evidence) :
    review check_104cfee60a20_4 e = .missing ↔ gap check_104cfee60a20_4 e :=
  gap_iff check_104cfee60a20_4 e
example : tests check_104cfee60a20_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市废弃食用菌包污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b397756b97
原文节选
第十一条（节选）　市、县（市）区人民政府应当建立废弃食用菌包污染环境防治目标责任制。
建立或设立事项
-/
def check_104cfee60a20_11 : Rule := ⟨.establish, "市、县（市）区人民政府", "废弃食用菌包污染环境防治目标责任制"⟩
theorem rule_104cfee60a20_11 (e : Evidence) :
    review check_104cfee60a20_11 e = .missing ↔ gap check_104cfee60a20_11 e :=
  gap_iff check_104cfee60a20_11 e
example : tests check_104cfee60a20_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十六条（节选）　国家机关、企事业单位、社会团体应当将文明行为内容纳入入职培训、岗位培训。
纳入或列入事项
-/
def check_4fdea2e1b9e2_26 : Rule := ⟨.includeIn "入职培训、岗位培训", "国家机关、企事业单位、社会团体", "文明行为内容"⟩
theorem rule_4fdea2e1b9e2_26 (e : Evidence) :
    review check_4fdea2e1b9e2_26 e = .missing ↔ gap check_4fdea2e1b9e2_26 e :=
  gap_iff check_4fdea2e1b9e2_26 e
example : tests check_4fdea2e1b9e2_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第六条（节选）　市、县（市）区人民政府应当将红松保护纳入当地国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_5c992a948841_6 : Rule := ⟨.includeIn "当地国民经济和社会发展总体规划", "市、县（市）区人民政府", "红松保护"⟩
theorem rule_5c992a948841_6 (e : Evidence) :
    review check_5c992a948841_6 e = .missing ↔ gap check_5c992a948841_6 e :=
  gap_iff check_5c992a948841_6 e
example : tests check_5c992a948841_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《伊春市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e5cd9c054cf
原文节选
第八条（节选）　市、县级人民政府应当将餐厨废弃物收运、处置经费纳入本级财政预算，
纳入或列入事项
-/
def check_7e07b7ef9d38_8 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "餐厨废弃物收运、处置经费"⟩
theorem rule_7e07b7ef9d38_8 (e : Evidence) :
    review check_7e07b7ef9d38_8 e = .missing ↔ gap check_7e07b7ef9d38_8 e :=
  gap_iff check_7e07b7ef9d38_8 e
example : tests check_7e07b7ef9d38_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
