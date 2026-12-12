import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第六条（节选）　市、县（市、区）人民政府应当将古山寨保护经费列入本级财政预算，
纳入或列入事项
-/
def check_16098b8f2cf0_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "古山寨保护经费"⟩
theorem rule_16098b8f2cf0_6 (e : Evidence) :
    review check_16098b8f2cf0_6 e = .missing ↔ gap check_16098b8f2cf0_6 e :=
  gap_iff check_16098b8f2cf0_6 e
example : tests check_16098b8f2cf0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第十三条（节选）　县（市、区）人民政府应当建立古山寨保护名录制度。
建立或设立事项
-/
def check_16098b8f2cf0_13 : Rule := ⟨.establish, "县（市、区）人民政府", "古山寨保护名录制度"⟩
theorem rule_16098b8f2cf0_13 (e : Evidence) :
    review check_16098b8f2cf0_13 e = .missing ↔ gap check_16098b8f2cf0_13 e :=
  gap_iff check_16098b8f2cf0_13 e
example : tests check_16098b8f2cf0_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第十六条（节选）　确需修缮、抢险加固的，应当制定实施方案，
制定文件
-/
def check_16098b8f2cf0_16 : Rule := ⟨.formulate, "确需修缮、抢险加固的，", "实施方案"⟩
theorem rule_16098b8f2cf0_16 (e : Evidence) :
    review check_16098b8f2cf0_16 e = .missing ↔ gap check_16098b8f2cf0_16 e :=
  gap_iff check_16098b8f2cf0_16 e
example : tests check_16098b8f2cf0_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市城市建筑垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a39b5cd4dd6
原文节选
第七条（节选）　市城市管理部门应当建立市县两级互联共享的建筑垃圾服务管理信息平台，
建立或设立事项
-/
def check_98cb4917326c_7 : Rule := ⟨.establish, "市城市管理部门", "市县两级互联共享的建筑垃圾服务管理信息平台"⟩
theorem rule_98cb4917326c_7 (e : Evidence) :
    review check_98cb4917326c_7 e = .missing ↔ gap check_98cb4917326c_7 e :=
  gap_iff check_98cb4917326c_7 e
example : tests check_98cb4917326c_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第十三条（节选）　市、县（市、区）人民政府应当建立完善生活垃圾治理的综合考核制度，
建立与健全事项
-/
def check_c79171b821f6_13 : Rule := ⟨.both, "市、县（市、区）人民政府", "生活垃圾治理的综合考核制度"⟩
theorem rule_c79171b821f6_13 (e : Evidence) :
    review check_c79171b821f6_13 e = .missing ↔ gap check_c79171b821f6_13 e :=
  gap_iff check_c79171b821f6_13 e
example : tests check_c79171b821f6_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当制定相关政策，
制定文件
-/
def check_c79171b821f6_28 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "相关政策"⟩
theorem rule_c79171b821f6_28 (e : Evidence) :
    review check_c79171b821f6_28 e = .missing ↔ gap check_c79171b821f6_28 e :=
  gap_iff check_c79171b821f6_28 e
example : tests check_c79171b821f6_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第六条（节选）　学校应当将电动自行车交通安全和消防安全教育纳入安全教育内容。
纳入或列入事项
-/
def check_21b60e3b6c96_6 : Rule := ⟨.includeIn "安全教育内容", "学校", "电动自行车交通安全和消防安全教育"⟩
theorem rule_21b60e3b6c96_6 (e : Evidence) :
    review check_21b60e3b6c96_6 e = .missing ↔ gap check_21b60e3b6c96_6 e :=
  gap_iff check_21b60e3b6c96_6 e
example : tests check_21b60e3b6c96_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第五条（节选）　市、县（市、区）人民政府应当将非物质文化遗产保护经费列入本级财政预算，
纳入或列入事项
-/
def check_0211900403ca_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "非物质文化遗产保护经费"⟩
theorem rule_0211900403ca_5 (e : Evidence) :
    review check_0211900403ca_5 e = .missing ↔ gap check_0211900403ca_5 e :=
  gap_iff check_0211900403ca_5 e
example : tests check_0211900403ca_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
