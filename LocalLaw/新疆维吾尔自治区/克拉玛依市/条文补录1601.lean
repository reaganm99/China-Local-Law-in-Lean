import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
原文节选
第三十九条（节选）　市人民代表大会进行选举，应当制定选举办法。
制定文件
-/
def check_7867c84ff0fc_39 : Rule := ⟨.formulate, "市人民代表大会进行选举，", "选举办法"⟩
theorem rule_7867c84ff0fc_39 (e : Evidence) :
    review check_7867c84ff0fc_39 e = .missing ↔ gap check_7867c84ff0fc_39 e :=
  gap_iff check_7867c84ff0fc_39 e
example : tests check_7867c84ff0fc_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第五条（节选）　市、区人民政府应当将公园广场事业列入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1ef173631a3d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "公园广场事业"⟩
theorem rule_1ef173631a3d_5 (e : Evidence) :
    review check_1ef173631a3d_5 e = .missing ↔ gap check_1ef173631a3d_5 e :=
  gap_iff check_1ef173631a3d_5 e
example : tests check_1ef173631a3d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第四条（节选）　市、区人民政府应当把城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bf6d1108ee5d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "城市绿化建设"⟩
theorem rule_bf6d1108ee5d_4 (e : Evidence) :
    review check_bf6d1108ee5d_4 e = .missing ↔ gap check_bf6d1108ee5d_4 e :=
  gap_iff check_bf6d1108ee5d_4 e
example : tests check_bf6d1108ee5d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第四条（节选）　市、区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f4bd6b296c9f_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "文明行为促进工作"⟩
theorem rule_f4bd6b296c9f_4 (e : Evidence) :
    review check_f4bd6b296c9f_4 e = .missing ↔ gap check_f4bd6b296c9f_4 e :=
  gap_iff check_f4bd6b296c9f_4 e
example : tests check_f4bd6b296c9f_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第三十条（节选）　市、区人民政府应当将数字化能力培养纳入政府部门和公共服务组织的职业教育培训体系。
纳入或列入事项
-/
def check_5c48229f8231_30 : Rule := ⟨.includeIn "政府部门和公共服务组织的职业教育培训体系", "市、区人民政府", "数字化能力培养"⟩
theorem rule_5c48229f8231_30 (e : Evidence) :
    review check_5c48229f8231_30 e = .missing ↔ gap check_5c48229f8231_30 e :=
  gap_iff check_5c48229f8231_30 e
example : tests check_5c48229f8231_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
