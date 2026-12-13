import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《广西壮族自治区企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c327a11c10ab
原文节选
第十二条（节选）　县级以上人民政府有关部门应当完善建设工程勘察设计质量管理制度，
健全或完善事项
-/
def check_971ee6c30b3c_12 : Rule := ⟨.improve, "县级以上人民政府有关部门", "建设工程勘察设计质量管理制度"⟩
theorem rule_971ee6c30b3c_12 (e : Evidence) :
    review check_971ee6c30b3c_12 e = .missing ↔ gap check_971ee6c30b3c_12 e :=
  gap_iff check_971ee6c30b3c_12 e
example : tests check_971ee6c30b3c_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
