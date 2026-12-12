import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第二十七条（节选）　讨论情况和意见应当向主席团报告。
报告报送要求
-/
def check_ce90999cf0a1_27 : Rule := ⟨"讨论情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_ce90999cf0a1_27 (e : Evidence) :
    review check_ce90999cf0a1_27 e = .missing ↔ gap check_ce90999cf0a1_27 e :=
  gap_iff check_ce90999cf0a1_27 e
example : tests check_ce90999cf0a1_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ce90999cf0a1_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ce90999cf0a1_41 (e : Evidence) :
    review check_ce90999cf0a1_41 e = .missing ↔ gap check_ce90999cf0a1_41 e :=
  gap_iff check_ce90999cf0a1_41 e
example : tests check_ce90999cf0a1_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
