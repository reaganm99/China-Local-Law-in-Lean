import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第十六条（节选）　自治州和库尔勒香梨产区县（市）人民政府农业农村部门应当建立健全农业投入品安全使用制度，
建立与健全事项
-/
def check_4649d597b744_16 : Rule := ⟨.both, "自治州和库尔勒香梨产区县（市）人民政府农业农村部门", "农业投入品安全使用制度"⟩
theorem rule_4649d597b744_16 (e : Evidence) :
    review check_4649d597b744_16 e = .missing ↔ gap check_4649d597b744_16 e :=
  gap_iff check_4649d597b744_16 e
example : tests check_4649d597b744_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第十一条（节选）　自治州、县（市）人民政府应当完善文化旅游公共服务体系，
健全或完善事项
-/
def check_8d5572ddccb9_11 : Rule := ⟨.improve, "自治州、县（市）人民政府", "文化旅游公共服务体系"⟩
theorem rule_8d5572ddccb9_11 (e : Evidence) :
    review check_8d5572ddccb9_11 e = .missing ↔ gap check_8d5572ddccb9_11 e :=
  gap_iff check_8d5572ddccb9_11 e
example : tests check_8d5572ddccb9_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十七条（节选）　市城市管理综合执法部门应当建立养犬管理信息系统和养犬管理电子档案，
建立或设立事项
-/
def check_abde26052107_17 : Rule := ⟨.establish, "市城市管理综合执法部门", "养犬管理信息系统和养犬管理电子档案"⟩
theorem rule_abde26052107_17 (e : Evidence) :
    review check_abde26052107_17 e = .missing ↔ gap check_abde26052107_17 e :=
  gap_iff check_abde26052107_17 e
example : tests check_abde26052107_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
