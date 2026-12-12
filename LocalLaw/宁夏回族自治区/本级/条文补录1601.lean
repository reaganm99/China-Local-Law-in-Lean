import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十条（节选）　自治区人民代表大会进行选举应当制定选举办法，
制定文件
-/
def check_86c365e18969_40 : Rule := ⟨.formulate, "自治区人民代表大会进行选举", "选举办法"⟩
theorem rule_86c365e18969_40 (e : Evidence) :
    review check_86c365e18969_40 e = .missing ↔ gap check_86c365e18969_40 e :=
  gap_iff check_86c365e18969_40 e
example : tests check_86c365e18969_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
