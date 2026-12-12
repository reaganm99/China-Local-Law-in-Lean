import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a8ecf7dec67f_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a8ecf7dec67f_38 (e : Evidence) :
    review check_a8ecf7dec67f_38 e = .missing ↔ gap check_a8ecf7dec67f_38 e :=
  gap_iff check_a8ecf7dec67f_38 e
example : tests check_a8ecf7dec67f_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第六十四条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_a8ecf7dec67f_64 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a8ecf7dec67f_64 (e : Evidence) :
    review check_a8ecf7dec67f_64 e = .missing ↔ gap check_a8ecf7dec67f_64 e :=
  gap_iff check_a8ecf7dec67f_64 e
example : tests check_a8ecf7dec67f_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
