import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第三十八条（节选）　县（市）物业主管部门应当建立物业服务等级评定制度，
建立或设立事项
-/
def check_964f80f2700f_38 : Rule := ⟨.establish, "县（市）物业主管部门", "物业服务等级评定制度"⟩
theorem rule_964f80f2700f_38 (e : Evidence) :
    review check_964f80f2700f_38 e = .missing ↔ gap check_964f80f2700f_38 e :=
  gap_iff check_964f80f2700f_38 e
example : tests check_964f80f2700f_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
