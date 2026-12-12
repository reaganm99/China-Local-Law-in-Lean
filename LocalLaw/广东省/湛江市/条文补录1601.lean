import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立健全政企沟通机制，
建立与健全事项
-/
def check_5f37970b3d5d_6 : Rule := ⟨.both, "市、县（市、区）人民政府", "政企沟通机制"⟩
theorem rule_5f37970b3d5d_6 (e : Evidence) :
    review check_5f37970b3d5d_6 e = .missing ↔ gap check_5f37970b3d5d_6 e :=
  gap_iff check_5f37970b3d5d_6 e
example : tests check_5f37970b3d5d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立突发事件动态分析评估和反馈机制，
建立或设立事项
-/
def check_5f37970b3d5d_21 : Rule := ⟨.establish, "市、县（市、区）人民政府", "突发事件动态分析评估和反馈机制"⟩
theorem rule_5f37970b3d5d_21 (e : Evidence) :
    review check_5f37970b3d5d_21 e = .missing ↔ gap check_5f37970b3d5d_21 e :=
  gap_iff check_5f37970b3d5d_21 e
example : tests check_5f37970b3d5d_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当建立政策兑现事项集成服务模式，
建立或设立事项
-/
def check_5f37970b3d5d_27 : Rule := ⟨.establish, "市、县（市、区）人民政府", "政策兑现事项集成服务模式"⟩
theorem rule_5f37970b3d5d_27 (e : Evidence) :
    review check_5f37970b3d5d_27 e = .missing ↔ gap check_5f37970b3d5d_27 e :=
  gap_iff check_5f37970b3d5d_27 e
example : tests check_5f37970b3d5d_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第三十一条（节选）　行业协会商会应当完善自律性管理约束机制，
健全或完善事项
-/
def check_5f37970b3d5d_31 : Rule := ⟨.improve, "行业协会商会", "自律性管理约束机制"⟩
theorem rule_5f37970b3d5d_31 (e : Evidence) :
    review check_5f37970b3d5d_31 e = .missing ↔ gap check_5f37970b3d5d_31 e :=
  gap_iff check_5f37970b3d5d_31 e
example : tests check_5f37970b3d5d_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四十八条（节选）　市、县（市、区）人民政府应当编制监管事项清单，
编制文件
-/
def check_5f37970b3d5d_48 : Rule := ⟨.compile, "市、县（市、区）人民政府", "监管事项清单"⟩
theorem rule_5f37970b3d5d_48 (e : Evidence) :
    review check_5f37970b3d5d_48 e = .missing ↔ gap check_5f37970b3d5d_48 e :=
  gap_iff check_5f37970b3d5d_48 e
example : tests check_5f37970b3d5d_48 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第五十二条（节选）　人民法院应当健全完善司法公开制度机制体系，
健全或完善事项
-/
def check_5f37970b3d5d_52 : Rule := ⟨.improve, "人民法院", "完善司法公开制度机制体系"⟩
theorem rule_5f37970b3d5d_52 (e : Evidence) :
    review check_5f37970b3d5d_52 e = .missing ↔ gap check_5f37970b3d5d_52 e :=
  gap_iff check_5f37970b3d5d_52 e
example : tests check_5f37970b3d5d_52 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第五十七条（节选）　市、县（市、区）人民政府应当建立营商环境的社会监督机制，
建立或设立事项
-/
def check_5f37970b3d5d_57 : Rule := ⟨.establish, "市、县（市、区）人民政府", "营商环境的社会监督机制"⟩
theorem rule_5f37970b3d5d_57 (e : Evidence) :
    review check_5f37970b3d5d_57 e = .missing ↔ gap check_5f37970b3d5d_57 e :=
  gap_iff check_5f37970b3d5d_57 e
example : tests check_5f37970b3d5d_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第十条（节选）　市、县（市）人民政府应当将确定的历史建筑纳入历史建筑保护名录，
纳入或列入事项
-/
def check_80df0ed8ef3c_10 : Rule := ⟨.includeIn "历史建筑保护名录", "市、县（市）人民政府", "确定的历史建筑"⟩
theorem rule_80df0ed8ef3c_10 (e : Evidence) :
    review check_80df0ed8ef3c_10 e = .missing ↔ gap check_80df0ed8ef3c_10 e :=
  gap_iff check_80df0ed8ef3c_10 e
example : tests check_80df0ed8ef3c_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十五条（节选）　集贸市场的开办者、经营管理者应当建立健全环境卫生制度，
建立与健全事项
-/
def check_da9342de2aa1_45 : Rule := ⟨.both, "集贸市场的开办者、经营管理者", "环境卫生制度"⟩
theorem rule_da9342de2aa1_45 (e : Evidence) :
    review check_da9342de2aa1_45 e = .missing ↔ gap check_da9342de2aa1_45 e :=
  gap_iff check_da9342de2aa1_45 e
example : tests check_da9342de2aa1_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立文明行为记录制度和激励机制，
建立或设立事项
-/
def check_ac42e859a8df_13 : Rule := ⟨.establish, "市、县（市、区）人民政府", "文明行为记录制度和激励机制"⟩
theorem rule_ac42e859a8df_13 (e : Evidence) :
    review check_ac42e859a8df_13 e = .missing ↔ gap check_ac42e859a8df_13 e :=
  gap_iff check_ac42e859a8df_13 e
