import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第三十九条（节选）　州人民代表大会常务委员会应当编制年度立法计划，
编制文件
-/
def check_01bc652ff294_39 : Rule := ⟨.compile, "州人民代表大会常务委员会", "年度立法计划"⟩
theorem rule_01bc652ff294_39 (e : Evidence) :
    review check_01bc652ff294_39 e = .missing ↔ gap check_01bc652ff294_39 e :=
  gap_iff check_01bc652ff294_39 e
example : tests check_01bc652ff294_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
