import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八十五条（节选）　专门委员会的审查意见应当向主任会议报告，
报告报送要求
-/
def check_6afa2c987780_85 : Rule := ⟨"专门委员会的审查意见", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_6afa2c987780_85 (e : Evidence) :
    review check_6afa2c987780_85 e = .missing ↔ gap check_6afa2c987780_85 e :=
  gap_iff check_6afa2c987780_85 e
example : tests check_6afa2c987780_85 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
