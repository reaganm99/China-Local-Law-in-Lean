import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第二十一条（节选）　修改地方性法规的，还应当提交修改前后对照表。
报告报送要求
-/
def check_de3dc0281809_21 : Rule := ⟨"修改地方性法规的，还", none, "", none, .report, "提交", "修改前后对照表"⟩
theorem rule_de3dc0281809_21 (e : Evidence) :
    review check_de3dc0281809_21 e = .missing ↔ gap check_de3dc0281809_21 e :=
  gap_iff check_de3dc0281809_21 e
example : tests check_de3dc0281809_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_de3dc0281809_49 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_de3dc0281809_49 (e : Evidence) :
    review check_de3dc0281809_49 e = .missing ↔ gap check_de3dc0281809_49 e :=
  gap_iff check_de3dc0281809_49 e
example : tests check_de3dc0281809_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第六十七条（节选）　市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，应当发布公告予以公布。
公示公开要求
-/
def check_de3dc0281809_67 : Rule := ⟨"市人民代表大会常务委员会通过的地方性法规解释，报省人民代表大会常务委员会批准后，", none, "", none, .publish, "发布", "公告予以公布"⟩
theorem rule_de3dc0281809_67 (e : Evidence) :
    review check_de3dc0281809_67 e = .missing ↔ gap check_de3dc0281809_67 e :=
  gap_iff check_de3dc0281809_67 e
example : tests check_de3dc0281809_67 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
