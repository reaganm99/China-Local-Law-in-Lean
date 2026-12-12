import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第三十三条（节选）　提案人修改完善后再次向市人大常委会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_79d7e9ae22cb_33 : Rule := ⟨"提案人修改完善后再次向市人大常委会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_79d7e9ae22cb_33 (e : Evidence) :
    review check_79d7e9ae22cb_33 e = .missing ↔ gap check_79d7e9ae22cb_33 e :=
  gap_iff check_79d7e9ae22cb_33 e
example : tests check_79d7e9ae22cb_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
