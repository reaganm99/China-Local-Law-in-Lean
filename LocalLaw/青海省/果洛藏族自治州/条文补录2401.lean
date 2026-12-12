import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第二十七条（节选）　讨论情况和意见应当向主席团报告。
报告报送要求
-/
def check_07667c5b673a_27 : Rule := ⟨"讨论情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_07667c5b673a_27 (e : Evidence) :
    review check_07667c5b673a_27 e = .missing ↔ gap check_07667c5b673a_27 e :=
  gap_iff check_07667c5b673a_27 e
example : tests check_07667c5b673a_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第六十二条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_07667c5b673a_62 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_07667c5b673a_62 (e : Evidence) :
    review check_07667c5b673a_62 e = .missing ↔ gap check_07667c5b673a_62 e :=
  gap_iff check_07667c5b673a_62 e
example : tests check_07667c5b673a_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
