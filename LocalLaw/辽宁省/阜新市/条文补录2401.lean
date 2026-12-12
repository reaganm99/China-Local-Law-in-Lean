import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第二十条（节选）　年度立法计划项目不能提请常务委员会会议审议的，法规案提案人应当向主任会议作出书面报告，
报告报送要求
-/
def check_d7aad9c26b2b_20 : Rule := ⟨"年度立法计划项目不能提请常务委员会会议审议的，法规案提案人", none, "向主任会议作出", some "书面", .report, "报告", ""⟩
theorem rule_d7aad9c26b2b_20 (e : Evidence) :
    review check_d7aad9c26b2b_20 e = .missing ↔ gap check_d7aad9c26b2b_20 e :=
  gap_iff check_d7aad9c26b2b_20 e
example : tests check_d7aad9c26b2b_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第五十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_d7aad9c26b2b_51 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d7aad9c26b2b_51 (e : Evidence) :
    review check_d7aad9c26b2b_51 e = .missing ↔ gap check_d7aad9c26b2b_51 e :=
  gap_iff check_d7aad9c26b2b_51 e
example : tests check_d7aad9c26b2b_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第六十条（节选）　公布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过日期、批准日期、施行日期。
登记备案要求
-/
def check_d7aad9c26b2b_60 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定机关、批准机关和通过日期、批准日期、施行日期"⟩
theorem rule_d7aad9c26b2b_60 (e : Evidence) :
    review check_d7aad9c26b2b_60 e = .missing ↔ gap check_d7aad9c26b2b_60 e :=
  gap_iff check_d7aad9c26b2b_60 e
example : tests check_d7aad9c26b2b_60 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第七十五条（节选）　本市地方性法规、地方性法规解释应当依法报送备案。
报告报送要求
-/
def check_d7aad9c26b2b_75 : Rule := ⟨"本市地方性法规、地方性法规解释", some "依法", "", none, .report, "报送", "备案"⟩
theorem rule_d7aad9c26b2b_75 (e : Evidence) :
    review check_d7aad9c26b2b_75 e = .missing ↔ gap check_d7aad9c26b2b_75 e :=
  gap_iff check_d7aad9c26b2b_75 e
example : tests check_d7aad9c26b2b_75 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《阜新市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499
原文节选
第九条（节选）　市、县人民政府应当将农村垃圾治理工作情况纳入本级人民政府环境状况和环境保护目标完成情况年度报告，
报告报送要求
-/
def check_d37c537ce573_9 : Rule := ⟨"市、县人民政府", none, "将农村垃圾治理工作情况纳入本级人民政府环境状况和环境保护目标完成情况年度", none, .report, "报告", ""⟩
theorem rule_d37c537ce573_9 (e : Evidence) :
    review check_d37c537ce573_9 e = .missing ↔ gap check_d37c537ce573_9 e :=
  gap_iff check_d37c537ce573_9 e
example : tests check_d37c537ce573_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
