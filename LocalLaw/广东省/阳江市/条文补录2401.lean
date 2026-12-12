import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第十二条（节选）　提出立法计划建议项目的，应当报送立法项目建议书，
报告报送要求
-/
def check_39c4f781ddd1_12 : Rule := ⟨"提出立法计划建议项目的，", none, "", none, .report, "报送", "立法项目建议书"⟩
theorem rule_39c4f781ddd1_12 (e : Evidence) :
    review check_39c4f781ddd1_12 e = .missing ↔ gap check_39c4f781ddd1_12 e :=
  gap_iff check_39c4f781ddd1_12 e
example : tests check_39c4f781ddd1_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_39c4f781ddd1_49 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_39c4f781ddd1_49 (e : Evidence) :
    review check_39c4f781ddd1_49 e = .missing ↔ gap check_39c4f781ddd1_49 e :=
  gap_iff check_39c4f781ddd1_49 e
example : tests check_39c4f781ddd1_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_39c4f781ddd1_59 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_39c4f781ddd1_59 (e : Evidence) :
    review check_39c4f781ddd1_59 e = .missing ↔ gap check_39c4f781ddd1_59 e :=
  gap_iff check_39c4f781ddd1_59 e
example : tests check_39c4f781ddd1_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第七十条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_39c4f781ddd1_70 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_39c4f781ddd1_70 (e : Evidence) :
    review check_39c4f781ddd1_70 e = .missing ↔ gap check_39c4f781ddd1_70 e :=
  gap_iff check_39c4f781ddd1_70 e
example : tests check_39c4f781ddd1_70 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
