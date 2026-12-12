import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十八条（节选）　对已交付并且年久失修、配套设施设备不齐全、环境质量差、无物业管理的老旧住宅小区,市、县（区）政府应当制定物业整治改造计划，
制定文件
-/
def check_a18a1f7e6601_38 : Rule := ⟨.formulate, "对已交付并且年久失修、配套设施设备不齐全、环境质量差、无物业管理的老旧住宅小区,市、县（区）政府", "物业整治改造计划"⟩
theorem rule_a18a1f7e6601_38 (e : Evidence) :
    review check_a18a1f7e6601_38 e = .missing ↔ gap check_a18a1f7e6601_38 e :=
  gap_iff check_a18a1f7e6601_38 e
example : tests check_a18a1f7e6601_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十条（节选）　产生煤矸石的单位应当建立健全煤矸石产生、收集、贮存、运输、利用、处置全过程污染环境防治责任制度，
建立与健全事项
-/
def check_b9de4df9ca9e_10 : Rule := ⟨.both, "产生煤矸石的单位", "煤矸石产生、收集、贮存、运输、利用、处置全过程污染环境防治责任制度"⟩
theorem rule_b9de4df9ca9e_10 (e : Evidence) :
    review check_b9de4df9ca9e_10 e = .missing ↔ gap check_b9de4df9ca9e_10 e :=
  gap_iff check_b9de4df9ca9e_10 e
example : tests check_b9de4df9ca9e_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第五条（节选）　县人民政府应当编制赫哲族鱼皮技艺保护专项规划，
编制文件
-/
def check_deaf38dfb11d_5 : Rule := ⟨.compile, "县人民政府", "赫哲族鱼皮技艺保护专项规划"⟩
theorem rule_deaf38dfb11d_5 (e : Evidence) :
    review check_deaf38dfb11d_5 e = .missing ↔ gap check_deaf38dfb11d_5 e :=
  gap_iff check_deaf38dfb11d_5 e
example : tests check_deaf38dfb11d_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第九条（节选）　餐厨垃圾产生、收集、运输、处置单位应当建立餐厨垃圾管理台账，
建立或设立事项
-/
def check_0a4ac5aa7591_9 : Rule := ⟨.establish, "餐厨垃圾产生、收集、运输、处置单位", "餐厨垃圾管理台账"⟩
theorem rule_0a4ac5aa7591_9 (e : Evidence) :
    review check_0a4ac5aa7591_9 e = .missing ↔ gap check_0a4ac5aa7591_9 e :=
  gap_iff check_0a4ac5aa7591_9 e
example : tests check_0a4ac5aa7591_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
