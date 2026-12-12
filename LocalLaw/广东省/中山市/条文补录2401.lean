import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十八条（节选）　论证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_b88b5d80b6ad_48 : Rule := ⟨"论证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_b88b5d80b6ad_48 (e : Evidence) :
    review check_b88b5d80b6ad_48 e = .missing ↔ gap check_b88b5d80b6ad_48 e :=
  gap_iff check_b88b5d80b6ad_48 e
example : tests check_b88b5d80b6ad_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十九条（节选）　听证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_b88b5d80b6ad_49 : Rule := ⟨"听证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_b88b5d80b6ad_49 (e : Evidence) :
    review check_b88b5d80b6ad_49 e = .missing ↔ gap check_b88b5d80b6ad_49 e :=
  gap_iff check_b88b5d80b6ad_49 e
example : tests check_b88b5d80b6ad_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第六十八条（节选）　评估情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_b88b5d80b6ad_68 : Rule := ⟨"评估情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_b88b5d80b6ad_68 (e : Evidence) :
    review check_b88b5d80b6ad_68 e = .missing ↔ gap check_b88b5d80b6ad_68 e :=
  gap_iff check_b88b5d80b6ad_68 e
example : tests check_b88b5d80b6ad_68 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
