import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第三十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_0d01e7fd8e81_33 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0d01e7fd8e81_33 (e : Evidence) :
    review check_0d01e7fd8e81_33 e = .missing ↔ gap check_0d01e7fd8e81_33 e :=
  gap_iff check_0d01e7fd8e81_33 e
example : tests check_0d01e7fd8e81_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第五十九条（节选）　经过修改的地方性法规，还应当载明修改机关和修改日期、修改批准机关和批准日期。
登记备案要求
-/
def check_0d01e7fd8e81_59 : Rule := ⟨"经过修改的地方性法规，还", none, "", none, .register, "载明", "修改机关和修改日期、修改批准机关和批准日期"⟩
theorem rule_0d01e7fd8e81_59 (e : Evidence) :
    review check_0d01e7fd8e81_59 e = .missing ↔ gap check_0d01e7fd8e81_59 e :=
  gap_iff check_0d01e7fd8e81_59 e
example : tests check_0d01e7fd8e81_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
