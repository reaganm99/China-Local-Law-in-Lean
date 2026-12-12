import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第五条（节选）　市、区人民政府应当将文明行为规范实施工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a7368e6db50d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "文明行为规范实施工作"⟩
theorem rule_a7368e6db50d_5 (e : Evidence) :
    review check_a7368e6db50d_5 e = .missing ↔ gap check_a7368e6db50d_5 e :=
  gap_iff check_a7368e6db50d_5 e
example : tests check_a7368e6db50d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第七条（节选）　国家机关、企业事业组织、社会团体、基层群众性自治组织（以下简称单位）应当建立健全档案、文件管理制度，
建立与健全事项
-/
def check_fe9a5c343e04_7 : Rule := ⟨.both, "国家机关、企业事业组织、社会团体、基层群众性自治组织（以下简称单位）", "档案、文件管理制度"⟩
theorem rule_fe9a5c343e04_7 (e : Evidence) :
    review check_fe9a5c343e04_7 e = .missing ↔ gap check_fe9a5c343e04_7 e :=
  gap_iff check_fe9a5c343e04_7 e
example : tests check_fe9a5c343e04_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第三条（节选）　市人民政府（以下简称市政府）应当将港口事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_4ad8bd349c7e_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市人民政府（以下简称市政府）", "港口事业"⟩
theorem rule_4ad8bd349c7e_3 (e : Evidence) :
    review check_4ad8bd349c7e_3 e = .missing ↔ gap check_4ad8bd349c7e_3 e :=
  gap_iff check_4ad8bd349c7e_3 e
example : tests check_4ad8bd349c7e_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
