import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第六条（节选）　市、县人民政府应当将中小学校、幼儿园布局专项规划编制经费纳入财政预算，
纳入或列入事项
-/
def check_07ae270b0e0c_6 : Rule := ⟨.includeIn "财政预算", "市、县人民政府", "中小学校、幼儿园布局专项规划编制经费"⟩
theorem rule_07ae270b0e0c_6 (e : Evidence) :
    review check_07ae270b0e0c_6 e = .missing ↔ gap check_07ae270b0e0c_6 e :=
  gap_iff check_07ae270b0e0c_6 e
example : tests check_07ae270b0e0c_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第十九条（节选）　已有的自备水井，市、县、区人民政府应当制定处置计划，
制定文件
-/
def check_d585e90fe0a9_19 : Rule := ⟨.formulate, "已有的自备水井，市、县、区人民政府", "处置计划"⟩
theorem rule_d585e90fe0a9_19 (e : Evidence) :
    review check_d585e90fe0a9_19 e = .missing ↔ gap check_d585e90fe0a9_19 e :=
  gap_iff check_d585e90fe0a9_19 e
example : tests check_d585e90fe0a9_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十七条（节选）　市、县、祥符区人民政府应当建立城市公共供水政策性亏损财政补偿机制。
建立或设立事项
-/
def check_d585e90fe0a9_27 : Rule := ⟨.establish, "市、县、祥符区人民政府", "城市公共供水政策性亏损财政补偿机制"⟩
theorem rule_d585e90fe0a9_27 (e : Evidence) :
    review check_d585e90fe0a9_27 e = .missing ↔ gap check_d585e90fe0a9_27 e :=
  gap_iff check_d585e90fe0a9_27 e
example : tests check_d585e90fe0a9_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第四条（节选）　市、县（区）人民政府应当将城市市容和环境卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9c5f62fb3172_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市市容和环境卫生工作"⟩
theorem rule_9c5f62fb3172_4 (e : Evidence) :
    review check_9c5f62fb3172_4 e = .missing ↔ gap check_9c5f62fb3172_4 e :=
  gap_iff check_9c5f62fb3172_4 e
example : tests check_9c5f62fb3172_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第五条（节选）　市、县（区）人民政府应当将城市市容和环境卫生工作纳入城市数字化管理系统，
纳入或列入事项
-/
def check_9c5f62fb3172_5 : Rule := ⟨.includeIn "城市数字化管理系统", "市、县（区）人民政府", "城市市容和环境卫生工作"⟩
theorem rule_9c5f62fb3172_5 (e : Evidence) :
    review check_9c5f62fb3172_5 e = .missing ↔ gap check_9c5f62fb3172_5 e :=
  gap_iff check_9c5f62fb3172_5 e
example : tests check_9c5f62fb3172_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第四条（节选）　市、县（区）人民政府应当将城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_025ff1eca78b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市绿化建设"⟩
theorem rule_025ff1eca78b_4 (e : Evidence) :
    review check_025ff1eca78b_4 e = .missing ↔ gap check_025ff1eca78b_4 e :=
  gap_iff check_025ff1eca78b_4 e
example : tests check_025ff1eca78b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第六条（节选）　市、县（区）人民政府应当将城市绿化工作纳入城市数字化管理系统，
纳入或列入事项
-/
def check_025ff1eca78b_6 : Rule := ⟨.includeIn "城市数字化管理系统", "市、县（区）人民政府", "城市绿化工作"⟩
theorem rule_025ff1eca78b_6 (e : Evidence) :
    review check_025ff1eca78b_6 e = .missing ↔ gap check_025ff1eca78b_6 e :=
  gap_iff check_025ff1eca78b_6 e
example : tests check_025ff1eca78b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第十七条（节选）　市、县、区人民政府应当完善老年人能力综合评估机制，
健全或完善事项
-/
def check_31f37b2dcf2a_17 : Rule := ⟨.improve, "市、县、区人民政府", "老年人能力综合评估机制"⟩
theorem rule_31f37b2dcf2a_17 (e : Evidence) :
    review check_31f37b2dcf2a_17 e = .missing ↔ gap check_31f37b2dcf2a_17 e :=
  gap_iff check_31f37b2dcf2a_17 e
example : tests check_31f37b2dcf2a_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第二十四条（节选）　各级人民政府应当将居家社区养老服务所需事业经费列入本级财政预算；
纳入或列入事项
-/
def check_31f37b2dcf2a_24 : Rule := ⟨.includeIn "本级财政预算", "各级人民政府", "居家社区养老服务所需事业经费"⟩
theorem rule_31f37b2dcf2a_24 (e : Evidence) :
    review check_31f37b2dcf2a_24 e = .missing ↔ gap check_31f37b2dcf2a_24 e :=
  gap_iff check_31f37b2dcf2a_24 e
example : tests check_31f37b2dcf2a_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第三十一条（节选）　市、县、区人民政府民政部门应当建立居家社区养老服务从业人员诚信档案，
建立或设立事项
-/
def check_31f37b2dcf2a_31 : Rule := ⟨.establish, "市、县、区人民政府民政部门", "居家社区养老服务从业人员诚信档案"⟩
theorem rule_31f37b2dcf2a_31 (e : Evidence) :
    review check_31f37b2dcf2a_31 e = .missing ↔ gap check_31f37b2dcf2a_31 e :=
  gap_iff check_31f37b2dcf2a_31 e
example : tests check_31f37b2dcf2a_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第四条（节选）　市、县、区人民政府应当将海绵城市建设管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_572b128e372c_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县、区人民政府", "海绵城市建设管理工作"⟩
theorem rule_572b128e372c_4 (e : Evidence) :
    review check_572b128e372c_4 e = .missing ↔ gap check_572b128e372c_4 e :=
  gap_iff check_572b128e372c_4 e
example : tests check_572b128e372c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第十一条（节选）　市、县、区人民政府城市管理、住房城乡建设、交通运输、水利等部门应当将海绵城市建设纳入建设工程质量管理范围。
纳入或列入事项
-/
def check_572b128e372c_11 : Rule := ⟨.includeIn "建设工程质量管理范围", "市、县、区人民政府城市管理、住房城乡建设、交通运输、水利等部门", "海绵城市建设"⟩
theorem rule_572b128e372c_11 (e : Evidence) :
    review check_572b128e372c_11 e = .missing ↔ gap check_572b128e372c_11 e :=
  gap_iff check_572b128e372c_11 e
example : tests check_572b128e372c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十一条（节选）　贾鲁河干流及其主要支流跨汛期施工的涉河工程项目，应当制定工程度汛方案，
制定文件
-/
def check_f66a9407ccef_41 : Rule := ⟨.formulate, "贾鲁河干流及其主要支流跨汛期施工的涉河工程项目，", "工程度汛方案"⟩
theorem rule_f66a9407ccef_41 (e : Evidence) :
    review check_f66a9407ccef_41 e = .missing ↔ gap check_f66a9407ccef_41 e :=
  gap_iff check_f66a9407ccef_41 e
example : tests check_f66a9407ccef_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
