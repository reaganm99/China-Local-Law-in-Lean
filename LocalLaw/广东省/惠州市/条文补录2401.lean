import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_7ec086671e9d_39 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_7ec086671e9d_39 (e : Evidence) :
    review check_7ec086671e9d_39 e = .missing ↔ gap check_7ec086671e9d_39 e :=
  gap_iff check_7ec086671e9d_39 e
example : tests check_7ec086671e9d_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第十一条（节选）　历史文化名城保护名录应当向社会公开。
公示公开要求
-/
def check_635bac02ae35_11 : Rule := ⟨"历史文化名城保护名录", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_635bac02ae35_11 (e : Evidence) :
    review check_635bac02ae35_11 e = .missing ↔ gap check_635bac02ae35_11 e :=
  gap_iff check_635bac02ae35_11 e
example : tests check_635bac02ae35_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第八条（节选）　惠州西湖风景名胜区总体规划和详细规划应当依法报送审批。
报告报送要求
-/
def check_ac2da1bd71ad_8 : Rule := ⟨"惠州西湖风景名胜区总体规划和详细规划", some "依法", "", none, .report, "报送", "审批"⟩
theorem rule_ac2da1bd71ad_8 (e : Evidence) :
    review check_ac2da1bd71ad_8 e = .missing ↔ gap check_ac2da1bd71ad_8 e :=
  gap_iff check_ac2da1bd71ad_8 e
example : tests check_ac2da1bd71ad_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
