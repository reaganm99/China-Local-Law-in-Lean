import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十三条（节选）　因吹填固基、整治疏浚河道、电站库区清淤、涉水工程涉及开挖河道砂石的，应当编制开挖河道砂石可行性方案，
编制文件
-/
def check_6a4b5f84a57c_13 : Rule := ⟨.compile, "因吹填固基、整治疏浚河道、电站库区清淤、涉水工程涉及开挖河道砂石的，", "开挖河道砂石可行性方案"⟩
theorem rule_6a4b5f84a57c_13 (e : Evidence) :
    review check_6a4b5f84a57c_13 e = .missing ↔ gap check_6a4b5f84a57c_13 e :=
  gap_iff check_6a4b5f84a57c_13 e
example : tests check_6a4b5f84a57c_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第十八条（节选）　自治州、县（市）人民政府水行政主管部门应当建立和完善行政执法全过程记录制度、行政执法公示制度和重大执法决定法制审核制度，
建立与健全事项
-/
def check_6a4b5f84a57c_18 : Rule := ⟨.both, "自治州、县（市）人民政府水行政主管部门", "行政执法全过程记录制度、行政执法公示制度和重大执法决定法制审核制度"⟩
theorem rule_6a4b5f84a57c_18 (e : Evidence) :
    review check_6a4b5f84a57c_18 e = .missing ↔ gap check_6a4b5f84a57c_18 e :=
  gap_iff check_6a4b5f84a57c_18 e
example : tests check_6a4b5f84a57c_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
