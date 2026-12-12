import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十九条（节选）　修正地方性法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_66c67b599b06_19 : Rule := ⟨"修正地方性法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_66c67b599b06_19 (e : Evidence) :
    review check_66c67b599b06_19 e = .missing ↔ gap check_66c67b599b06_19 e :=
  gap_iff check_66c67b599b06_19 e
example : tests check_66c67b599b06_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第四十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_66c67b599b06_41 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_66c67b599b06_41 (e : Evidence) :
    review check_66c67b599b06_41 e = .missing ↔ gap check_66c67b599b06_41 e :=
  gap_iff check_66c67b599b06_41 e
example : tests check_66c67b599b06_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《江西武功山风景名胜区——吉安武功山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d4fde57b407bb
原文节选
第十条（节选）　市人民政府和安福武功山管委会应当依法将批准的武功山风景名胜区规划向社会公布。
公示公开要求
-/
def check_1c5f80e3536d_10 : Rule := ⟨"市人民政府和安福武功山管委会", some "依法", "将批准的武功山风景名胜区规划", some "向社会", .publish, "公布", ""⟩
theorem rule_1c5f80e3536d_10 (e : Evidence) :
    review check_1c5f80e3536d_10 e = .missing ↔ gap check_1c5f80e3536d_10 e :=
  gap_iff check_1c5f80e3536d_10 e
example : tests check_1c5f80e3536d_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
