import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第十九条（节选）　市、县（市）区人民政府应当完善惠企政策兑现机制，
健全或完善事项
-/
def check_8ab36ce845a7_19 : Rule := ⟨.improve, "市、县（市）区人民政府", "惠企政策兑现机制"⟩
theorem rule_8ab36ce845a7_19 (e : Evidence) :
    review check_8ab36ce845a7_19 e = .missing ↔ gap check_8ab36ce845a7_19 e :=
  gap_iff check_8ab36ce845a7_19 e
example : tests check_8ab36ce845a7_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
原文节选
第二十四条（节选）　市、县（市）区人民政府应当建立健全人才引进、培养、选拔评价、激励保障等机制，
建立与健全事项
-/
def check_8ab36ce845a7_24 : Rule := ⟨.both, "市、县（市）区人民政府", "人才引进、培养、选拔评价、激励保障等机制"⟩
theorem rule_8ab36ce845a7_24 (e : Evidence) :
    review check_8ab36ce845a7_24 e = .missing ↔ gap check_8ab36ce845a7_24 e :=
  gap_iff check_8ab36ce845a7_24 e
example : tests check_8ab36ce845a7_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第六条（节选）　市、县（市）区人民政府应当将城市管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f4b7ae0af577_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "城市管理工作"⟩
theorem rule_f4b7ae0af577_6 (e : Evidence) :
    review check_f4b7ae0af577_6 e = .missing ↔ gap check_f4b7ae0af577_6 e :=
  gap_iff check_f4b7ae0af577_6 e
example : tests check_f4b7ae0af577_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第五条（节选）　市、县（区）人民政府应当将居家养老服务工作所需资金和工作经费列入本级财政预算。
纳入或列入事项
-/
def check_1904fff16654_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "居家养老服务工作所需资金和工作经费"⟩
theorem rule_1904fff16654_5 (e : Evidence) :
    review check_1904fff16654_5 e = .missing ↔ gap check_1904fff16654_5 e :=
  gap_iff check_1904fff16654_5 e
example : tests check_1904fff16654_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第二十五条（节选）　市、县（区）人民政府民政部门应当建立居家养老服务举报投诉制度，
建立或设立事项
-/
def check_1904fff16654_25 : Rule := ⟨.establish, "市、县（区）人民政府民政部门", "居家养老服务举报投诉制度"⟩
theorem rule_1904fff16654_25 (e : Evidence) :
    review check_1904fff16654_25 e = .missing ↔ gap check_1904fff16654_25 e :=
  gap_iff check_1904fff16654_25 e
example : tests check_1904fff16654_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第六条（节选）　市、县（市）区人民政府应当建立健全房屋使用安全救助机制，
建立与健全事项
-/
def check_c2db54eb4bf2_6 : Rule := ⟨.both, "市、县（市）区人民政府", "房屋使用安全救助机制"⟩
theorem rule_c2db54eb4bf2_6 (e : Evidence) :
    review check_c2db54eb4bf2_6 e = .missing ↔ gap check_c2db54eb4bf2_6 e :=
  gap_iff check_c2db54eb4bf2_6 e
example : tests check_c2db54eb4bf2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第六条（节选）　市、县（市）区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_aa450d498e0e_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "文明行为促进工作"⟩
theorem rule_aa450d498e0e_6 (e : Evidence) :
    review check_aa450d498e0e_6 e = .missing ↔ gap check_aa450d498e0e_6 e :=
  gap_iff check_aa450d498e0e_6 e
example : tests check_aa450d498e0e_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第八条（节选）　机关、社会团体、企业事业单位和其他组织负责做好本单位爱国卫生工作，应当建立卫生管理制度，
建立或设立事项
-/
def check_01d12d6e9bbe_8 : Rule := ⟨.establish, "机关、社会团体、企业事业单位和其他组织负责做好本单位爱国卫生工作，", "卫生管理制度"⟩
theorem rule_01d12d6e9bbe_8 (e : Evidence) :
    review check_01d12d6e9bbe_8 e = .missing ↔ gap check_01d12d6e9bbe_8 e :=
  gap_iff check_01d12d6e9bbe_8 e
example : tests check_01d12d6e9bbe_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
原文节选
第九条（节选）　爱卫会应当建立投诉举报制度，
建立或设立事项
-/
def check_01d12d6e9bbe_9 : Rule := ⟨.establish, "爱卫会", "投诉举报制度"⟩
theorem rule_01d12d6e9bbe_9 (e : Evidence) :
    review check_01d12d6e9bbe_9 e = .missing ↔ gap check_01d12d6e9bbe_9 e :=
  gap_iff check_01d12d6e9bbe_9 e
example : tests check_01d12d6e9bbe_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第八条（节选）　市、县（市）区自然资源和规划部门应当将生活垃圾处理专项规划确定的有关设施布局纳入控制性详细规划。
纳入或列入事项
-/
def check_2488ea1ba969_8 : Rule := ⟨.includeIn "控制性详细规划", "市、县（市）区自然资源和规划部门", "生活垃圾处理专项规划确定的有关设施布局"⟩
theorem rule_2488ea1ba969_8 (e : Evidence) :
    review check_2488ea1ba969_8 e = .missing ↔ gap check_2488ea1ba969_8 e :=
  gap_iff check_2488ea1ba969_8 e
example : tests check_2488ea1ba969_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第十七条（节选）　市、县（市）区人民政府应当建立生活垃圾源头减量、全程分类、资源化利用、无害化处理的监督检查制度。
建立或设立事项
-/
def check_2488ea1ba969_17 : Rule := ⟨.establish, "市、县（市）区人民政府", "生活垃圾源头减量、全程分类、资源化利用、无害化处理的监督检查制度"⟩
theorem rule_2488ea1ba969_17 (e : Evidence) :
    review check_2488ea1ba969_17 e = .missing ↔ gap check_2488ea1ba969_17 e :=
  gap_iff check_2488ea1ba969_17 e
example : tests check_2488ea1ba969_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第二十六条（节选）　市、县（区）人民政府负责特种设备安全监督管理的部门应当建立电梯安全监督举报制度，
建立或设立事项
-/
def check_6ff06faa899d_26 : Rule := ⟨.establish, "市、县（区）人民政府负责特种设备安全监督管理的部门", "电梯安全监督举报制度"⟩
theorem rule_6ff06faa899d_26 (e : Evidence) :
    review check_6ff06faa899d_26 e = .missing ↔ gap check_6ff06faa899d_26 e :=
  gap_iff check_6ff06faa899d_26 e
example : tests check_6ff06faa899d_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第十四条（节选）　市人民政府文化主管部门应当建立芜湖铁画样稿版权数据库和芜湖铁画原创作品、首发作品以及各类获奖作品数据库，
建立或设立事项
-/
def check_6c5f913967a1_14 : Rule := ⟨.establish, "市人民政府文化主管部门", "芜湖铁画样稿版权数据库和芜湖铁画原创作品、首发作品以及各类获奖作品数据库"⟩
theorem rule_6c5f913967a1_14 (e : Evidence) :
    review check_6c5f913967a1_14 e = .missing ↔ gap check_6c5f913967a1_14 e :=
  gap_iff check_6c5f913967a1_14 e
example : tests check_6c5f913967a1_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
