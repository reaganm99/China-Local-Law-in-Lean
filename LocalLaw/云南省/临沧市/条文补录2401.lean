import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第二十四条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_fa6f03e0910b_24 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_fa6f03e0910b_24 (e : Evidence) :
    review check_fa6f03e0910b_24 e = .missing ↔ gap check_fa6f03e0910b_24 e :=
  gap_iff check_fa6f03e0910b_24 e
example : tests check_fa6f03e0910b_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《临沧市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
原文节选
第三十二条（节选）　论证、听证情况应当向主任会议报告。
报告报送要求
-/
def check_fa6f03e0910b_32 : Rule := ⟨"论证、听证情况", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_fa6f03e0910b_32 (e : Evidence) :
    review check_fa6f03e0910b_32 e = .missing ↔ gap check_fa6f03e0910b_32 e :=
  gap_iff check_fa6f03e0910b_32 e
example : tests check_fa6f03e0910b_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
