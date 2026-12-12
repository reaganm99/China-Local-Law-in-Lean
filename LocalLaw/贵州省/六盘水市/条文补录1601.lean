import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第十条（节选）　经批准在景区内进行建设活动的，建设单位、施工单位应当制定污染防治和水土保持方案，
制定文件
-/
def check_68ce973a0821_10 : Rule := ⟨.formulate, "经批准在景区内进行建设活动的，建设单位、施工单位", "污染防治和水土保持方案"⟩
theorem rule_68ce973a0821_10 (e : Evidence) :
    review check_68ce973a0821_10 e = .missing ↔ gap check_68ce973a0821_10 e :=
  gap_iff check_68ce973a0821_10 e
example : tests check_68ce973a0821_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第九条（节选）　管廊建设、运营维护及监督管理应当建立完备的信息档案管理制度。
建立或设立事项
-/
def check_370a73ff2613_9 : Rule := ⟨.establish, "管廊建设、运营维护及监督管理", "完备的信息档案管理制度"⟩
theorem rule_370a73ff2613_9 (e : Evidence) :
    review check_370a73ff2613_9 e = .missing ↔ gap check_370a73ff2613_9 e :=
  gap_iff check_370a73ff2613_9 e
example : tests check_370a73ff2613_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第七条（节选）　行政村应当编制村域规划，
编制文件
-/
def check_772b33a82ed0_7 : Rule := ⟨.compile, "行政村", "村域规划"⟩
theorem rule_772b33a82ed0_7 (e : Evidence) :
    review check_772b33a82ed0_7 e = .missing ↔ gap check_772b33a82ed0_7 e :=
  gap_iff check_772b33a82ed0_7 e
example : tests check_772b33a82ed0_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第二十五条（节选）　乡、镇人民政府应当建立巡查机制，
建立或设立事项
-/
def check_772b33a82ed0_25 : Rule := ⟨.establish, "乡、镇人民政府", "巡查机制"⟩
theorem rule_772b33a82ed0_25 (e : Evidence) :
    review check_772b33a82ed0_25 e = .missing ↔ gap check_772b33a82ed0_25 e :=
  gap_iff check_772b33a82ed0_25 e
example : tests check_772b33a82ed0_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第十条（节选）　市人民政府水行政主管部门应当制定完善水量调度方案，
制定文件
-/
def check_39885dfe01e3_10 : Rule := ⟨.formulate, "市人民政府水行政主管部门", "完善水量调度方案"⟩
theorem rule_39885dfe01e3_10 (e : Evidence) :
    review check_39885dfe01e3_10 e = .missing ↔ gap check_39885dfe01e3_10 e :=
  gap_iff check_39885dfe01e3_10 e
example : tests check_39885dfe01e3_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第二十条（节选）　施工、建设单位应当编制施工、运营期间环境突发事件应急预案。
编制文件
-/
def check_057b76f6d51c_20 : Rule := ⟨.compile, "施工、建设单位", "施工、运营期间环境突发事件应急预案"⟩
theorem rule_057b76f6d51c_20 (e : Evidence) :
    review check_057b76f6d51c_20 e = .missing ↔ gap check_057b76f6d51c_20 e :=
  gap_iff check_057b76f6d51c_20 e
example : tests check_057b76f6d51c_20 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
