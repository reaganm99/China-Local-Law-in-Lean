import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第五条（节选）　市、县（市）人民政府应当将中小学校的规划和建设纳入国民经济和社会发展计划以及城市总体规划。
纳入或列入事项
-/
def check_926f2a0c6d85_5 : Rule := ⟨.includeIn "国民经济和社会发展计划以及城市总体规划", "市、县（市）人民政府", "中小学校的规划和建设"⟩
theorem rule_926f2a0c6d85_5 (e : Evidence) :
    review check_926f2a0c6d85_5 e = .missing ↔ gap check_926f2a0c6d85_5 e :=
  gap_iff check_926f2a0c6d85_5 e
example : tests check_926f2a0c6d85_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城市供热管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c
原文节选
第十三条（节选）　供热单位应当建立热用户室内温度定期抽样测温制度，
建立或设立事项
-/
def check_8f69590cdc44_13 : Rule := ⟨.establish, "供热单位", "热用户室内温度定期抽样测温制度"⟩
theorem rule_8f69590cdc44_13 (e : Evidence) :
    review check_8f69590cdc44_13 e = .missing ↔ gap check_8f69590cdc44_13 e :=
  gap_iff check_8f69590cdc44_13 e
example : tests check_8f69590cdc44_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第五条（节选）　市、县（市、区）人民政府应当将城市绿化的建设和维护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_cfa8b89b2fd6_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "城市绿化的建设和维护"⟩
theorem rule_cfa8b89b2fd6_5 (e : Evidence) :
    review check_cfa8b89b2fd6_5 e = .missing ↔ gap check_cfa8b89b2fd6_5 e :=
  gap_iff check_cfa8b89b2fd6_5 e
example : tests check_cfa8b89b2fd6_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第四条（节选）　市、县（市）、区人民政府应当将市容和环境卫生事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6677b34f8a8a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）、区人民政府", "市容和环境卫生事业"⟩
theorem rule_6677b34f8a8a_4 (e : Evidence) :
    review check_6677b34f8a8a_4 e = .missing ↔ gap check_6677b34f8a8a_4 e :=
  gap_iff check_6677b34f8a8a_4 e
example : tests check_6677b34f8a8a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第四条（节选）　市、县（市）区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_5234542de907_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "文明行为促进工作"⟩
theorem rule_5234542de907_4 (e : Evidence) :
    review check_5234542de907_4 e = .missing ↔ gap check_5234542de907_4 e :=
  gap_iff check_5234542de907_4 e
example : tests check_5234542de907_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1
原文节选
第十八条（节选）　旅游管理部门应当建立旅游投诉制度，
建立或设立事项
-/
def check_ce9593fa4c29_18 : Rule := ⟨.establish, "旅游管理部门", "旅游投诉制度"⟩
theorem rule_ce9593fa4c29_18 (e : Evidence) :
    review check_ce9593fa4c29_18 e = .missing ↔ gap check_ce9593fa4c29_18 e :=
  gap_iff check_ce9593fa4c29_18 e
example : tests check_ce9593fa4c29_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第十四条（节选）　市、县（市）区人民政府应当将残疾人教育纳入教育总体规划，
纳入或列入事项
-/
def check_c2108b97db0c_14 : Rule := ⟨.includeIn "教育总体规划", "市、县（市）区人民政府", "残疾人教育"⟩
theorem rule_c2108b97db0c_14 (e : Evidence) :
    review check_c2108b97db0c_14 e = .missing ↔ gap check_c2108b97db0c_14 e :=
  gap_iff check_c2108b97db0c_14 e
example : tests check_c2108b97db0c_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
