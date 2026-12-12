import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_fa1053320658_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_fa1053320658_36 (e : Evidence) :
    review check_fa1053320658_36 e = .missing ↔ gap check_fa1053320658_36 e :=
  gap_iff check_fa1053320658_36 e
example : tests check_fa1053320658_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_fa1053320658_44 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_fa1053320658_44 (e : Evidence) :
    review check_fa1053320658_44 e = .missing ↔ gap check_fa1053320658_44 e :=
  gap_iff check_fa1053320658_44 e
example : tests check_fa1053320658_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第五十二条（节选）　市人民代表大会常务委员会通过的地方性法规解释，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_fa1053320658_52 : Rule := ⟨"市人民代表大会常务委员会通过的地方性法规解释，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_fa1053320658_52 (e : Evidence) :
    review check_fa1053320658_52 e = .missing ↔ gap check_fa1053320658_52 e :=
  gap_iff check_fa1053320658_52 e
example : tests check_fa1053320658_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第七条（节选）　生态环境主管部门应当公布投诉、举报电话，
公示公开要求
-/
def check_f05aa59b9a07_7 : Rule := ⟨"生态环境主管部门", none, "", none, .publish, "公布", "投诉、举报电话"⟩
theorem rule_f05aa59b9a07_7 (e : Evidence) :
    review check_f05aa59b9a07_7 e = .missing ↔ gap check_f05aa59b9a07_7 e :=
  gap_iff check_f05aa59b9a07_7 e
example : tests check_f05aa59b9a07_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
