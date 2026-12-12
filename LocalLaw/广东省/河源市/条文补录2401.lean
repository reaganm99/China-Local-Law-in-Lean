import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第十三条（节选）　提出年度立法建议项目的，应当提交立法建议项目书，
报告报送要求
-/
def check_e7f25b64f67b_13 : Rule := ⟨"提出年度立法建议项目的，", none, "", none, .report, "提交", "立法建议项目书"⟩
theorem rule_e7f25b64f67b_13 (e : Evidence) :
    review check_e7f25b64f67b_13 e = .missing ↔ gap check_e7f25b64f67b_13 e :=
  gap_iff check_e7f25b64f67b_13 e
example : tests check_e7f25b64f67b_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五十四条（节选）　论证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_e7f25b64f67b_54 : Rule := ⟨"论证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_e7f25b64f67b_54 (e : Evidence) :
    review check_e7f25b64f67b_54 e = .missing ↔ gap check_e7f25b64f67b_54 e :=
  gap_iff check_e7f25b64f67b_54 e
example : tests check_e7f25b64f67b_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五十五条（节选）　听证情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_e7f25b64f67b_55 : Rule := ⟨"听证情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_e7f25b64f67b_55 (e : Evidence) :
    review check_e7f25b64f67b_55 e = .missing ↔ gap check_e7f25b64f67b_55 e :=
  gap_iff check_e7f25b64f67b_55 e
example : tests check_e7f25b64f67b_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第五十九条（节选）　市人民代表大会及其常务委员会通过的地方性法规，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_e7f25b64f67b_59 : Rule := ⟨"市人民代表大会及其常务委员会通过的地方性法规，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_e7f25b64f67b_59 (e : Evidence) :
    review check_e7f25b64f67b_59 e = .missing ↔ gap check_e7f25b64f67b_59 e :=
  gap_iff check_e7f25b64f67b_59 e
example : tests check_e7f25b64f67b_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
原文节选
第六十九条（节选）　评估情况应当向市人民代表大会常务委员会报告。
报告报送要求
-/
def check_e7f25b64f67b_69 : Rule := ⟨"评估情况", none, "向市人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_e7f25b64f67b_69 (e : Evidence) :
    review check_e7f25b64f67b_69 e = .missing ↔ gap check_e7f25b64f67b_69 e :=
  gap_iff check_e7f25b64f67b_69 e
example : tests check_e7f25b64f67b_69 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
