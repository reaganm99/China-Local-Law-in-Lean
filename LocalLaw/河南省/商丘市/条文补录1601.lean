import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第六条（节选）　市、县（市）、区人民政府教育督导机构应当将中小学校、幼儿园布局专项规划和建设执行情况纳入教育督导范围，
纳入或列入事项
-/
def check_66a9bb86ca12_6 : Rule := ⟨.includeIn "教育督导范围", "市、县（市）、区人民政府教育督导机构", "中小学校、幼儿园布局专项规划和建设执行情况"⟩
theorem rule_66a9bb86ca12_6 (e : Evidence) :
    review check_66a9bb86ca12_6 e = .missing ↔ gap check_66a9bb86ca12_6 e :=
  gap_iff check_66a9bb86ca12_6 e
example : tests check_66a9bb86ca12_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当建立人才培养激励保障机制，
建立或设立事项
-/
def check_fb1d9cc573bc_14 : Rule := ⟨.establish, "市、县（市、区）人民政府及其有关部门", "人才培养激励保障机制"⟩
theorem rule_fb1d9cc573bc_14 (e : Evidence) :
    review check_fb1d9cc573bc_14 e = .missing ↔ gap check_fb1d9cc573bc_14 e :=
  gap_iff check_fb1d9cc573bc_14 e
example : tests check_fb1d9cc573bc_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第三十条（节选）　市、县（市、区）人民政府应当建立营商环境诉求受理制度，
建立或设立事项
-/
def check_fb1d9cc573bc_30 : Rule := ⟨.establish, "市、县（市、区）人民政府", "营商环境诉求受理制度"⟩
theorem rule_fb1d9cc573bc_30 (e : Evidence) :
    review check_fb1d9cc573bc_30 e = .missing ↔ gap check_fb1d9cc573bc_30 e :=
  gap_iff check_fb1d9cc573bc_30 e
example : tests check_fb1d9cc573bc_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第十五条（节选）　市、县（市）、区人民政府应当建立健全农田机井沟渠管护资金投入机制，
建立与健全事项
-/
def check_436f31576348_15 : Rule := ⟨.both, "市、县（市）、区人民政府", "农田机井沟渠管护资金投入机制"⟩
theorem rule_436f31576348_15 (e : Evidence) :
    review check_436f31576348_15 e = .missing ↔ gap check_436f31576348_15 e :=
  gap_iff check_436f31576348_15 e
example : tests check_436f31576348_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第三十三条（节选）　市、县（市）人民政府应当建立城市公共供水企业政策性亏损财政补偿机制。
建立或设立事项
-/
def check_ec39fe8976c3_33 : Rule := ⟨.establish, "市、县（市）人民政府", "城市公共供水企业政策性亏损财政补偿机制"⟩
theorem rule_ec39fe8976c3_33 (e : Evidence) :
    review check_ec39fe8976c3_33 e = .missing ↔ gap check_ec39fe8976c3_33 e :=
  gap_iff check_ec39fe8976c3_33 e
example : tests check_ec39fe8976c3_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文节选
第十条（节选）　市、县（市）、区人民政府应当将城市市容和环境卫生工作纳入城市数字化管理系统，
纳入或列入事项
-/
def check_a6c9aa1e22f1_10 : Rule := ⟨.includeIn "城市数字化管理系统", "市、县（市）、区人民政府", "城市市容和环境卫生工作"⟩
theorem rule_a6c9aa1e22f1_10 (e : Evidence) :
    review check_a6c9aa1e22f1_10 e = .missing ↔ gap check_a6c9aa1e22f1_10 e :=
  gap_iff check_a6c9aa1e22f1_10 e
example : tests check_a6c9aa1e22f1_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当建立健全消防安全组织，
建立与健全事项
-/
def check_a8c97fc4fc55_4 : Rule := ⟨.both, "乡镇人民政府、街道办事处", "消防安全组织"⟩
theorem rule_a8c97fc4fc55_4 (e : Evidence) :
    review check_a8c97fc4fc55_4 e = .missing ↔ gap check_a8c97fc4fc55_4 e :=
  gap_iff check_a8c97fc4fc55_4 e
example : tests check_a8c97fc4fc55_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文节选
第十六条（节选）　市、县（市）、区人民政府对影响居民住宅区消防安全的区域性火灾隐患，应当制定整治方案，
制定文件
-/
def check_a8c97fc4fc55_16 : Rule := ⟨.formulate, "市、县（市）、区人民政府对影响居民住宅区消防安全的区域性火灾隐患，", "整治方案"⟩
theorem rule_a8c97fc4fc55_16 (e : Evidence) :
    review check_a8c97fc4fc55_16 e = .missing ↔ gap check_a8c97fc4fc55_16 e :=
  gap_iff check_a8c97fc4fc55_16 e
example : tests check_a8c97fc4fc55_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第十一条（节选）　市、县（市）、区人民政府应当建立健全人工影响天气工作机制，
建立与健全事项
-/
def check_ee5e55183f5b_11 : Rule := ⟨.both, "市、县（市）、区人民政府", "人工影响天气工作机制"⟩
theorem rule_ee5e55183f5b_11 (e : Evidence) :
    review check_ee5e55183f5b_11 e = .missing ↔ gap check_ee5e55183f5b_11 e :=
  gap_iff check_ee5e55183f5b_11 e
example : tests check_ee5e55183f5b_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第五条（节选）　市、县（市、区）人民政府负责本行政区域内淮海战役红色资源保护工作，应当将淮海战役红色资源保护纳入本级国民经济和社会发展规划、国土空间规划，
纳入或列入事项
-/
def check_797cf8e6ff6f_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、国土空间规划", "市、县（市、区）人民政府负责本行政区域内淮海战役红色资源保护工作，", "淮海战役红色资源保护"⟩
theorem rule_797cf8e6ff6f_5 (e : Evidence) :
    review check_797cf8e6ff6f_5 e = .missing ↔ gap check_797cf8e6ff6f_5 e :=
  gap_iff check_797cf8e6ff6f_5 e
example : tests check_797cf8e6ff6f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十二条（节选）　市、县（市、区）人民政府文化和旅游（文物）部门应当建立淮海战役红色资源名录数据库，
建立或设立事项
-/
def check_797cf8e6ff6f_12 : Rule := ⟨.establish, "市、县（市、区）人民政府文化和旅游（文物）部门", "淮海战役红色资源名录数据库"⟩
theorem rule_797cf8e6ff6f_12 (e : Evidence) :
    review check_797cf8e6ff6f_12 e = .missing ↔ gap check_797cf8e6ff6f_12 e :=
  gap_iff check_797cf8e6ff6f_12 e
example : tests check_797cf8e6ff6f_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
