import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第二十八条（节选）　新产生的业主委员会成员名单应当在物业管理区域内显著位置公示。
公示公开要求
-/
def check_b8e68550ffb2_28 : Rule := ⟨"新产生的业主委员会成员名单", none, "在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_b8e68550ffb2_28 (e : Evidence) :
    review check_b8e68550ffb2_28 e = .missing ↔ gap check_b8e68550ffb2_28 e :=
  gap_iff check_b8e68550ffb2_28 e
example : tests check_b8e68550ffb2_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第五十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_35f278c2ae71_50 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_35f278c2ae71_50 (e : Evidence) :
    review check_35f278c2ae71_50 e = .missing ↔ gap check_35f278c2ae71_50 e :=
  gap_iff check_35f278c2ae71_50 e
example : tests check_35f278c2ae71_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第四十二条（节选）　年度维护修缮计划应当在政府网站和当地主要新闻媒体上公布。
公示公开要求
-/
def check_b939f66f4944_42 : Rule := ⟨"年度维护修缮计划", none, "在政府网站和当地主要新闻媒体上", none, .publish, "公布", ""⟩
theorem rule_b939f66f4944_42 (e : Evidence) :
    review check_b939f66f4944_42 e = .missing ↔ gap check_b939f66f4944_42 e :=
  gap_iff check_b939f66f4944_42 e
example : tests check_b939f66f4944_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
