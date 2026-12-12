import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第六条（节选）　自治州、县（市）人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_da8b8b846083_6 : Rule := ⟨.includeIn "本级财政预算", "自治州、县（市）人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_da8b8b846083_6 (e : Evidence) :
    review check_da8b8b846083_6 e = .missing ↔ gap check_da8b8b846083_6 e :=
  gap_iff check_da8b8b846083_6 e
example : tests check_da8b8b846083_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
