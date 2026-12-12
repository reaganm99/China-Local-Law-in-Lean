import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十六条（节选）　论证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_7c8889f3aa24_56 : Rule := ⟨"论证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_7c8889f3aa24_56 (e : Evidence) :
    review check_7c8889f3aa24_56 e = .missing ↔ gap check_7c8889f3aa24_56 e :=
  gap_iff check_7c8889f3aa24_56 e
example : tests check_7c8889f3aa24_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十七条（节选）　听证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_7c8889f3aa24_57 : Rule := ⟨"听证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_7c8889f3aa24_57 (e : Evidence) :
    review check_7c8889f3aa24_57 e = .missing ↔ gap check_7c8889f3aa24_57 e :=
  gap_iff check_7c8889f3aa24_57 e
example : tests check_7c8889f3aa24_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七十五条（节选）　评估情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_7c8889f3aa24_75 : Rule := ⟨"评估情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_7c8889f3aa24_75 (e : Evidence) :
    review check_7c8889f3aa24_75 e = .missing ↔ gap check_7c8889f3aa24_75 e :=
  gap_iff check_7c8889f3aa24_75 e
example : tests check_7c8889f3aa24_75 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
