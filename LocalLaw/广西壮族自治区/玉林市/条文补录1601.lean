import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第九条（节选）　市、县（市、区）人民政府应当建立招商项目评估机制，
建立或设立事项
-/
def check_5098b20a3cfb_9 : Rule := ⟨.establish, "市、县（市、区）人民政府", "招商项目评估机制"⟩
theorem rule_5098b20a3cfb_9 (e : Evidence) :
    review check_5098b20a3cfb_9 e = .missing ↔ gap check_5098b20a3cfb_9 e :=
  gap_iff check_5098b20a3cfb_9 e
example : tests check_5098b20a3cfb_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十一条（节选）　市、县（市、区）人民政府应当将传统村落保护所需经费列入本级财政预算，
纳入或列入事项
-/
def check_654e8fc2e62e_11 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "传统村落保护所需经费"⟩
theorem rule_654e8fc2e62e_11 (e : Evidence) :
    review check_654e8fc2e62e_11 e = .missing ↔ gap check_654e8fc2e62e_11 e :=
  gap_iff check_654e8fc2e62e_11 e
example : tests check_654e8fc2e62e_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三十二条（节选）　县（市、区）人民政府应当建立传统村落保护社会监督员制度，
建立或设立事项
-/
def check_654e8fc2e62e_32 : Rule := ⟨.establish, "县（市、区）人民政府", "传统村落保护社会监督员制度"⟩
theorem rule_654e8fc2e62e_32 (e : Evidence) :
    review check_654e8fc2e62e_32 e = .missing ↔ gap check_654e8fc2e62e_32 e :=
  gap_iff check_654e8fc2e62e_32 e
example : tests check_654e8fc2e62e_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第四条（节选）　市、县（市）人民政府应当将北流河流域生态环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_2494185dbe1c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "北流河流域生态环境保护工作"⟩
theorem rule_2494185dbe1c_4 (e : Evidence) :
    review check_2494185dbe1c_4 e = .missing ↔ gap check_2494185dbe1c_4 e :=
  gap_iff check_2494185dbe1c_4 e
example : tests check_2494185dbe1c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第七条（节选）　市、县（市）人民政府应当建立健全北流河流域生态保护补偿机制。
建立与健全事项
-/
def check_2494185dbe1c_7 : Rule := ⟨.both, "市、县（市）人民政府", "北流河流域生态保护补偿机制"⟩
theorem rule_2494185dbe1c_7 (e : Evidence) :
    review check_2494185dbe1c_7 e = .missing ↔ gap check_2494185dbe1c_7 e :=
  gap_iff check_2494185dbe1c_7 e
example : tests check_2494185dbe1c_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第七条（节选）　市、县（市、区）人民政府应当把城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_cd9587d1fa35_7 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "城市市容和环境卫生事业"⟩
theorem rule_cd9587d1fa35_7 (e : Evidence) :
    review check_cd9587d1fa35_7 e = .missing ↔ gap check_cd9587d1fa35_7 e :=
  gap_iff check_cd9587d1fa35_7 e
example : tests check_cd9587d1fa35_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立多元主体参与的宣传机制，
建立或设立事项
-/
def check_7fd1e2458ee1_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "多元主体参与的宣传机制"⟩
theorem rule_7fd1e2458ee1_6 (e : Evidence) :
    review check_7fd1e2458ee1_6 e = .missing ↔ gap check_7fd1e2458ee1_6 e :=
  gap_iff check_7fd1e2458ee1_6 e
example : tests check_7fd1e2458ee1_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立健全跨区域文化和旅游协同发展机制，
建立与健全事项
-/
def check_7fd1e2458ee1_10 : Rule := ⟨.both, "市、县（市、区）人民政府", "跨区域文化和旅游协同发展机制"⟩
theorem rule_7fd1e2458ee1_10 (e : Evidence) :
    review check_7fd1e2458ee1_10 e = .missing ↔ gap check_7fd1e2458ee1_10 e :=
  gap_iff check_7fd1e2458ee1_10 e
example : tests check_7fd1e2458ee1_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当建立健全侨乡资源数据库，
建立与健全事项
-/
def check_7fd1e2458ee1_15 : Rule := ⟨.both, "市、县（市、区）人民政府及其有关部门", "侨乡资源数据库"⟩
theorem rule_7fd1e2458ee1_15 (e : Evidence) :
    review check_7fd1e2458ee1_15 e = .missing ↔ gap check_7fd1e2458ee1_15 e :=
  gap_iff check_7fd1e2458ee1_15 e
