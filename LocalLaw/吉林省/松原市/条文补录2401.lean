import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_d308f6e77b95_31 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d308f6e77b95_31 (e : Evidence) :
    review check_d308f6e77b95_31 e = .missing ↔ gap check_d308f6e77b95_31 e :=
  gap_iff check_d308f6e77b95_31 e
example : tests check_d308f6e77b95_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第五十六条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_d308f6e77b95_56 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_d308f6e77b95_56 (e : Evidence) :
    review check_d308f6e77b95_56 e = .missing ↔ gap check_d308f6e77b95_56 e :=
  gap_iff check_d308f6e77b95_56 e
example : tests check_d308f6e77b95_56 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
