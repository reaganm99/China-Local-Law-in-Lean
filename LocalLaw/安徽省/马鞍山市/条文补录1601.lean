import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四条（节选）　市、县（区）人民政府应当将养老服务纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_9fdd23174186_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "养老服务"⟩
theorem rule_9fdd23174186_4 (e : Evidence) :
    review check_9fdd23174186_4 e = .missing ↔ gap check_9fdd23174186_4 e :=
  gap_iff check_9fdd23174186_4 e
example : tests check_9fdd23174186_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十条（节选）　市、县（区）人民政府应当将养老服务设施建设用地纳入国土空间规划和土地利用年度计划，
纳入或列入事项
-/
def check_9fdd23174186_10 : Rule := ⟨.includeIn "国土空间规划和土地利用年度计划", "市、县（区）人民政府", "养老服务设施建设用地"⟩
theorem rule_9fdd23174186_10 (e : Evidence) :
    review check_9fdd23174186_10 e = .missing ↔ gap check_9fdd23174186_10 e :=
  gap_iff check_9fdd23174186_10 e
example : tests check_9fdd23174186_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立探视关爱制度，
建立或设立事项
-/
def check_9fdd23174186_21 : Rule := ⟨.establish, "市、县（区）人民政府", "探视关爱制度"⟩
theorem rule_9fdd23174186_21 (e : Evidence) :
    review check_9fdd23174186_21 e = .missing ↔ gap check_9fdd23174186_21 e :=
  gap_iff check_9fdd23174186_21 e
example : tests check_9fdd23174186_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第四十条（节选）　市、县（区）人民政府应当将养老服务纳入政府购买服务指导性目录，
纳入或列入事项
-/
def check_9fdd23174186_40 : Rule := ⟨.includeIn "政府购买服务指导性目录", "市、县（区）人民政府", "养老服务"⟩
theorem rule_9fdd23174186_40 (e : Evidence) :
    review check_9fdd23174186_40 e = .missing ↔ gap check_9fdd23174186_40 e :=
  gap_iff check_9fdd23174186_40 e
example : tests check_9fdd23174186_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十三条（节选）　市、县（区）人民政府应当建立健全养老服务综合监管制度，
建立与健全事项
-/
def check_9fdd23174186_53 : Rule := ⟨.both, "市、县（区）人民政府", "养老服务综合监管制度"⟩
theorem rule_9fdd23174186_53 (e : Evidence) :
    review check_9fdd23174186_53 e = .missing ↔ gap check_9fdd23174186_53 e :=
  gap_iff check_9fdd23174186_53 e
example : tests check_9fdd23174186_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划和年度计划，
纳入或列入事项
-/
def check_7a374cbff06e_4 : Rule := ⟨.includeIn "国民经济和社会发展规划和年度计划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_7a374cbff06e_4 (e : Evidence) :
    review check_7a374cbff06e_4 e = .missing ↔ gap check_7a374cbff06e_4 e :=
  gap_iff check_7a374cbff06e_4 e
example : tests check_7a374cbff06e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第二十八条（节选）　教育行政主管部门、教育机构应当将文明行为教育纳入教育教学内容，
纳入或列入事项
-/
def check_7a374cbff06e_28 : Rule := ⟨.includeIn "教育教学内容", "教育行政主管部门、教育机构", "文明行为教育"⟩
theorem rule_7a374cbff06e_28 (e : Evidence) :
    review check_7a374cbff06e_28 e = .missing ↔ gap check_7a374cbff06e_28 e :=
  gap_iff check_7a374cbff06e_28 e
example : tests check_7a374cbff06e_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第六条（节选）　市、县（区）人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_ca0e308ea003_6 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "文物保护事业"⟩
theorem rule_ca0e308ea003_6 (e : Evidence) :
    review check_ca0e308ea003_6 e = .missing ↔ gap check_ca0e308ea003_6 e :=
  gap_iff check_ca0e308ea003_6 e
example : tests check_ca0e308ea003_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第七条（节选）　市、县（区）人民政府应当建立文物保护专家咨询机制，
建立或设立事项
-/
def check_ca0e308ea003_7 : Rule := ⟨.establish, "市、县（区）人民政府", "文物保护专家咨询机制"⟩
theorem rule_ca0e308ea003_7 (e : Evidence) :
    review check_ca0e308ea003_7 e = .missing ↔ gap check_ca0e308ea003_7 e :=
  gap_iff check_ca0e308ea003_7 e
example : tests check_ca0e308ea003_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第二十七条（节选）　文物主管部门和发展改革、自然资源和规划、公安等部门应当建立文物信息共享机制。
建立或设立事项
-/
def check_ca0e308ea003_27 : Rule := ⟨.establish, "文物主管部门和发展改革、自然资源和规划、公安等部门", "文物信息共享机制"⟩
theorem rule_ca0e308ea003_27 (e : Evidence) :
    review check_ca0e308ea003_27 e = .missing ↔ gap check_ca0e308ea003_27 e :=
  gap_iff check_ca0e308ea003_27 e
example : tests check_ca0e308ea003_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《马鞍山市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd9146ee2
原文节选
第十八条（节选）　市、县（区）人民政府应当建立非物质文化遗产项目记忆名录。
建立或设立事项
-/
def check_db93bfc20414_18 : Rule := ⟨.establish, "市、县（区）人民政府", "非物质文化遗产项目记忆名录"⟩
theorem rule_db93bfc20414_18 (e : Evidence) :
    review check_db93bfc20414_18 e = .missing ↔ gap check_db93bfc20414_18 e :=
  gap_iff check_db93bfc20414_18 e
example : tests check_db93bfc20414_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
