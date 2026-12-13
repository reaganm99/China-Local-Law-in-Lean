import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《博尔塔拉蒙古自治州阿拉山口综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244
原文节选
第九条（节选）　管委会应当建立综保区安全风险评估与论证机制、安全生产管理机制，
建立或设立事项
-/
def check_f42c88df1007_9 : Rule := ⟨.establish, "管委会", "综保区安全风险评估与论证机制、安全生产管理机制"⟩
theorem rule_f42c88df1007_9 (e : Evidence) :
    review check_f42c88df1007_9 e = .missing ↔ gap check_f42c88df1007_9 e :=
  gap_iff check_f42c88df1007_9 e
example : tests check_f42c88df1007_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
