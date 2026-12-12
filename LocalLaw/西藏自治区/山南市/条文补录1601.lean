import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第十五条（节选）　县（区、市）、乡（镇）人民政府和街道办事处应当建立村庄清洁行动长效机制，
建立或设立事项
-/
def check_f82f8e034892_15 : Rule := ⟨.establish, "县（区、市）、乡（镇）人民政府和街道办事处", "村庄清洁行动长效机制"⟩
theorem rule_f82f8e034892_15 (e : Evidence) :
    review check_f82f8e034892_15 e = .missing ↔ gap check_f82f8e034892_15 e :=
  gap_iff check_f82f8e034892_15 e
example : tests check_f82f8e034892_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第四条（节选）　市、县（区）人民政府应当将绿化工作纳入国民经济和社会发展计划、城市总体规划以及生态环境保护规划，
纳入或列入事项
-/
def check_97f37fe3d4c7_4 : Rule := ⟨.includeIn "国民经济和社会发展计划、城市总体规划以及生态环境保护规划", "市、县（区）人民政府", "绿化工作"⟩
theorem rule_97f37fe3d4c7_4 (e : Evidence) :
    review check_97f37fe3d4c7_4 e = .missing ↔ gap check_97f37fe3d4c7_4 e :=
  gap_iff check_97f37fe3d4c7_4 e
example : tests check_97f37fe3d4c7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第三十二条（节选）　市、县（区）人民政府应当完善林权的确权、登记和颁证制度。
健全或完善事项
-/
def check_97f37fe3d4c7_32 : Rule := ⟨.improve, "市、县（区）人民政府", "林权的确权、登记和颁证制度"⟩
theorem rule_97f37fe3d4c7_32 (e : Evidence) :
    review check_97f37fe3d4c7_32 e = .missing ↔ gap check_97f37fe3d4c7_32 e :=
  gap_iff check_97f37fe3d4c7_32 e
example : tests check_97f37fe3d4c7_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第六条（节选）　市、县（区、市）人民政府应当将城市建设管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_45e070625b82_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区、市）人民政府", "城市建设管理工作"⟩
theorem rule_45e070625b82_6 (e : Evidence) :
    review check_45e070625b82_6 e = .missing ↔ gap check_45e070625b82_6 e :=
  gap_iff check_45e070625b82_6 e
example : tests check_45e070625b82_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第四十四条（节选）　市、县（区、市）人民政府应当建立城市运行管理服务平台，
建立或设立事项
-/
def check_45e070625b82_44 : Rule := ⟨.establish, "市、县（区、市）人民政府", "城市运行管理服务平台"⟩
theorem rule_45e070625b82_44 (e : Evidence) :
    review check_45e070625b82_44 e = .missing ↔ gap check_45e070625b82_44 e :=
  gap_iff check_45e070625b82_44 e
example : tests check_45e070625b82_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第七条（节选）　市、县（区、市）人民政府应当建立政府有关部门、行业、企业、媒体、公众等参与的文化旅游营销机制，
建立或设立事项
-/
def check_1e7beb315855_7 : Rule := ⟨.establish, "市、县（区、市）人民政府", "政府有关部门、行业、企业、媒体、公众等参与的文化旅游营销机制"⟩
theorem rule_1e7beb315855_7 (e : Evidence) :
    review check_1e7beb315855_7 e = .missing ↔ gap check_1e7beb315855_7 e :=
  gap_iff check_1e7beb315855_7 e
example : tests check_1e7beb315855_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第五条（节选）　市、县（区）人民政府应当将红色文化资源保护利用纳入本级国民经济和社会发展规划、国土空间规划,划定保护范围，
纳入或列入事项
-/
def check_5b6f965d9a34_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划、国土空间规划,划定保护范围", "市、县（区）人民政府", "红色文化资源保护利用"⟩
theorem rule_5b6f965d9a34_5 (e : Evidence) :
    review check_5b6f965d9a34_5 e = .missing ↔ gap check_5b6f965d9a34_5 e :=
  gap_iff check_5b6f965d9a34_5 e
example : tests check_5b6f965d9a34_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第六条（节选）　市、县（区）人民政府应当设立红色文化资源保护利用专家咨询委员会，
建立或设立事项
-/
def check_5b6f965d9a34_6 : Rule := ⟨.establish, "市、县（区）人民政府", "红色文化资源保护利用专家咨询委员会"⟩
theorem rule_5b6f965d9a34_6 (e : Evidence) :
    review check_5b6f965d9a34_6 e = .missing ↔ gap check_5b6f965d9a34_6 e :=
  gap_iff check_5b6f965d9a34_6 e
example : tests check_5b6f965d9a34_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第三十一条（节选）　市、县（区）人民政府应当将红色文化资源利用纳入本区域旅游发展规划，
纳入或列入事项
-/
def check_5b6f965d9a34_31 : Rule := ⟨.includeIn "本区域旅游发展规划", "市、县（区）人民政府", "红色文化资源利用"⟩
theorem rule_5b6f965d9a34_31 (e : Evidence) :
    review check_5b6f965d9a34_31 e = .missing ↔ gap check_5b6f965d9a34_31 e :=
  gap_iff check_5b6f965d9a34_31 e
example : tests check_5b6f965d9a34_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第二十六条（节选）　市、雅鲁藏布江流域县（区）人民政府应当建立严格的生态保护管控制度，
建立或设立事项
-/
def check_c45053ce1cc2_26 : Rule := ⟨.establish, "市、雅鲁藏布江流域县（区）人民政府", "严格的生态保护管控制度"⟩
theorem rule_c45053ce1cc2_26 (e : Evidence) :
    review check_c45053ce1cc2_26 e = .missing ↔ gap check_c45053ce1cc2_26 e :=
  gap_iff check_c45053ce1cc2_26 e
example : tests check_c45053ce1cc2_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第五条（节选）　市、县（区、市）人民政府应当将饮用水水源地保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_aa2f5b14d9e3_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区、市）人民政府", "饮用水水源地保护工作"⟩
theorem rule_aa2f5b14d9e3_5 (e : Evidence) :
    review check_aa2f5b14d9e3_5 e = .missing ↔ gap check_aa2f5b14d9e3_5 e :=
  gap_iff check_aa2f5b14d9e3_5 e
example : tests check_aa2f5b14d9e3_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