example : tests check_7fd1e2458ee1_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当健全文化和旅游投诉统一受理与分类分级的办理机制。
健全或完善事项
-/
def check_7fd1e2458ee1_33 : Rule := ⟨.improve, "市、县（市、区）人民政府", "文化和旅游投诉统一受理与分类分级的办理机制"⟩
theorem rule_7fd1e2458ee1_33 (e : Evidence) :
    review check_7fd1e2458ee1_33 e = .missing ↔ gap check_7fd1e2458ee1_33 e :=
  gap_iff check_7fd1e2458ee1_33 e
example : tests check_7fd1e2458ee1_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第十七条（节选）　县（市、区）、镇人民政府应当将乡村法治宣传教育场所建设纳入村庄规划，
纳入或列入事项
-/
def check_64aa5dbb1016_17 : Rule := ⟨.includeIn "村庄规划", "县（市、区）、镇人民政府", "乡村法治宣传教育场所建设"⟩
theorem rule_64aa5dbb1016_17 (e : Evidence) :
    review check_64aa5dbb1016_17 e = .missing ↔ gap check_64aa5dbb1016_17 e :=
  gap_iff check_64aa5dbb1016_17 e
example : tests check_64aa5dbb1016_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第四条（节选）　市、县（市、区）人民政府应当将秸秆露天禁烧和综合利用纳入生态环境保护规划，
纳入或列入事项
-/
def check_3d3bfb6d609e_4 : Rule := ⟨.includeIn "生态环境保护规划", "市、县（市、区）人民政府", "秸秆露天禁烧和综合利用"⟩
theorem rule_3d3bfb6d609e_4 (e : Evidence) :
    review check_3d3bfb6d609e_4 e = .missing ↔ gap check_3d3bfb6d609e_4 e :=
  gap_iff check_3d3bfb6d609e_4 e
example : tests check_3d3bfb6d609e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8
原文节选
第十一条（节选）　市、县（市、区）人民政府应当制定秸秆限时禁烧区焚烧工作方案，
制定文件
-/
def check_3d3bfb6d609e_11 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "秸秆限时禁烧区焚烧工作方案"⟩
theorem rule_3d3bfb6d609e_11 (e : Evidence) :
    review check_3d3bfb6d609e_11 e = .missing ↔ gap check_3d3bfb6d609e_11 e :=
  gap_iff check_3d3bfb6d609e_11 e
example : tests check_3d3bfb6d609e_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第六条（节选）　市、县（市、区）人民政府应当将绩效工作管理经费列入本级预算。
纳入或列入事项
-/
def check_9e157b928472_6 : Rule := ⟨.includeIn "本级预算", "市、县（市、区）人民政府", "绩效工作管理经费"⟩
theorem rule_9e157b928472_6 (e : Evidence) :
    review check_9e157b928472_6 e = .missing ↔ gap check_9e157b928472_6 e :=
  gap_iff check_9e157b928472_6 e
example : tests check_9e157b928472_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第七条（节选）　市人民政府和北流市、玉州区人民政府应当将苏烟水库饮用水水源保护工作所需经费列入本级财政预算。
纳入或列入事项
-/
def check_f9cf6eaa915d_7 : Rule := ⟨.includeIn "本级财政预算", "市人民政府和北流市、玉州区人民政府", "苏烟水库饮用水水源保护工作所需经费"⟩
theorem rule_f9cf6eaa915d_7 (e : Evidence) :
    review check_f9cf6eaa915d_7 e = .missing ↔ gap check_f9cf6eaa915d_7 e :=
  gap_iff check_f9cf6eaa915d_7 e
example : tests check_f9cf6eaa915d_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第八条（节选）　市人民政府和北流市、玉州区人民政府应当建立健全苏烟水库饮用水水源保护区域的生态补偿机制。
建立与健全事项
-/
def check_f9cf6eaa915d_8 : Rule := ⟨.both, "市人民政府和北流市、玉州区人民政府", "苏烟水库饮用水水源保护区域的生态补偿机制"⟩
theorem rule_f9cf6eaa915d_8 (e : Evidence) :
    review check_f9cf6eaa915d_8 e = .missing ↔ gap check_f9cf6eaa915d_8 e :=
  gap_iff check_f9cf6eaa915d_8 e
example : tests check_f9cf6eaa915d_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
