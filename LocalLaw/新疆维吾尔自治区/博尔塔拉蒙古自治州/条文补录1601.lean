import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第三十三条（节选）　国家机关、企业事业单位、人民团体和社会组织应当将文明行为规范纳入本单位职业规范要求、岗位培训和考核内容。
纳入或列入事项
-/
def check_2c428dda46f2_33 : Rule := ⟨.includeIn "本单位职业规范要求、岗位培训和考核内容", "国家机关、企业事业单位、人民团体和社会组织", "文明行为规范"⟩
theorem rule_2c428dda46f2_33 (e : Evidence) :
    review check_2c428dda46f2_33 e = .missing ↔ gap check_2c428dda46f2_33 e :=
  gap_iff check_2c428dda46f2_33 e
example : tests check_2c428dda46f2_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
