import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第二十四条（节选）　市、县（市、区）农贸市场建设管理联席会议应当制定农贸市场联合监督检查制度，
制定文件
-/
def check_b3ff1089132b_24 : Rule := ⟨.formulate, "市、县（市、区）农贸市场建设管理联席会议", "农贸市场联合监督检查制度"⟩
theorem rule_b3ff1089132b_24 (e : Evidence) :
    review check_b3ff1089132b_24 e = .missing ↔ gap check_b3ff1089132b_24 e :=
  gap_iff check_b3ff1089132b_24 e
example : tests check_b3ff1089132b_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十四条（节选）　市、县（市、区）精神文明建设指导委员会应当建立文明行为促进工作联席会议制度，
建立或设立事项
-/
def check_380079c54302_24 : Rule := ⟨.establish, "市、县（市、区）精神文明建设指导委员会", "文明行为促进工作联席会议制度"⟩
theorem rule_380079c54302_24 (e : Evidence) :
    review check_380079c54302_24 e = .missing ↔ gap check_380079c54302_24 e :=
  gap_iff check_380079c54302_24 e
example : tests check_380079c54302_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将文明行为促进工作经费纳入本级年度财政预算。
纳入或列入事项
-/
def check_380079c54302_28 : Rule := ⟨.includeIn "本级年度财政预算", "市、县（市、区）人民政府", "文明行为促进工作经费"⟩
theorem rule_380079c54302_28 (e : Evidence) :
    review check_380079c54302_28 e = .missing ↔ gap check_380079c54302_28 e :=
  gap_iff check_380079c54302_28 e
example : tests check_380079c54302_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第二十九条（节选）　市、县（市、区）人民政府及精神文明建设工作机构应当建立文明行为促进工作目标责任制和考评制度，
建立或设立事项
-/
def check_380079c54302_29 : Rule := ⟨.establish, "市、县（市、区）人民政府及精神文明建设工作机构", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_380079c54302_29 (e : Evidence) :
    review check_380079c54302_29 e = .missing ↔ gap check_380079c54302_29 e :=
  gap_iff check_380079c54302_29 e
example : tests check_380079c54302_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第六条（节选）　机关、团体、企业事业单位和其他组织应当建立健全爱国卫生管理制度，
建立与健全事项
-/
def check_1657d9fc1d42_6 : Rule := ⟨.both, "机关、团体、企业事业单位和其他组织", "爱国卫生管理制度"⟩
theorem rule_1657d9fc1d42_6 (e : Evidence) :
    review check_1657d9fc1d42_6 e = .missing ↔ gap check_1657d9fc1d42_6 e :=
  gap_iff check_1657d9fc1d42_6 e
example : tests check_1657d9fc1d42_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第十一条（节选）　市、县（市、区）人民政府教育体育主管部门应当将健康教育纳入国民教育体系，
纳入或列入事项
-/
def check_1657d9fc1d42_11 : Rule := ⟨.includeIn "国民教育体系", "市、县（市、区）人民政府教育体育主管部门", "健康教育"⟩
theorem rule_1657d9fc1d42_11 (e : Evidence) :
    review check_1657d9fc1d42_11 e = .missing ↔ gap check_1657d9fc1d42_11 e :=
  gap_iff check_1657d9fc1d42_11 e
example : tests check_1657d9fc1d42_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织应当建立日常病媒生物预防控制制度，
建立或设立事项
-/
def check_1657d9fc1d42_23 : Rule := ⟨.establish, "机关、团体、企业事业单位和其他组织", "日常病媒生物预防控制制度"⟩
theorem rule_1657d9fc1d42_23 (e : Evidence) :
    review check_1657d9fc1d42_23 e = .missing ↔ gap check_1657d9fc1d42_23 e :=
  gap_iff check_1657d9fc1d42_23 e
example : tests check_1657d9fc1d42_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建立健全生活垃圾源头减量和分类管理的综合考核制度，
建立与健全事项
-/
def check_7f6cc3eec192_35 : Rule := ⟨.both, "市、县（市、区）人民政府", "生活垃圾源头减量和分类管理的综合考核制度"⟩
theorem rule_7f6cc3eec192_35 (e : Evidence) :
    review check_7f6cc3eec192_35 e = .missing ↔ gap check_7f6cc3eec192_35 e :=
  gap_iff check_7f6cc3eec192_35 e
example : tests check_7f6cc3eec192_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第四十条（节选）　市、县（市、区）城市管理主管部门应当建立生活垃圾分类收集、运输和处置服务单位的信用档案，
建立或设立事项
-/
def check_7f6cc3eec192_40 : Rule := ⟨.establish, "市、县（市、区）城市管理主管部门", "生活垃圾分类收集、运输和处置服务单位的信用档案"⟩
theorem rule_7f6cc3eec192_40 (e : Evidence) :
    review check_7f6cc3eec192_40 e = .missing ↔ gap check_7f6cc3eec192_40 e :=
  gap_iff check_7f6cc3eec192_40 e
example : tests check_7f6cc3eec192_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十五条（节选）　宜春明月山管委会应当建立自然灾害等突发事件应对机制，
建立或设立事项
-/
def check_18a097ee3813_15 : Rule := ⟨.establish, "宜春明月山管委会", "自然灾害等突发事件应对机制"⟩
theorem rule_18a097ee3813_15 (e : Evidence) :
    review check_18a097ee3813_15 e = .missing ↔ gap check_18a097ee3813_15 e :=
  gap_iff check_18a097ee3813_15 e
example : tests check_18a097ee3813_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十七条（节选）　宜春明月山管委会应当制定宜春明月山景区文明生态旅游公约，
制定文件
-/
def check_18a097ee3813_17 : Rule := ⟨.formulate, "宜春明月山管委会", "宜春明月山景区文明生态旅游公约"⟩
theorem rule_18a097ee3813_17 (e : Evidence) :
    review check_18a097ee3813_17 e = .missing ↔ gap check_18a097ee3813_17 e :=
  gap_iff check_18a097ee3813_17 e
example : tests check_18a097ee3813_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
