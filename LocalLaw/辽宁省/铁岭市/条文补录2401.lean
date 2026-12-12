import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第十三条（节选）　常务委员会法制工作机构应当通过新闻媒体发布公告，
公示公开要求
-/
def check_7ec78885903d_13 : Rule := ⟨"常务委员会法制工作机构", none, "通过新闻媒体发布", none, .publish, "公告", ""⟩
theorem rule_7ec78885903d_13 (e : Evidence) :
    review check_7ec78885903d_13 e = .missing ↔ gap check_7ec78885903d_13 e :=
  gap_iff check_7ec78885903d_13 e
example : tests check_7ec78885903d_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_7ec78885903d_49 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_7ec78885903d_49 (e : Evidence) :
    review check_7ec78885903d_49 e = .missing ↔ gap check_7ec78885903d_49 e :=
  gap_iff check_7ec78885903d_49 e
example : tests check_7ec78885903d_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第五十九条（节选）　公布地方性法规的公告应当载明该地方性法规的制定机关、批准机关、通过日期、批准日期和施行日期。
登记备案要求
-/
def check_7ec78885903d_59 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定机关、批准机关、通过日期、批准日期和施行日期"⟩
theorem rule_7ec78885903d_59 (e : Evidence) :
    review check_7ec78885903d_59 e = .missing ↔ gap check_7ec78885903d_59 e :=
  gap_iff check_7ec78885903d_59 e
example : tests check_7ec78885903d_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第七十五条（节选）　地方性法规、地方性法规解释应当依法报送备案。
报告报送要求
-/
def check_7ec78885903d_75 : Rule := ⟨"地方性法规、地方性法规解释", some "依法", "", none, .report, "报送", "备案"⟩
theorem rule_7ec78885903d_75 (e : Evidence) :
    review check_7ec78885903d_75 e = .missing ↔ gap check_7ec78885903d_75 e :=
  gap_iff check_7ec78885903d_75 e
example : tests check_7ec78885903d_75 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
