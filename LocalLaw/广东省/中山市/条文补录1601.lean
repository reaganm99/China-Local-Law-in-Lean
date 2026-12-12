import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第四十七条（节选）　市人民政府应当将人力资源服务内容纳入政府购买服务指导性目录，
纳入或列入事项
-/
def check_cc1e4a14e134_47 : Rule := ⟨.includeIn "政府购买服务指导性目录", "市人民政府", "人力资源服务内容"⟩
theorem rule_cc1e4a14e134_47 (e : Evidence) :
    review check_cc1e4a14e134_47 e = .missing ↔ gap check_cc1e4a14e134_47 e :=
  gap_iff check_cc1e4a14e134_47 e
example : tests check_cc1e4a14e134_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第五十条（节选）　市、镇人民政府应当设立人才工作专项资金，
建立或设立事项
-/
def check_cc1e4a14e134_50 : Rule := ⟨.establish, "市、镇人民政府", "人才工作专项资金"⟩
theorem rule_cc1e4a14e134_50 (e : Evidence) :
    review check_cc1e4a14e134_50 e = .missing ↔ gap check_cc1e4a14e134_50 e :=
  gap_iff check_cc1e4a14e134_50 e
example : tests check_cc1e4a14e134_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第三条（节选）　市、镇人民政府应当将供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_16538e860a12_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、镇人民政府", "供水事业"⟩
theorem rule_16538e860a12_3 (e : Evidence) :
    review check_16538e860a12_3 e = .missing ↔ gap check_16538e860a12_3 e :=
  gap_iff check_16538e860a12_3 e
example : tests check_16538e860a12_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第五条（节选）　市人民政府应当制定工业固体废物污染防治专项规划，
制定文件
-/
def check_1d254aee1dd1_5 : Rule := ⟨.formulate, "市人民政府", "工业固体废物污染防治专项规划"⟩
theorem rule_1d254aee1dd1_5 (e : Evidence) :
    review check_1d254aee1dd1_5 e = .missing ↔ gap check_1d254aee1dd1_5 e :=
  gap_iff check_1d254aee1dd1_5 e
example : tests check_1d254aee1dd1_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第八条（节选）　市生态环境主管部门应当制定工业固体废物应急处置预案，
制定文件
-/
def check_1d254aee1dd1_8 : Rule := ⟨.formulate, "市生态环境主管部门", "工业固体废物应急处置预案"⟩
theorem rule_1d254aee1dd1_8 (e : Evidence) :
    review check_1d254aee1dd1_8 e = .missing ↔ gap check_1d254aee1dd1_8 e :=
  gap_iff check_1d254aee1dd1_8 e
example : tests check_1d254aee1dd1_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第十八条（节选）　产生、收集、贮存、运输、利用、处置工业危险废物的单位和其他生产经营者应当建立污染防治责任制度，
建立或设立事项
-/
def check_1d254aee1dd1_18 : Rule := ⟨.establish, "产生、收集、贮存、运输、利用、处置工业危险废物的单位和其他生产经营者", "污染防治责任制度"⟩
theorem rule_1d254aee1dd1_18 (e : Evidence) :
    review check_1d254aee1dd1_18 e = .missing ↔ gap check_1d254aee1dd1_18 e :=
  gap_iff check_1d254aee1dd1_18 e
example : tests check_1d254aee1dd1_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十九条（节选）　已建公共排水设施未实行雨水、污水分流的，市人民政府以及镇人民政府、街道办事处应当制定改造计划，
制定文件
-/
def check_90f6773ccffc_19 : Rule := ⟨.formulate, "已建公共排水设施未实行雨水、污水分流的，市人民政府以及镇人民政府、街道办事处", "改造计划"⟩
theorem rule_90f6773ccffc_19 (e : Evidence) :
    review check_90f6773ccffc_19 e = .missing ↔ gap check_90f6773ccffc_19 e :=
  gap_iff check_90f6773ccffc_19 e
example : tests check_90f6773ccffc_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第五条（节选）　市、镇人民政府每年应当将水环境保护经费纳入财政预算，
纳入或列入事项
-/
def check_a0789d8a85d8_5 : Rule := ⟨.includeIn "财政预算", "市、镇人民政府每年", "水环境保护经费"⟩
theorem rule_a0789d8a85d8_5 (e : Evidence) :
    review check_a0789d8a85d8_5 e = .missing ↔ gap check_a0789d8a85d8_5 e :=
  gap_iff check_a0789d8a85d8_5 e
example : tests check_a0789d8a85d8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第三条（节选）　市、镇人民政府应当将电力设施保护工作纳入社会治安综合治理范围，
纳入或列入事项
-/
def check_67ee9cf28507_3 : Rule := ⟨.includeIn "社会治安综合治理范围", "市、镇人民政府", "电力设施保护工作"⟩
theorem rule_67ee9cf28507_3 (e : Evidence) :
    review check_67ee9cf28507_3 e = .missing ↔ gap check_67ee9cf28507_3 e :=
  gap_iff check_67ee9cf28507_3 e
example : tests check_67ee9cf28507_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
