import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立健全煤矸石污染环境防治生态保护补偿相关机制，
建立与健全事项
-/
def check_4ebd1e790f6a_4 : Rule := ⟨.both, "市、县（市、区）人民政府", "煤矸石污染环境防治生态保护补偿相关机制"⟩
theorem rule_4ebd1e790f6a_4 (e : Evidence) :
    review check_4ebd1e790f6a_4 e = .missing ↔ gap check_4ebd1e790f6a_4 e :=
  gap_iff check_4ebd1e790f6a_4 e
example : tests check_4ebd1e790f6a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
