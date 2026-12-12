import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《天津滨海新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae8471aaf3918
原文节选
第四十七条（节选）　滨海新区应当完善养老服务体系，
健全或完善事项
-/
def check_3cc4e70e5bb8_47 : Rule := ⟨.improve, "滨海新区", "养老服务体系"⟩
theorem rule_3cc4e70e5bb8_47 (e : Evidence) :
    review check_3cc4e70e5bb8_47 e = .missing ↔ gap check_3cc4e70e5bb8_47 e :=
  gap_iff check_3cc4e70e5bb8_47 e
example : tests check_3cc4e70e5bb8_47 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
