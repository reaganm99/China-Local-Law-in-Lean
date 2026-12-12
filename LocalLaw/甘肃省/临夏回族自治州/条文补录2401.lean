import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_33bf3bc0a0e0_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_33bf3bc0a0e0_40 (e : Evidence) :
    review check_33bf3bc0a0e0_40 e = .missing ↔ gap check_33bf3bc0a0e0_40 e :=
  gap_iff check_33bf3bc0a0e0_40 e
example : tests check_33bf3bc0a0e0_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第四十一条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_33bf3bc0a0e0_41 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_33bf3bc0a0e0_41 (e : Evidence) :
    review check_33bf3bc0a0e0_41 e = .missing ↔ gap check_33bf3bc0a0e0_41 e :=
  gap_iff check_33bf3bc0a0e0_41 e
example : tests check_33bf3bc0a0e0_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
