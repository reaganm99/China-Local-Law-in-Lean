import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第二十七条（节选）　企、事业单位以及农村集体经济组织领取的公益林经济补偿费的使用和支出情况应当向全体职工和村民公布。
公示公开要求
-/
def check_849f0217b32c_27 : Rule := ⟨"企、事业单位以及农村集体经济组织领取的公益林经济补偿费的使用和支出情况", none, "向全体职工和村民", none, .publish, "公布", ""⟩
theorem rule_849f0217b32c_27 (e : Evidence) :
    review check_849f0217b32c_27 e = .missing ↔ gap check_849f0217b32c_27 e :=
  gap_iff check_849f0217b32c_27 e
example : tests check_849f0217b32c_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第十八条（节选）　法规案不能按照立法计划确定的时间提请审议的，提案人应当书面向主任会议说明理由。
通知告知要求
-/
def check_1cf7b48db569_18 : Rule := ⟨"法规案不能按照立法计划确定的时间提请审议的，提案人", some "书面", "向主任会议", none, .notify, "说明理由", ""⟩
theorem rule_1cf7b48db569_18 (e : Evidence) :
    review check_1cf7b48db569_18 e = .missing ↔ gap check_1cf7b48db569_18 e :=
  gap_iff check_1cf7b48db569_18 e
example : tests check_1cf7b48db569_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第四十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_1cf7b48db569_43 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1cf7b48db569_43 (e : Evidence) :
    review check_1cf7b48db569_43 e = .missing ↔ gap check_1cf7b48db569_43 e :=
  gap_iff check_1cf7b48db569_43 e
example : tests check_1cf7b48db569_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第六十四条（节选）　执法检查情况、立法后评估情况应当向常务委员会报告。
报告报送要求
-/
def check_1cf7b48db569_64 : Rule := ⟨"执法检查情况、立法后评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1cf7b48db569_64 (e : Evidence) :
    review check_1cf7b48db569_64 e = .missing ↔ gap check_1cf7b48db569_64 e :=
  gap_iff check_1cf7b48db569_64 e
example : tests check_1cf7b48db569_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第六条（节选）　市、县（区）人民政府及其有关部门应当依法公开流域水环境信息、完善公众参与程序，
公示公开要求
-/
def check_04302eb74247_6 : Rule := ⟨"市、县（区）人民政府及其有关部门", some "依法", "", none, .publish, "公开", "流域水环境信息、完善公众参与程序"⟩
theorem rule_04302eb74247_6 (e : Evidence) :
    review check_04302eb74247_6 e = .missing ↔ gap check_04302eb74247_6 e :=
  gap_iff check_04302eb74247_6 e
example : tests check_04302eb74247_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
