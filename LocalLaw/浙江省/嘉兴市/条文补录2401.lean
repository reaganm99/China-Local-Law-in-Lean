import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_75f964af02f9_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_75f964af02f9_36 (e : Evidence) :
    review check_75f964af02f9_36 e = .missing ↔ gap check_75f964af02f9_36 e :=
  gap_iff check_75f964af02f9_36 e
example : tests check_75f964af02f9_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第四十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_75f964af02f9_45 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_75f964af02f9_45 (e : Evidence) :
    review check_75f964af02f9_45 e = .missing ↔ gap check_75f964af02f9_45 e :=
  gap_iff check_75f964af02f9_45 e
example : tests check_75f964af02f9_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
原文节选
第四条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_29dd184984ab_4 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_29dd184984ab_4 (e : Evidence) :
    review check_29dd184984ab_4 e = .missing ↔ gap check_29dd184984ab_4 e :=
  gap_iff check_29dd184984ab_4 e
example : tests check_29dd184984ab_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
