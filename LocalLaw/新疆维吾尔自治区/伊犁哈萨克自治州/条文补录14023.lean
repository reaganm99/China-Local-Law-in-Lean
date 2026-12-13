import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《伊犁哈萨克自治州伊犁马保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c
原文节选
第十条（节选）　自治州农业农村部门应当制定伊犁马本品种选育方案，
制定文件
-/
def check_9a4910c22a0c_10 : Rule := ⟨.formulate, "自治州农业农村部门", "伊犁马本品种选育方案"⟩
theorem rule_9a4910c22a0c_10 (e : Evidence) :
    review check_9a4910c22a0c_10 e = .missing ↔ gap check_9a4910c22a0c_10 e :=
  gap_iff check_9a4910c22a0c_10 e
example : tests check_9a4910c22a0c_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
