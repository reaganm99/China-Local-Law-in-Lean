import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_f406f8e72cc4_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f406f8e72cc4_36 (e : Evidence) :
    review check_f406f8e72cc4_36 e = .missing ↔ gap check_f406f8e72cc4_36 e :=
  gap_iff check_f406f8e72cc4_36 e
example : tests check_f406f8e72cc4_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第四十五条（节选）　市人民代表大会及其常务委员会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_f406f8e72cc4_45 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_f406f8e72cc4_45 (e : Evidence) :
    review check_f406f8e72cc4_45 e = .missing ↔ gap check_f406f8e72cc4_45 e :=
  gap_iff check_f406f8e72cc4_45 e
example : tests check_f406f8e72cc4_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第十五条（节选）　首次业主大会会议召开后，筹备组应当将筹备经费的使用情况向全体业主公布，
公示公开要求
-/
def check_74c4a0b62f43_15 : Rule := ⟨"首次业主大会会议召开后，筹备组", none, "将筹备经费的使用情况", some "向全体业主", .publish, "公布", ""⟩
theorem rule_74c4a0b62f43_15 (e : Evidence) :
    review check_74c4a0b62f43_15 e = .missing ↔ gap check_74c4a0b62f43_15 e :=
  gap_iff check_74c4a0b62f43_15 e
example : tests check_74c4a0b62f43_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
