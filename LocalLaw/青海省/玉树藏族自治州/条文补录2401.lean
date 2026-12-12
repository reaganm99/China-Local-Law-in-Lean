import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第二十四条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_210033aa5c82_24 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_210033aa5c82_24 (e : Evidence) :
    review check_210033aa5c82_24 e = .missing ↔ gap check_210033aa5c82_24 e :=
  gap_iff check_210033aa5c82_24 e
example : tests check_210033aa5c82_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第二十八条（节选）　公告应当载明自治条例、单行条例、地方性法规的制定机关、批准机关和通过、批准、施行的日期。
登记备案要求
-/
def check_210033aa5c82_28 : Rule := ⟨"公告", none, "", none, .register, "载明", "自治条例、单行条例、地方性法规的制定机关、批准机关和通过、批准、施行的日期"⟩
theorem rule_210033aa5c82_28 (e : Evidence) :
    review check_210033aa5c82_28 e = .missing ↔ gap check_210033aa5c82_28 e :=
  gap_iff check_210033aa5c82_28 e
example : tests check_210033aa5c82_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_210033aa5c82_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_210033aa5c82_38 (e : Evidence) :
    review check_210033aa5c82_38 e = .missing ↔ gap check_210033aa5c82_38 e :=
  gap_iff check_210033aa5c82_38 e
example : tests check_210033aa5c82_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
