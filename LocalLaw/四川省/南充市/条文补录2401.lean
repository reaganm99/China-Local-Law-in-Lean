import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四十一条（节选）　地方性法规案在报请常务委员会主任会议决定列入常务委员会会议议程三十日前，起草责任单位应当向有关的专门委员会报送法规草案文本以及相关资料。
报告报送要求
-/
def check_d463517bf8b4_41 : Rule := ⟨"地方性法规案在报请常务委员会主任会议决定列入常务委员会会议议程三十日前，起草责任单位", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本以及相关资料"⟩
theorem rule_d463517bf8b4_41 (e : Evidence) :
    review check_d463517bf8b4_41 e = .missing ↔ gap check_d463517bf8b4_41 e :=
  gap_iff check_d463517bf8b4_41 e
example : tests check_d463517bf8b4_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第五十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_d463517bf8b4_52 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d463517bf8b4_52 (e : Evidence) :
    review check_d463517bf8b4_52 e = .missing ↔ gap check_d463517bf8b4_52 e :=
  gap_iff check_d463517bf8b4_52 e
example : tests check_d463517bf8b4_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
