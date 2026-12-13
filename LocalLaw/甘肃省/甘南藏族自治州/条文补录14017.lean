import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十四条（节选）　自治州、县（市）人民政府文化和旅游主管部门应当健全非物质文化遗产代表性项目名录体系，
健全或完善事项
-/
def check_730c99375a64_24 : Rule := ⟨.improve, "自治州、县（市）人民政府文化和旅游主管部门", "非物质文化遗产代表性项目名录体系"⟩
theorem rule_730c99375a64_24 (e : Evidence) :
    review check_730c99375a64_24 e = .missing ↔ gap check_730c99375a64_24 e :=
  gap_iff check_730c99375a64_24 e
example : tests check_730c99375a64_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
