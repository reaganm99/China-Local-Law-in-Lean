import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（新疆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978223d368031b
原文节选
第五十一条（节选）　对新经济、新业态、新模式应当建立包容审慎监管制度。
建立或设立事项
-/
def check_c8ed213a6287_51 : Rule := ⟨.establish, "对新经济、新业态、新模式", "包容审慎监管制度"⟩
theorem rule_c8ed213a6287_51 (e : Evidence) :
    review check_c8ed213a6287_51 e = .missing ↔ gap check_c8ed213a6287_51 e :=
  gap_iff check_c8ed213a6287_51 e
example : tests check_c8ed213a6287_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第三十一条（节选）　自治区人民政府有关部门应当建立完善中医西医相互学习的教育制度，
建立与健全事项
-/
def check_731d4972a73f_31 : Rule := ⟨.both, "自治区人民政府有关部门", "中医西医相互学习的教育制度"⟩
theorem rule_731d4972a73f_31 (e : Evidence) :
    review check_731d4972a73f_31 e = .missing ↔ gap check_731d4972a73f_31 e :=
  gap_iff check_731d4972a73f_31 e
example : tests check_731d4972a73f_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
