import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《玉树藏族自治州石刻文化保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b
原文节选
第四条（节选）　州、县（市）人民政府负责本行政区域内石刻文化的保护管理工作，应当将石刻文化保护事业纳入国民经济和社会发展规划以及其他相关规划，
纳入或列入事项
-/
def check_1d3a9db63382_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及其他相关规划", "州、县（市）人民政府负责本行政区域内石刻文化的保护管理工作，", "石刻文化保护事业"⟩
theorem rule_1d3a9db63382_4 (e : Evidence) :
    review check_1d3a9db63382_4 e = .missing ↔ gap check_1d3a9db63382_4 e :=
  gap_iff check_1d3a9db63382_4 e
example : tests check_1d3a9db63382_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
