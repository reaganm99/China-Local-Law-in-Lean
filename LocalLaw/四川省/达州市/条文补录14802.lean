import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《达州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1
原文节选
第三十三条（节选）　有关部门应当建立完善检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制，
建立与健全事项
-/
def check_18b744163704_33 : Rule := ⟨.both, "有关部门", "检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制"⟩
theorem rule_18b744163704_33 (e : Evidence) :
    review check_18b744163704_33 e = .missing ↔ gap check_18b744163704_33 e :=
  gap_iff check_18b744163704_33 e
example : tests check_18b744163704_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
