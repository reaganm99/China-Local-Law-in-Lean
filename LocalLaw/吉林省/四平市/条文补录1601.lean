import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第三条（节选）　市、县（市）区人民政府应当建立完善政府优先保障、社会力量投入、受益主体合理付费的资金保障机制，
建立与健全事项
-/
def check_89e75b2d1ba3_3 : Rule := ⟨.both, "市、县（市）区人民政府", "政府优先保障、社会力量投入、受益主体合理付费的资金保障机制"⟩
theorem rule_89e75b2d1ba3_3 (e : Evidence) :
    review check_89e75b2d1ba3_3 e = .missing ↔ gap check_89e75b2d1ba3_3 e :=
  gap_iff check_89e75b2d1ba3_3 e
example : tests check_89e75b2d1ba3_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第二十九条（节选）　市、县（市）人民政府应当制定犬只收容及领养制度，
制定文件
-/
def check_039b165116c3_29 : Rule := ⟨.formulate, "市、县（市）人民政府", "犬只收容及领养制度"⟩
theorem rule_039b165116c3_29 (e : Evidence) :
    review check_039b165116c3_29 e = .missing ↔ gap check_039b165116c3_29 e :=
  gap_iff check_039b165116c3_29 e
example : tests check_039b165116c3_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文节选
第三条（节选）　市、县（市）区人民政府应当将农田水网监督纳入田长制和政府绩效考核体系，
纳入或列入事项
-/
def check_ce6e5b1b7f3e_3 : Rule := ⟨.includeIn "田长制和政府绩效考核体系", "市、县（市）区人民政府", "农田水网监督"⟩
theorem rule_ce6e5b1b7f3e_3 (e : Evidence) :
    review check_ce6e5b1b7f3e_3 e = .missing ↔ gap check_ce6e5b1b7f3e_3 e :=
  gap_iff check_ce6e5b1b7f3e_3 e
example : tests check_ce6e5b1b7f3e_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第四条（节选）　市、县（市）人民政府应当将城市供热纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_efd72403a056_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "城市供热"⟩
theorem rule_efd72403a056_4 (e : Evidence) :
    review check_efd72403a056_4 e = .missing ↔ gap check_efd72403a056_4 e :=
  gap_iff check_efd72403a056_4 e
example : tests check_efd72403a056_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第四条（节选）　市、区人民政府应当将城市绿化纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_3161adc50523_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区人民政府", "城市绿化"⟩
theorem rule_3161adc50523_4 (e : Evidence) :
    review check_3161adc50523_4 e = .missing ↔ gap check_3161adc50523_4 e :=
  gap_iff check_3161adc50523_4 e
example : tests check_3161adc50523_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第三条（节选）　市、县（市）人民政府应当将海绵城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_15444477d86f_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "海绵城市建设"⟩
theorem rule_15444477d86f_3 (e : Evidence) :
    review check_15444477d86f_3 e = .missing ↔ gap check_15444477d86f_3 e :=
  gap_iff check_15444477d86f_3 e
example : tests check_15444477d86f_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第四条（节选）　市、县（市）区人民政府应当将爱国卫生运动纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_c2289e226f3f_4 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市、县（市）区人民政府", "爱国卫生运动"⟩
theorem rule_c2289e226f3f_4 (e : Evidence) :
    review check_c2289e226f3f_4 e = .missing ↔ gap check_c2289e226f3f_4 e :=
  gap_iff check_c2289e226f3f_4 e
example : tests check_c2289e226f3f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第二十八条（节选）　国家机关、社会团体、企事业单位和其他组织应当建立日常病媒生物预防控制制度，
建立或设立事项
-/
def check_c2289e226f3f_28 : Rule := ⟨.establish, "国家机关、社会团体、企事业单位和其他组织", "日常病媒生物预防控制制度"⟩
theorem rule_c2289e226f3f_28 (e : Evidence) :
    review check_c2289e226f3f_28 e = .missing ↔ gap check_c2289e226f3f_28 e :=
  gap_iff check_c2289e226f3f_28 e
example : tests check_c2289e226f3f_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第三十二条（节选）　市、县（市）区人民政府应当将开展爱国卫生运动开展情况纳入政府绩效考核的内容，
纳入或列入事项
-/
def check_c2289e226f3f_32 : Rule := ⟨.includeIn "政府绩效考核的内容", "市、县（市）区人民政府", "开展爱国卫生运动开展情况"⟩
theorem rule_c2289e226f3f_32 (e : Evidence) :
    review check_c2289e226f3f_32 e = .missing ↔ gap check_c2289e226f3f_32 e :=
  gap_iff check_c2289e226f3f_32 e
example : tests check_c2289e226f3f_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第四条（节选）　市、县（市）区统筹协调社会治安综合治理部门应当建立健全矛盾纠纷化解协作机制，
建立与健全事项
-/
def check_61c55e089472_4 : Rule := ⟨.both, "市、县（市）区统筹协调社会治安综合治理部门", "矛盾纠纷化解协作机制"⟩
theorem rule_61c55e089472_4 (e : Evidence) :
    review check_61c55e089472_4 e = .missing ↔ gap check_61c55e089472_4 e :=
  gap_iff check_61c55e089472_4 e
example : tests check_61c55e089472_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第十六条（节选）　市、县（市）区人民政府及有关行业主管部门应当将人民调解经费纳入预算管理，
纳入或列入事项
-/
def check_61c55e089472_16 : Rule := ⟨.includeIn "预算管理", "市、县（市）区人民政府及有关行业主管部门", "人民调解经费"⟩
theorem rule_61c55e089472_16 (e : Evidence) :
    review check_61c55e089472_16 e = .missing ↔ gap check_61c55e089472_16 e :=
  gap_iff check_61c55e089472_16 e
example : tests check_61c55e089472_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
