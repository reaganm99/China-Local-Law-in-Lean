import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第四条（节选）　市、县（区）人民政府应当把市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c6fdfacb15a4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "市容和环境卫生事业"⟩
theorem rule_c6fdfacb15a4_4 (e : Evidence) :
    review check_c6fdfacb15a4_4 e = .missing ↔ gap check_c6fdfacb15a4_4 e :=
  gap_iff check_c6fdfacb15a4_4 e
example : tests check_c6fdfacb15a4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第十五条（节选）　市、县（区）人民政府应当建立责任考评制度，
建立或设立事项
-/
def check_c6fdfacb15a4_15 : Rule := ⟨.establish, "市、县（区）人民政府", "责任考评制度"⟩
theorem rule_c6fdfacb15a4_15 (e : Evidence) :
    review check_c6fdfacb15a4_15 e = .missing ↔ gap check_c6fdfacb15a4_15 e :=
  gap_iff check_c6fdfacb15a4_15 e
example : tests check_c6fdfacb15a4_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立垃圾分类制度，
建立或设立事项
-/
def check_c6fdfacb15a4_35 : Rule := ⟨.establish, "市、县（区）人民政府", "垃圾分类制度"⟩
theorem rule_c6fdfacb15a4_35 (e : Evidence) :
    review check_c6fdfacb15a4_35 e = .missing ↔ gap check_c6fdfacb15a4_35 e :=
  gap_iff check_c6fdfacb15a4_35 e
example : tests check_c6fdfacb15a4_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第十二条（节选）　市、县（市、区）人民政府应当制定民宿专业人才培养专项计划，
制定文件
-/
def check_1a0c1522651b_12 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "民宿专业人才培养专项计划"⟩
theorem rule_1a0c1522651b_12 (e : Evidence) :
    review check_1a0c1522651b_12 e = .missing ↔ gap check_1a0c1522651b_12 e :=
  gap_iff check_1a0c1522651b_12 e
example : tests check_1a0c1522651b_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当建立健全矛盾纠纷多元化解机制，
建立与健全事项
-/
def check_1a0c1522651b_25 : Rule := ⟨.both, "市、县（市、区）人民政府", "矛盾纠纷多元化解机制"⟩
theorem rule_1a0c1522651b_25 (e : Evidence) :
    review check_1a0c1522651b_25 e = .missing ↔ gap check_1a0c1522651b_25 e :=
  gap_iff check_1a0c1522651b_25 e
example : tests check_1a0c1522651b_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第二十九条（节选）　市、县（市、区）精神文明建设工作机构应当将红色文化保护传承工作纳入精神文明创建考核评价体系，
纳入或列入事项
-/
def check_baf2b0814e43_29 : Rule := ⟨.includeIn "精神文明创建考核评价体系", "市、县（市、区）精神文明建设工作机构", "红色文化保护传承工作"⟩
theorem rule_baf2b0814e43_29 (e : Evidence) :
    review check_baf2b0814e43_29 e = .missing ↔ gap check_baf2b0814e43_29 e :=
  gap_iff check_baf2b0814e43_29 e
example : tests check_baf2b0814e43_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十七条（节选）　市、雅鲁藏布江流域县（区）人民政府应当建立严格的生态保护管控制度，
建立或设立事项
-/
def check_bca12989c8dc_27 : Rule := ⟨.establish, "市、雅鲁藏布江流域县（区）人民政府", "严格的生态保护管控制度"⟩
theorem rule_bca12989c8dc_27 (e : Evidence) :
    review check_bca12989c8dc_27 e = .missing ↔ gap check_bca12989c8dc_27 e :=
  gap_iff check_bca12989c8dc_27 e
example : tests check_bca12989c8dc_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
