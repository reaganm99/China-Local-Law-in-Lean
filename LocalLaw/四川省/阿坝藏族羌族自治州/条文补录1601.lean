import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第六条（节选）　自治州、县（市）人民政府应当将藏语言文字工作经费纳入本级财政预算，
纳入或列入事项
-/
def check_13bff76714e9_6 : Rule := ⟨.includeIn "本级财政预算", "自治州、县（市）人民政府", "藏语言文字工作经费"⟩
theorem rule_13bff76714e9_6 (e : Evidence) :
    review check_13bff76714e9_6 e = .missing ↔ gap check_13bff76714e9_6 e :=
  gap_iff check_13bff76714e9_6 e
example : tests check_13bff76714e9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第三十三条（节选）　各级国家机关、人民团体、企事业单位和其他组织应当将藏语言文字纳入干部职工的培训计划。
纳入或列入事项
-/
def check_13bff76714e9_33 : Rule := ⟨.includeIn "干部职工的培训计划", "各级国家机关、人民团体、企事业单位和其他组织", "藏语言文字"⟩
theorem rule_13bff76714e9_33 (e : Evidence) :
    review check_13bff76714e9_33 e = .missing ↔ gap check_13bff76714e9_33 e :=
  gap_iff check_13bff76714e9_33 e
example : tests check_13bff76714e9_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
