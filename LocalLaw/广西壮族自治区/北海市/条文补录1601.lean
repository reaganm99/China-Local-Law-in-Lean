import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第六条（节选）　市、县（区）人民政府应当将农贸市场监督管理工作经费纳入年度本级财政预算，
纳入或列入事项
-/
def check_1ceda34ac6d6_6 : Rule := ⟨.includeIn "年度本级财政预算", "市、县（区）人民政府", "农贸市场监督管理工作经费"⟩
theorem rule_1ceda34ac6d6_6 (e : Evidence) :
    review check_1ceda34ac6d6_6 e = .missing ↔ gap check_1ceda34ac6d6_6 e :=
  gap_iff check_1ceda34ac6d6_6 e
example : tests check_1ceda34ac6d6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第九条（节选）　市、县人民政府应当将合浦汉墓群保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_8db319d20e08_9 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县人民政府", "合浦汉墓群保护工作"⟩
theorem rule_8db319d20e08_9 (e : Evidence) :
    review check_8db319d20e08_9 e = .missing ↔ gap check_8db319d20e08_9 e :=
  gap_iff check_8db319d20e08_9 e
example : tests check_8db319d20e08_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第十二条（节选）　合浦县人民政府应当将合浦汉墓群保护总体规划纳入本级城乡建设总体规划，
纳入或列入事项
-/
def check_8db319d20e08_12 : Rule := ⟨.includeIn "本级城乡建设总体规划", "合浦县人民政府", "合浦汉墓群保护总体规划"⟩
theorem rule_8db319d20e08_12 (e : Evidence) :
    review check_8db319d20e08_12 e = .missing ↔ gap check_8db319d20e08_12 e :=
  gap_iff check_8db319d20e08_12 e
example : tests check_8db319d20e08_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第四条（节选）　市、县（区）人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_1a2c3b94b74e_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（区）人民政府", "市容和环境卫生事业"⟩
theorem rule_1a2c3b94b74e_4 (e : Evidence) :
    review check_1a2c3b94b74e_4 e = .missing ↔ gap check_1a2c3b94b74e_4 e :=
  gap_iff check_1a2c3b94b74e_4 e
example : tests check_1a2c3b94b74e_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第七条（节选）　市、县（区）人民政府应当将促进民宿发展所需经费列入本级财政预算，
纳入或列入事项
-/
def check_81b656b923e3_7 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "促进民宿发展所需经费"⟩
theorem rule_81b656b923e3_7 (e : Evidence) :
    review check_81b656b923e3_7 e = .missing ↔ gap check_81b656b923e3_7 e :=
  gap_iff check_81b656b923e3_7 e
example : tests check_81b656b923e3_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二十五条（节选）　市、县（区）人民政府应当完善矛盾纠纷多元调处化解机制，
健全或完善事项
-/
def check_81b656b923e3_25 : Rule := ⟨.improve, "市、县（区）人民政府", "矛盾纠纷多元调处化解机制"⟩
theorem rule_81b656b923e3_25 (e : Evidence) :
    review check_81b656b923e3_25 e = .missing ↔ gap check_81b656b923e3_25 e :=
  gap_iff check_81b656b923e3_25 e
example : tests check_81b656b923e3_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第九条（节选）　市、县（区）人民政府应当将本行政区域内的海丝史迹保护工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_cdb6d0aa831b_9 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府", "本行政区域内的海丝史迹保护工作"⟩
theorem rule_cdb6d0aa831b_9 (e : Evidence) :
    review check_cdb6d0aa831b_9 e = .missing ↔ gap check_cdb6d0aa831b_9 e :=
  gap_iff check_cdb6d0aa831b_9 e
example : tests check_cdb6d0aa831b_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第十一条（节选）　教育行政主管部门应当将海丝史迹保护利用常识纳入中小学教育内容，
纳入或列入事项
-/
def check_cdb6d0aa831b_11 : Rule := ⟨.includeIn "中小学教育内容", "教育行政主管部门", "海丝史迹保护利用常识"⟩
theorem rule_cdb6d0aa831b_11 (e : Evidence) :
    review check_cdb6d0aa831b_11 e = .missing ↔ gap check_cdb6d0aa831b_11 e :=
  gap_iff check_cdb6d0aa831b_11 e
example : tests check_cdb6d0aa831b_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第二十九条（节选）　涠洲岛建设项目应当制订节水和水污染防治方案，
制定文件
-/
def check_f3bf2095b7ad_29 : Rule := ⟨.formulate, "涠洲岛建设项目", "节水和水污染防治方案"⟩
theorem rule_f3bf2095b7ad_29 (e : Evidence) :
    review check_f3bf2095b7ad_29 e = .missing ↔ gap check_f3bf2095b7ad_29 e :=
  gap_iff check_f3bf2095b7ad_29 e
example : tests check_f3bf2095b7ad_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第九条（节选）　市、县（区）人民政府应当建立本级非物质文化遗产代表性项目名录，
建立或设立事项
-/
def check_167d3175d0d2_9 : Rule := ⟨.establish, "市、县（区）人民政府", "本级非物质文化遗产代表性项目名录"⟩
theorem rule_167d3175d0d2_9 (e : Evidence) :
    review check_167d3175d0d2_9 e = .missing ↔ gap check_167d3175d0d2_9 e :=
  gap_iff check_167d3175d0d2_9 e
example : tests check_167d3175d0d2_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第十七条（节选）　市、县（区）人民政府应当建立传承工作补助制度，
建立或设立事项
-/
def check_167d3175d0d2_17 : Rule := ⟨.establish, "市、县（区）人民政府", "传承工作补助制度"⟩
theorem rule_167d3175d0d2_17 (e : Evidence) :
    review check_167d3175d0d2_17 e = .missing ↔ gap check_167d3175d0d2_17 e :=
  gap_iff check_167d3175d0d2_17 e
example : tests check_167d3175d0d2_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
