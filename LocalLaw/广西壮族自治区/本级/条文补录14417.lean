import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第七条（节选）　县级以上人民政府应当建立健全中西医结合协作机制，
建立与健全事项
-/
def check_3caa8f7fb4e6_7 : Rule := ⟨.both, "县级以上人民政府", "中西医结合协作机制"⟩
theorem rule_3caa8f7fb4e6_7 (e : Evidence) :
    review check_3caa8f7fb4e6_7 e = .missing ↔ gap check_3caa8f7fb4e6_7 e :=
  gap_iff check_3caa8f7fb4e6_7 e
example : tests check_3caa8f7fb4e6_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
