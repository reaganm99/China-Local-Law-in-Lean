import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第三十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_bb2df585d2b3_31 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_bb2df585d2b3_31 (e : Evidence) :
    review check_bb2df585d2b3_31 e = .missing ↔ gap check_bb2df585d2b3_31 e :=
  gap_iff check_bb2df585d2b3_31 e
example : tests check_bb2df585d2b3_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
