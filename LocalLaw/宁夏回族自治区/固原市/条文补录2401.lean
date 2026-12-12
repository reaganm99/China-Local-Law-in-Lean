import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三十九条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_c1a3abfdb4f8_39 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c1a3abfdb4f8_39 (e : Evidence) :
    review check_c1a3abfdb4f8_39 e = .missing ↔ gap check_c1a3abfdb4f8_39 e :=
  gap_iff check_c1a3abfdb4f8_39 e
example : tests check_c1a3abfdb4f8_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第五十八条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_c1a3abfdb4f8_58 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c1a3abfdb4f8_58 (e : Evidence) :
    review check_c1a3abfdb4f8_58 e = .missing ↔ gap check_c1a3abfdb4f8_58 e :=
  gap_iff check_c1a3abfdb4f8_58 e
example : tests check_c1a3abfdb4f8_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
