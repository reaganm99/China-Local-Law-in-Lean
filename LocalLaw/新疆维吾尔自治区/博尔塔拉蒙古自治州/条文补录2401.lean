import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第二十三条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_1d541eeecafa_23 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_1d541eeecafa_23 (e : Evidence) :
    review check_1d541eeecafa_23 e = .missing ↔ gap check_1d541eeecafa_23 e :=
  gap_iff check_1d541eeecafa_23 e
example : tests check_1d541eeecafa_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_1d541eeecafa_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1d541eeecafa_36 (e : Evidence) :
    review check_1d541eeecafa_36 e = .missing ↔ gap check_1d541eeecafa_36 e :=
  gap_iff check_1d541eeecafa_36 e
example : tests check_1d541eeecafa_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
