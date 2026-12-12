import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第六十二条（节选）　市人民代表大会常务委员会对地方性法规作出的解释，应当报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_deea71102baa_62 : Rule := ⟨"市人民代表大会常务委员会对地方性法规作出的解释，", none, "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_deea71102baa_62 (e : Evidence) :
    review check_deea71102baa_62 e = .missing ↔ gap check_deea71102baa_62 e :=
  gap_iff check_deea71102baa_62 e
example : tests check_deea71102baa_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
