import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第十一条（节选）　市容和环境卫生主管部门应当制定市容和环境卫生责任区实施方案，
制定文件
-/
def check_67478a49b90c_11 : Rule := ⟨.formulate, "市容和环境卫生主管部门", "市容和环境卫生责任区实施方案"⟩
theorem rule_67478a49b90c_11 (e : Evidence) :
    review check_67478a49b90c_11 e = .missing ↔ gap check_67478a49b90c_11 e :=
  gap_iff check_67478a49b90c_11 e
example : tests check_67478a49b90c_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
