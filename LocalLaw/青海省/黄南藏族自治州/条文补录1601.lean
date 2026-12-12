import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四条（节选）　州、县（市）人民政府应当将城乡社区治理纳入国民经济和社会发展规划、乡村振兴规划和高原美丽城镇建设规划。
纳入或列入事项
-/
def check_d296dc6e4d52_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、乡村振兴规划和高原美丽城镇建设规划", "州、县（市）人民政府", "城乡社区治理"⟩
theorem rule_d296dc6e4d52_4 (e : Evidence) :
    review check_d296dc6e4d52_4 e = .missing ↔ gap check_d296dc6e4d52_4 e :=
  gap_iff check_d296dc6e4d52_4 e
example : tests check_d296dc6e4d52_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第二十四条（节选）　城乡社区应当建立道德评议和诚信激励机制，
建立或设立事项
-/
def check_d296dc6e4d52_24 : Rule := ⟨.establish, "城乡社区", "道德评议和诚信激励机制"⟩
theorem rule_d296dc6e4d52_24 (e : Evidence) :
    review check_d296dc6e4d52_24 e = .missing ↔ gap check_d296dc6e4d52_24 e :=
  gap_iff check_d296dc6e4d52_24 e
example : tests check_d296dc6e4d52_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
