import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第四条（节选）　市、县（区）人民政府应当将孔目江水体保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_44f06a5d86ea_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "孔目江水体保护工作"⟩
theorem rule_44f06a5d86ea_4 (e : Evidence) :
    review check_44f06a5d86ea_4 e = .missing ↔ gap check_44f06a5d86ea_4 e :=
  gap_iff check_44f06a5d86ea_4 e
example : tests check_44f06a5d86ea_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第十八条（节选）　市、县（区）人民政府及精神文明建设工作机构应当建立文明行为促进工作责任制和考核制度，
建立或设立事项
-/
def check_67b52c40a270_18 : Rule := ⟨.establish, "市、县（区）人民政府及精神文明建设工作机构", "文明行为促进工作责任制和考核制度"⟩
theorem rule_67b52c40a270_18 (e : Evidence) :
    review check_67b52c40a270_18 e = .missing ↔ gap check_67b52c40a270_18 e :=
  gap_iff check_67b52c40a270_18 e
example : tests check_67b52c40a270_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