example : tests check_ac42e859a8df_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第十四条（节选）　市、县（市、区）人民政府及有关部门应当建立英雄、道德模范等先进人物的保障和激励机制，
建立或设立事项
-/
def check_ac42e859a8df_14 : Rule := ⟨.establish, "市、县（市、区）人民政府及有关部门", "英雄、道德模范等先进人物的保障和激励机制"⟩
theorem rule_ac42e859a8df_14 (e : Evidence) :
    review check_ac42e859a8df_14 e = .missing ↔ gap check_ac42e859a8df_14 e :=
  gap_iff check_ac42e859a8df_14 e
example : tests check_ac42e859a8df_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第四条（节选）　市、县（市、区）人民政府应当将物业管理工作纳入现代服务业发展规划、社区建设和城市治理工作体系，
纳入或列入事项
-/
def check_fe565ba2ea69_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和城市治理工作体系", "市、县（市、区）人民政府", "物业管理工作"⟩
theorem rule_fe565ba2ea69_4 (e : Evidence) :
    review check_fe565ba2ea69_4 e = .missing ↔ gap check_fe565ba2ea69_4 e :=
  gap_iff check_fe565ba2ea69_4 e
example : tests check_fe565ba2ea69_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第三条（节选）　市、县（市、区）人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2c29fa8beeac_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "生活垃圾分类管理工作"⟩
theorem rule_2c29fa8beeac_3 (e : Evidence) :
    review check_2c29fa8beeac_3 e = .missing ↔ gap check_2c29fa8beeac_3 e :=
  gap_iff check_2c29fa8beeac_3 e
example : tests check_2c29fa8beeac_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立生活垃圾源头分类减量的激励机制，
建立或设立事项
-/
def check_2c29fa8beeac_21 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生活垃圾源头分类减量的激励机制"⟩
theorem rule_2c29fa8beeac_21 (e : Evidence) :
    review check_2c29fa8beeac_21 e = .missing ↔ gap check_2c29fa8beeac_21 e :=
  gap_iff check_2c29fa8beeac_21 e
example : tests check_2c29fa8beeac_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十七条（节选）　国家机关、企业事业单位、社会团体和其他组织，应当把学习掌握生活垃圾分类知识和履行分类投放义务等内容纳入本系统、本单位日常教育内容。
纳入或列入事项
-/
def check_2c29fa8beeac_27 : Rule := ⟨.includeIn "本系统、本单位日常教育内容", "国家机关、企业事业单位、社会团体和其他组织，", "学习掌握生活垃圾分类知识和履行分类投放义务等内容"⟩
theorem rule_2c29fa8beeac_27 (e : Evidence) :
    review check_2c29fa8beeac_27 e = .missing ↔ gap check_2c29fa8beeac_27 e :=
  gap_iff check_2c29fa8beeac_27 e
example : tests check_2c29fa8beeac_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十八条（节选）　中小学校、职业学校、高等院校应当将生活垃圾分类知识纳入日常教育，
纳入或列入事项
-/
def check_2c29fa8beeac_28 : Rule := ⟨.includeIn "日常教育", "中小学校、职业学校、高等院校", "生活垃圾分类知识"⟩
theorem rule_2c29fa8beeac_28 (e : Evidence) :
    review check_2c29fa8beeac_28 e = .missing ↔ gap check_2c29fa8beeac_28 e :=
  gap_iff check_2c29fa8beeac_28 e
example : tests check_2c29fa8beeac_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当建立生活垃圾分类管理综合考核制度，
建立或设立事项
-/
def check_2c29fa8beeac_31 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生活垃圾分类管理综合考核制度"⟩
theorem rule_2c29fa8beeac_31 (e : Evidence) :
    review check_2c29fa8beeac_31 e = .missing ↔ gap check_2c29fa8beeac_31 e :=
  gap_iff check_2c29fa8beeac_31 e
example : tests check_2c29fa8beeac_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第七条（节选）　教育行政部门、学校应当将电动自行车道路交通安全和消防安全教育纳入法治教育的内容。
纳入或列入事项
-/
def check_78d00f07eaef_7 : Rule := ⟨.includeIn "法治教育的内容", "教育行政部门、学校", "电动自行车道路交通安全和消防安全教育"⟩
theorem rule_78d00f07eaef_7 (e : Evidence) :
    review check_78d00f07eaef_7 e = .missing ↔ gap check_78d00f07eaef_7 e :=
  gap_iff check_78d00f07eaef_7 e
example : tests check_78d00f07eaef_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第十条（节选）　市人民政府应当制定电动自行车登记上牌的管理办法。
制定文件
-/
def check_78d00f07eaef_10 : Rule := ⟨.formulate, "市人民政府", "电动自行车登记上牌的管理办法"⟩
theorem rule_78d00f07eaef_10 (e : Evidence) :
    review check_78d00f07eaef_10 e = .missing ↔ gap check_78d00f07eaef_10 e :=
  gap_iff check_78d00f07eaef_10 e
example : tests check_78d00f07eaef_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
