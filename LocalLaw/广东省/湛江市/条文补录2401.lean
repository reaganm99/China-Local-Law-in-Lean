import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_8f14e4ea4198_60 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8f14e4ea4198_60 (e : Evidence) :
    review check_8f14e4ea4198_60 e = .missing ↔ gap check_8f14e4ea4198_60 e :=
  gap_iff check_8f14e4ea4198_60 e
example : tests check_8f14e4ea4198_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六十一条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_8f14e4ea4198_61 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8f14e4ea4198_61 (e : Evidence) :
    review check_8f14e4ea4198_61 e = .missing ↔ gap check_8f14e4ea4198_61 e :=
  gap_iff check_8f14e4ea4198_61 e
example : tests check_8f14e4ea4198_61 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十五条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_8f14e4ea4198_85 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_8f14e4ea4198_85 (e : Evidence) :
    review check_8f14e4ea4198_85 e = .missing ↔ gap check_8f14e4ea4198_85 e :=
  gap_iff check_8f14e4ea4198_85 e
example : tests check_8f14e4ea4198_85 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第四十二条（节选）　物业服务人应当公示物业承接查验结果。
公示公开要求
-/
def check_fe565ba2ea69_42 : Rule := ⟨"物业服务人", none, "", none, .publish, "公示", "物业承接查验结果"⟩
theorem rule_fe565ba2ea69_42 (e : Evidence) :
    review check_fe565ba2ea69_42 e = .missing ↔ gap check_fe565ba2ea69_42 e :=
  gap_iff check_fe565ba2ea69_42 e
example : tests check_fe565ba2ea69_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
