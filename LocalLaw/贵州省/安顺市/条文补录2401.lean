import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_f014f29b09b3_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f014f29b09b3_38 (e : Evidence) :
    review check_f014f29b09b3_38 e = .missing ↔ gap check_f014f29b09b3_38 e :=
  gap_iff check_f014f29b09b3_38 e
example : tests check_f014f29b09b3_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四十七条（节选）　修改法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_f014f29b09b3_47 : Rule := ⟨"修改法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_f014f29b09b3_47 (e : Evidence) :
    review check_f014f29b09b3_47 e = .missing ↔ gap check_f014f29b09b3_47 e :=
  gap_iff check_f014f29b09b3_47 e
example : tests check_f014f29b09b3_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第十一条（节选）　乡级人民政府应当将村寨规划的实施情况依法向社会公开，
公示公开要求
-/
def check_e20c5a812fd7_11 : Rule := ⟨"乡级人民政府", none, "将村寨规划的实施情况依法", some "向社会", .publish, "公开", ""⟩
theorem rule_e20c5a812fd7_11 (e : Evidence) :
    review check_e20c5a812fd7_11 e = .missing ↔ gap check_e20c5a812fd7_11 e :=
  gap_iff check_e20c5a812fd7_11 e
example : tests check_e20c5a812fd7_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
