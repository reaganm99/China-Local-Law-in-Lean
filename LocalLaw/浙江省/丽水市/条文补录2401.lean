import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第三十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_e412f7978218_35 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e412f7978218_35 (e : Evidence) :
    review check_e412f7978218_35 e = .missing ↔ gap check_e412f7978218_35 e :=
  gap_iff check_e412f7978218_35 e
example : tests check_e412f7978218_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会制定的地方性法规应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_e412f7978218_44 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_e412f7978218_44 (e : Evidence) :
    review check_e412f7978218_44 e = .missing ↔ gap check_e412f7978218_44 e :=
  gap_iff check_e412f7978218_44 e
example : tests check_e412f7978218_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第三十六条（节选）　物业服务人应当将承接查验的结果在物业管理区域内显著位置公告。
公示公开要求
-/
def check_515ba591fc22_36 : Rule := ⟨"物业服务人", none, "将承接查验的结果在物业管理区域内显著位置", none, .publish, "公告", ""⟩
theorem rule_515ba591fc22_36 (e : Evidence) :
    review check_515ba591fc22_36 e = .missing ↔ gap check_515ba591fc22_36 e :=
  gap_iff check_515ba591fc22_36 e
example : tests check_515ba591fc22_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
