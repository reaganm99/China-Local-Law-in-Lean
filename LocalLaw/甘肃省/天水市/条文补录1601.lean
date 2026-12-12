import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第二十二条（节选）　市、县（区）人民政府应当制定文化和旅游发展规划，
制定文件
-/
def check_ca3df2e419b8_22 : Rule := ⟨.formulate, "市、县（区）人民政府", "文化和旅游发展规划"⟩
theorem rule_ca3df2e419b8_22 (e : Evidence) :
    review check_ca3df2e419b8_22 e = .missing ↔ gap check_ca3df2e419b8_22 e :=
  gap_iff check_ca3df2e419b8_22 e
example : tests check_ca3df2e419b8_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第十一条（节选）　市、县区公安机关应当建立养犬管理服务信息系统，
建立或设立事项
-/
def check_00d8551127d1_11 : Rule := ⟨.establish, "市、县区公安机关", "养犬管理服务信息系统"⟩
theorem rule_00d8551127d1_11 (e : Evidence) :
    review check_00d8551127d1_11 e = .missing ↔ gap check_00d8551127d1_11 e :=
  gap_iff check_00d8551127d1_11 e
example : tests check_00d8551127d1_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第二十五条（节选）　犬只留检收容场所应当建立犬只领养制度，
建立或设立事项
-/
def check_00d8551127d1_25 : Rule := ⟨.establish, "犬只留检收容场所", "犬只领养制度"⟩
theorem rule_00d8551127d1_25 (e : Evidence) :
    review check_00d8551127d1_25 e = .missing ↔ gap check_00d8551127d1_25 e :=
  gap_iff check_00d8551127d1_25 e
example : tests check_00d8551127d1_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第六条（节选）　市、县区人民政府应当将古树名木日常管护以及抢救、复壮等保护管理经费列入同级财政预算。
纳入或列入事项
-/
def check_218e73942c8d_6 : Rule := ⟨.includeIn "同级财政预算", "市、县区人民政府", "古树名木日常管护以及抢救、复壮等保护管理经费"⟩
theorem rule_218e73942c8d_6 (e : Evidence) :
    review check_218e73942c8d_6 e = .missing ↔ gap check_218e73942c8d_6 e :=
  gap_iff check_218e73942c8d_6 e
example : tests check_218e73942c8d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第六条（节选）　市、工程沿线县区人民政府应当制定本行政区域内的城区引洮供水工程设施安全突发事件应急预案。
制定文件
-/
def check_404384988d46_6 : Rule := ⟨.formulate, "市、工程沿线县区人民政府", "本行政区域内的城区引洮供水工程设施安全突发事件应急预案"⟩
theorem rule_404384988d46_6 (e : Evidence) :
    review check_404384988d46_6 e = .missing ↔ gap check_404384988d46_6 e :=
  gap_iff check_404384988d46_6 e
example : tests check_404384988d46_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第五条（节选）　市人民政府、秦安县人民政府应当将大地湾遗址保护纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_a1631e0166f2_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市人民政府、秦安县人民政府", "大地湾遗址保护"⟩
theorem rule_a1631e0166f2_5 (e : Evidence) :
    review check_a1631e0166f2_5 e = .missing ↔ gap check_a1631e0166f2_5 e :=
  gap_iff check_a1631e0166f2_5 e
example : tests check_a1631e0166f2_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第十三条（节选）　市、武山县人民政府应当建立武山旋鼓舞保护传承人才培养机制，
建立或设立事项
-/
def check_d69c52f8a0f0_13 : Rule := ⟨.establish, "市、武山县人民政府", "武山旋鼓舞保护传承人才培养机制"⟩
theorem rule_d69c52f8a0f0_13 (e : Evidence) :
    review check_d69c52f8a0f0_13 e = .missing ↔ gap check_d69c52f8a0f0_13 e :=
  gap_iff check_d69c52f8a0f0_13 e
example : tests check_d69c52f8a0f0_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第四条（节选）　市、县（区）人民政府应当将海绵城市建设管理工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_3391d8373615_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "海绵城市建设管理工作"⟩
theorem rule_3391d8373615_4 (e : Evidence) :
    review check_3391d8373615_4 e = .missing ↔ gap check_3391d8373615_4 e :=
  gap_iff check_3391d8373615_4 e
example : tests check_3391d8373615_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e
原文节选
第十条（节选）　市、县（区）人民政府住房和城乡建设部门应当制定海绵城市年度建设计划，
制定文件
-/
def check_3391d8373615_10 : Rule := ⟨.formulate, "市、县（区）人民政府住房和城乡建设部门", "海绵城市年度建设计划"⟩
theorem rule_3391d8373615_10 (e : Evidence) :
    review check_3391d8373615_10 e = .missing ↔ gap check_3391d8373615_10 e :=
  gap_iff check_3391d8373615_10 e
example : tests check_3391d8373615_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第八条（节选）　市、县（区）人民政府应当建立健全渭河流域突发生态环境事件应急联动工作机制，
建立与健全事项
-/
def check_0deb042d1e21_8 : Rule := ⟨.both, "市、县（区）人民政府", "渭河流域突发生态环境事件应急联动工作机制"⟩
theorem rule_0deb042d1e21_8 (e : Evidence) :
    review check_0deb042d1e21_8 e = .missing ↔ gap check_0deb042d1e21_8 e :=
  gap_iff check_0deb042d1e21_8 e
example : tests check_0deb042d1e21_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十五条（节选）　市、县（区）人民政府应当将渭河流域生态保护和高质量发展工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_0deb042d1e21_15 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "渭河流域生态保护和高质量发展工作"⟩
theorem rule_0deb042d1e21_15 (e : Evidence) :
    review check_0deb042d1e21_15 e = .missing ↔ gap check_0deb042d1e21_15 e :=
  gap_iff check_0deb042d1e21_15 e
example : tests check_0deb042d1e21_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六十一条（节选）　市、县（区）人民政府应当建立对外开放平台，
建立或设立事项
-/
def check_0deb042d1e21_61 : Rule := ⟨.establish, "市、县（区）人民政府", "对外开放平台"⟩
theorem rule_0deb042d1e21_61 (e : Evidence) :
    review check_0deb042d1e21_61 e = .missing ↔ gap check_0deb042d1e21_61 e :=
  gap_iff check_0deb042d1e21_61 e
example : tests check_0deb042d1e21_61 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十九条（节选）　市、县（区）人民政府应当将花牛苹果产业发展扶持资金纳入本级财政预算，
纳入或列入事项
-/
def check_355c0388731a_19 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "花牛苹果产业发展扶持资金"⟩
theorem rule_355c0388731a_19 (e : Evidence) :
    review check_355c0388731a_19 e = .missing ↔ gap check_355c0388731a_19 e :=
  gap_iff check_355c0388731a_19 e
example : tests check_355c0388731a_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
