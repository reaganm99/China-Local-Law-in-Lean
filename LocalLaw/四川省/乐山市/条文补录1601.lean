import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第六条（节选）　市人民政府、市中区人民政府应当将乐山大佛保护管理相关经费列入预算。
纳入或列入事项
-/
def check_97f6520b1cbd_6 : Rule := ⟨.includeIn "预算", "市人民政府、市中区人民政府", "乐山大佛保护管理相关经费"⟩
theorem rule_97f6520b1cbd_6 (e : Evidence) :
    review check_97f6520b1cbd_6 e = .missing ↔ gap check_97f6520b1cbd_6 e :=
  gap_iff check_97f6520b1cbd_6 e
example : tests check_97f6520b1cbd_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第八条（节选）　市人民政府自然资源和规划主管部门应当制定乐山市城市规划管理技术规定，
制定文件
-/
def check_df4e2491fc71_8 : Rule := ⟨.formulate, "市人民政府自然资源和规划主管部门", "乐山市城市规划管理技术规定"⟩
theorem rule_df4e2491fc71_8 (e : Evidence) :
    review check_df4e2491fc71_8 e = .missing ↔ gap check_df4e2491fc71_8 e :=
  gap_iff check_df4e2491fc71_8 e
example : tests check_df4e2491fc71_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当建立数字化城市管理平台，
建立或设立事项
-/
def check_2aaf9b5d74ea_37 : Rule := ⟨.establish, "市、县（市、区）人民政府", "数字化城市管理平台"⟩
theorem rule_2aaf9b5d74ea_37 (e : Evidence) :
    review check_2aaf9b5d74ea_37 e = .missing ↔ gap check_2aaf9b5d74ea_37 e :=
  gap_iff check_2aaf9b5d74ea_37 e
example : tests check_2aaf9b5d74ea_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第二十四条（节选）　市、县级人民政府和精神文明建设工作机构应当建立健全文明行为促进工作相关机制，
建立与健全事项
-/
def check_c7e8ba34d264_24 : Rule := ⟨.both, "市、县级人民政府和精神文明建设工作机构", "文明行为促进工作相关机制"⟩
theorem rule_c7e8ba34d264_24 (e : Evidence) :
    review check_c7e8ba34d264_24 e = .missing ↔ gap check_c7e8ba34d264_24 e :=
  gap_iff check_c7e8ba34d264_24 e
example : tests check_c7e8ba34d264_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第三十条（节选）　报刊、广播、电视、网络等公共媒体和各类宣传栏应当将文明行为促进工作纳入公益宣传内容，
纳入或列入事项
-/
def check_c7e8ba34d264_30 : Rule := ⟨.includeIn "公益宣传内容", "报刊、广播、电视、网络等公共媒体和各类宣传栏", "文明行为促进工作"⟩
theorem rule_c7e8ba34d264_30 (e : Evidence) :
    review check_c7e8ba34d264_30 e = .missing ↔ gap check_c7e8ba34d264_30 e :=
  gap_iff check_c7e8ba34d264_30 e
example : tests check_c7e8ba34d264_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立集中式饮用水水源保护目标责任制和考核评价制度，
建立或设立事项
-/
def check_ee8a81935659_5 : Rule := ⟨.establish, "市、县（市、区）人民政府", "集中式饮用水水源保护目标责任制和考核评价制度"⟩
theorem rule_ee8a81935659_5 (e : Evidence) :
    review check_ee8a81935659_5 e = .missing ↔ gap check_ee8a81935659_5 e :=
  gap_iff check_ee8a81935659_5 e
example : tests check_ee8a81935659_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第十五条（节选）　水电站以及其他拦蓄水工程单位应当制定落实防污调控方案，
制定文件
-/
def check_ee8a81935659_15 : Rule := ⟨.formulate, "水电站以及其他拦蓄水工程单位", "落实防污调控方案"⟩
theorem rule_ee8a81935659_15 (e : Evidence) :
    review check_ee8a81935659_15 e = .missing ↔ gap check_ee8a81935659_15 e :=
  gap_iff check_ee8a81935659_15 e
example : tests check_ee8a81935659_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第六条（节选）　乐山市人民政府、峨眉山市人民政府应当将峨眉山保护管理相关经费列入预算。
纳入或列入事项
-/
def check_6ddf28d3f5e0_6 : Rule := ⟨.includeIn "预算", "乐山市人民政府、峨眉山市人民政府", "峨眉山保护管理相关经费"⟩
theorem rule_6ddf28d3f5e0_6 (e : Evidence) :
    review check_6ddf28d3f5e0_6 e = .missing ↔ gap check_6ddf28d3f5e0_6 e :=
  gap_iff check_6ddf28d3f5e0_6 e
example : tests check_6ddf28d3f5e0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
