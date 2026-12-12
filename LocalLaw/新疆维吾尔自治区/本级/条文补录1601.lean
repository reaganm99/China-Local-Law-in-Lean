import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第四十三条（节选）　各级党校（行政学院）、干部学院、社会主义学院应当把民族理论、民族政策和民族知识、铸牢中华民族共同体意识纳入培训计划和教育内容，
纳入或列入事项
-/
def check_4959a571f2ad_43 : Rule := ⟨.includeIn "培训计划和教育内容", "各级党校（行政学院）、干部学院、社会主义学院", "民族理论、民族政策和民族知识、铸牢中华民族共同体意识"⟩
theorem rule_4959a571f2ad_43 (e : Evidence) :
    review check_4959a571f2ad_43 e = .missing ↔ gap check_4959a571f2ad_43 e :=
  gap_iff check_4959a571f2ad_43 e
example : tests check_4959a571f2ad_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第二十五条（节选）　各级人民政府及有关部门、企业事业单位应当健全矛盾纠纷排查和预警机制，
健全或完善事项
-/
def check_ddd6bba47abd_25 : Rule := ⟨.improve, "各级人民政府及有关部门、企业事业单位", "矛盾纠纷排查和预警机制"⟩
theorem rule_ddd6bba47abd_25 (e : Evidence) :
    review check_ddd6bba47abd_25 e = .missing ↔ gap check_ddd6bba47abd_25 e :=
  gap_iff check_ddd6bba47abd_25 e
example : tests check_ddd6bba47abd_25 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第四条（节选）　县级以上人民政府应当将科技创新工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a983a44f3999_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府", "科技创新工作"⟩
theorem rule_a983a44f3999_4 (e : Evidence) :
    review check_a983a44f3999_4 e = .missing ↔ gap check_a983a44f3999_4 e :=
  gap_iff check_a983a44f3999_4 e
example : tests check_a983a44f3999_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第八条（节选）　自治区应当健全知识产权创造、运用、保护、管理和服务体系，
健全或完善事项
-/
def check_a983a44f3999_8 : Rule := ⟨.improve, "自治区", "知识产权创造、运用、保护、管理和服务体系"⟩
theorem rule_a983a44f3999_8 (e : Evidence) :
    review check_a983a44f3999_8 e = .missing ↔ gap check_a983a44f3999_8 e :=
  gap_iff check_a983a44f3999_8 e
example : tests check_a983a44f3999_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十一条（节选）　开发区管委会应当建立联席会议机制，
建立或设立事项
-/
def check_8dbf4e1cf7ea_11 : Rule := ⟨.establish, "开发区管委会", "联席会议机制"⟩
theorem rule_8dbf4e1cf7ea_11 (e : Evidence) :
    review check_8dbf4e1cf7ea_11 e = .missing ↔ gap check_8dbf4e1cf7ea_11 e :=
  gap_iff check_8dbf4e1cf7ea_11 e
example : tests check_8dbf4e1cf7ea_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十五条（节选）　开发区应当完善公共服务体系，
健全或完善事项
-/
def check_8dbf4e1cf7ea_15 : Rule := ⟨.improve, "开发区", "公共服务体系"⟩
theorem rule_8dbf4e1cf7ea_15 (e : Evidence) :
    review check_8dbf4e1cf7ea_15 e = .missing ↔ gap check_8dbf4e1cf7ea_15 e :=
  gap_iff check_8dbf4e1cf7ea_15 e
example : tests check_8dbf4e1cf7ea_15 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第十九条（节选）　开发区管委会应当建立健全投诉受理机制，
建立与健全事项
-/
def check_8dbf4e1cf7ea_19 : Rule := ⟨.both, "开发区管委会", "投诉受理机制"⟩
theorem rule_8dbf4e1cf7ea_19 (e : Evidence) :
    review check_8dbf4e1cf7ea_19 e = .missing ↔ gap check_8dbf4e1cf7ea_19 e :=
  gap_iff check_8dbf4e1cf7ea_19 e
example : tests check_8dbf4e1cf7ea_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二十五条（节选）　开发区应当将基础设施建设和社会事业建设纳入总体发展规划，
纳入或列入事项
-/
def check_8dbf4e1cf7ea_25 : Rule := ⟨.includeIn "总体发展规划", "开发区", "基础设施建设和社会事业建设"⟩
theorem rule_8dbf4e1cf7ea_25 (e : Evidence) :
    review check_8dbf4e1cf7ea_25 e = .missing ↔ gap check_8dbf4e1cf7ea_25 e :=
  gap_iff check_8dbf4e1cf7ea_25 e
example : tests check_8dbf4e1cf7ea_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十一条（节选）　开发区应当建立严格的生态环境保护制度，
建立或设立事项
-/
def check_8dbf4e1cf7ea_31 : Rule := ⟨.establish, "开发区", "严格的生态环境保护制度"⟩
theorem rule_8dbf4e1cf7ea_31 (e : Evidence) :
    review check_8dbf4e1cf7ea_31 e = .missing ↔ gap check_8dbf4e1cf7ea_31 e :=
  gap_iff check_8dbf4e1cf7ea_31 e
example : tests check_8dbf4e1cf7ea_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十一条（节选）　中哈合作中心管委会应当建立招商引资、产业科技对接、港口互联互通、警务合作交流、旅游人文交流等机制，
建立或设立事项
-/
def check_8dbf4e1cf7ea_41 : Rule := ⟨.establish, "中哈合作中心管委会", "招商引资、产业科技对接、港口互联互通、警务合作交流、旅游人文交流等机制"⟩
theorem rule_8dbf4e1cf7ea_41 (e : Evidence) :
    review check_8dbf4e1cf7ea_41 e = .missing ↔ gap check_8dbf4e1cf7ea_41 e :=
  gap_iff check_8dbf4e1cf7ea_41 e
example : tests check_8dbf4e1cf7ea_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四十二条（节选）　中哈合作中心管委会应当制定实施合作中心中方区域运营管理办法，
制定文件
-/
def check_8dbf4e1cf7ea_42 : Rule := ⟨.formulate, "中哈合作中心管委会", "实施合作中心中方区域运营管理办法"⟩
theorem rule_8dbf4e1cf7ea_42 (e : Evidence) :
    review check_8dbf4e1cf7ea_42 e = .missing ↔ gap check_8dbf4e1cf7ea_42 e :=
  gap_iff check_8dbf4e1cf7ea_42 e
example : tests check_8dbf4e1cf7ea_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
