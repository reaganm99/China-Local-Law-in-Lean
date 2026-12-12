import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十三条（节选）　市人大有关专门委员会、常委会有关工作机构应当向市人大常委会主任会议报告代表建议、批评和意见的督办工作情况。
报告报送要求
-/
def check_f8b6c7fc22d6_33 : Rule := ⟨"市人大有关专门委员会、常委会有关工作机构", none, "向市人大常委会主任会议", none, .report, "报告", "代表建议、批评和意见的督办工作情况"⟩
theorem rule_f8b6c7fc22d6_33 (e : Evidence) :
    review check_f8b6c7fc22d6_33 e = .missing ↔ gap check_f8b6c7fc22d6_33 e :=
  gap_iff check_f8b6c7fc22d6_33 e
example : tests check_f8b6c7fc22d6_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第九条（节选）　年度立法计划分为正式项目、备选项目和调研项目，正式项目应当列明法规名称、提案人、起草单位、议案报送时间等。
登记备案要求
-/
def check_1da5582e4105_9 : Rule := ⟨"年度立法计划分为正式项目、备选项目和调研项目，正式项目", none, "", none, .register, "列明", "法规名称、提案人、起草单位、议案报送时间等"⟩
theorem rule_1da5582e4105_9 (e : Evidence) :
    review check_1da5582e4105_9 e = .missing ↔ gap check_1da5582e4105_9 e :=
  gap_iff check_1da5582e4105_9 e
example : tests check_1da5582e4105_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_1da5582e4105_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1da5582e4105_41 (e : Evidence) :
    review check_1da5582e4105_41 e = .missing ↔ gap check_1da5582e4105_41 e :=
  gap_iff check_1da5582e4105_41 e
example : tests check_1da5582e4105_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第七条（节选）　市、区教育督导机构每年应当向本级人民政府报告工作，
报告报送要求
-/
def check_1a50c49f72fd_7 : Rule := ⟨"市、区教育督导机构每年", none, "向本级人民政府", none, .report, "报告", "工作"⟩
theorem rule_1a50c49f72fd_7 (e : Evidence) :
    review check_1a50c49f72fd_7 e = .missing ↔ gap check_1a50c49f72fd_7 e :=
  gap_iff check_1a50c49f72fd_7 e
example : tests check_1a50c49f72fd_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第十五条（节选）　批准机关应当于期满三十日以前给予答复。
通知告知要求
-/
def check_f2cb1e6fbf80_15 : Rule := ⟨"批准机关", none, "于期满三十日以前给予", none, .notify, "答复", ""⟩
theorem rule_f2cb1e6fbf80_15 (e : Evidence) :
    review check_f2cb1e6fbf80_15 e = .missing ↔ gap check_f2cb1e6fbf80_15 e :=
  gap_iff check_f2cb1e6fbf80_15 e
example : tests check_f2cb1e6fbf80_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
