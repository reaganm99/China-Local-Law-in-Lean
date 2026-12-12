import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《武威市城市社会生活噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f
原文节选
第三条（节选）　市、县（区）人民政府应当将城市社会生活噪声污染防治工作纳入国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_f9203c805ef7_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、县（区）人民政府", "城市社会生活噪声污染防治工作"⟩
theorem rule_f9203c805ef7_3 (e : Evidence) :
    review check_f9203c805ef7_3 e = .missing ↔ gap check_f9203c805ef7_3 e :=
  gap_iff check_f9203c805ef7_3 e
example : tests check_f9203c805ef7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第四条（节选）　市、县（区）人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4ab6886f219c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市绿化建设"⟩
theorem rule_4ab6886f219c_4 (e : Evidence) :
    review check_4ab6886f219c_4 e = .missing ↔ gap check_4ab6886f219c_4 e :=
  gap_iff check_4ab6886f219c_4 e
example : tests check_4ab6886f219c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第四十二条（节选）　市、县（区）人民政府应当将机动车排气污染防治纳入大气污染防治规划，
纳入或列入事项
-/
def check_ded606e038a1_42 : Rule := ⟨.includeIn "大气污染防治规划", "市、县（区）人民政府", "机动车排气污染防治"⟩
theorem rule_ded606e038a1_42 (e : Evidence) :
    review check_ded606e038a1_42 e = .missing ↔ gap check_ded606e038a1_42 e :=
  gap_iff check_ded606e038a1_42 e
example : tests check_ded606e038a1_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第四十五条（节选）　市、县（区）人民政府应当制定农药、化肥减量计划和措施，
制定文件
-/
def check_ded606e038a1_45 : Rule := ⟨.formulate, "市、县（区）人民政府", "农药、化肥减量计划和措施"⟩
theorem rule_ded606e038a1_45 (e : Evidence) :
    review check_ded606e038a1_45 e = .missing ↔ gap check_ded606e038a1_45 e :=
  gap_iff check_ded606e038a1_45 e
example : tests check_ded606e038a1_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十六条（节选）　市、县（区）精神文明建设指导委员会及其办事机构应当建立健全文明行为促进与保障工作机制，
建立与健全事项
-/
def check_1b3c8297760d_16 : Rule := ⟨.both, "市、县（区）精神文明建设指导委员会及其办事机构", "文明行为促进与保障工作机制"⟩
theorem rule_1b3c8297760d_16 (e : Evidence) :
    review check_1b3c8297760d_16 e = .missing ↔ gap check_1b3c8297760d_16 e :=
  gap_iff check_1b3c8297760d_16 e
example : tests check_1b3c8297760d_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第十七条（节选）　市、县（区）精神文明建设指导委员会应当建立健全文明行为促进工作的目标责任制和考核制度，
建立与健全事项
-/
def check_1b3c8297760d_17 : Rule := ⟨.both, "市、县（区）精神文明建设指导委员会", "文明行为促进工作的目标责任制和考核制度"⟩
theorem rule_1b3c8297760d_17 (e : Evidence) :
    review check_1b3c8297760d_17 e = .missing ↔ gap check_1b3c8297760d_17 e :=
  gap_iff check_1b3c8297760d_17 e
example : tests check_1b3c8297760d_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a
原文节选
第二十三条（节选）　市、县（区）人民政府应当设立文明实践志愿服务专项基金，
建立或设立事项
-/
def check_1b3c8297760d_23 : Rule := ⟨.establish, "市、县（区）人民政府", "文明实践志愿服务专项基金"⟩
theorem rule_1b3c8297760d_23 (e : Evidence) :
    review check_1b3c8297760d_23 e = .missing ↔ gap check_1b3c8297760d_23 e :=
  gap_iff check_1b3c8297760d_23 e
example : tests check_1b3c8297760d_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第五条（节选）　市、县（区）人民政府应当将节约用水工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_4e54edfe860c_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县（区）人民政府", "节约用水工作"⟩
theorem rule_4e54edfe860c_5 (e : Evidence) :
    review check_4e54edfe860c_5 e = .missing ↔ gap check_4e54edfe860c_5 e :=
  gap_iff check_4e54edfe860c_5 e
example : tests check_4e54edfe860c_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第十三条（节选）　水权实行实名制管理，供水用水管理单位应当建立健全水权配置和取用水台账。
建立与健全事项
-/
def check_4e54edfe860c_13 : Rule := ⟨.both, "水权实行实名制管理，供水用水管理单位", "水权配置和取用水台账"⟩
theorem rule_4e54edfe860c_13 (e : Evidence) :
    review check_4e54edfe860c_13 e = .missing ↔ gap check_4e54edfe860c_13 e :=
  gap_iff check_4e54edfe860c_13 e
example : tests check_4e54edfe860c_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十七条（节选）　市、县（区）审计机关应当将节水目标任务纳入领导干部自然资源资产离任审计和任中审计范围。
纳入或列入事项
-/
def check_4e54edfe860c_27 : Rule := ⟨.includeIn "领导干部自然资源资产离任审计和任中审计范围", "市、县（区）审计机关", "节水目标任务"⟩
theorem rule_4e54edfe860c_27 (e : Evidence) :
    review check_4e54edfe860c_27 e = .missing ↔ gap check_4e54edfe860c_27 e :=
  gap_iff check_4e54edfe860c_27 e
example : tests check_4e54edfe860c_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第二十八条（节选）　市、县（区）人民政府应当将节约用水的主要指标纳入政府经济社会发展综合评价体系进行考核。
纳入或列入事项
-/
def check_4e54edfe860c_28 : Rule := ⟨.includeIn "政府经济社会发展综合评价体系进行考核", "市、县（区）人民政府", "节约用水的主要指标"⟩
theorem rule_4e54edfe860c_28 (e : Evidence) :
    review check_4e54edfe860c_28 e = .missing ↔ gap check_4e54edfe860c_28 e :=
  gap_iff check_4e54edfe860c_28 e
example : tests check_4e54edfe860c_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《武威市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc
原文节选
第四十二条（节选）　市、县（区）人民政府水行政主管部门应当建立用水信息公开制度，
建立或设立事项
-/
def check_4e54edfe860c_42 : Rule := ⟨.establish, "市、县（区）人民政府水行政主管部门", "用水信息公开制度"⟩
theorem rule_4e54edfe860c_42 (e : Evidence) :
    review check_4e54edfe860c_42 e = .missing ↔ gap check_4e54edfe860c_42 e :=
  gap_iff check_4e54edfe860c_42 e
example : tests check_4e54edfe860c_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
