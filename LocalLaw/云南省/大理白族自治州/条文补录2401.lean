import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第十四条（节选）　提请审议的法规案应当提交法规议案、法规草案文本及其说明，
报告报送要求
-/
def check_0a63a0d2974e_14 : Rule := ⟨"提请审议的法规案", none, "", none, .report, "提交", "法规议案、法规草案文本及其说明"⟩
theorem rule_0a63a0d2974e_14 (e : Evidence) :
    review check_0a63a0d2974e_14 e = .missing ↔ gap check_0a63a0d2974e_14 e :=
  gap_iff check_0a63a0d2974e_14 e
example : tests check_0a63a0d2974e_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《大理白族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06
原文节选
第二十四条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_0a63a0d2974e_24 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_0a63a0d2974e_24 (e : Evidence) :
    review check_0a63a0d2974e_24 e = .missing ↔ gap check_0a63a0d2974e_24 e :=
  gap_iff check_0a63a0d2974e_24 e
example : tests check_0a63a0d2974e_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
