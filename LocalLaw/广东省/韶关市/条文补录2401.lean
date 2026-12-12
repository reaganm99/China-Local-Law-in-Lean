import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第八条（节选）　提出年度立法计划项目建议时，应当报送立法建议项目书，
报告报送要求
-/
def check_a8ca1805338b_8 : Rule := ⟨"提出年度立法计划项目建议时，", none, "", none, .report, "报送", "立法建议项目书"⟩
theorem rule_a8ca1805338b_8 (e : Evidence) :
    review check_a8ca1805338b_8 e = .missing ↔ gap check_a8ca1805338b_8 e :=
  gap_iff check_a8ca1805338b_8 e
example : tests check_a8ca1805338b_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十一条（节选）　市人民代表大会常务委员会编制的立法计划应当报送广东省人民代表大会常务委员会有关工作机构。
报告报送要求
-/
def check_a8ca1805338b_11 : Rule := ⟨"市人民代表大会常务委员会编制的立法计划", none, "", none, .report, "报送", "广东省人民代表大会常务委员会有关工作机构"⟩
theorem rule_a8ca1805338b_11 (e : Evidence) :
    review check_a8ca1805338b_11 e = .missing ↔ gap check_a8ca1805338b_11 e :=
  gap_iff check_a8ca1805338b_11 e
example : tests check_a8ca1805338b_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a8ca1805338b_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a8ca1805338b_46 (e : Evidence) :
    review check_a8ca1805338b_46 e = .missing ↔ gap check_a8ca1805338b_46 e :=
  gap_iff check_a8ca1805338b_46 e
example : tests check_a8ca1805338b_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十七条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_a8ca1805338b_47 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a8ca1805338b_47 (e : Evidence) :
    review check_a8ca1805338b_47 e = .missing ↔ gap check_a8ca1805338b_47 e :=
  gap_iff check_a8ca1805338b_47 e
example : tests check_a8ca1805338b_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第五十八条（节选）　公布地方性法规的公告应当载明该法规的制定机关、批准机关，
登记备案要求
-/
def check_a8ca1805338b_58 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该法规的制定机关、批准机关"⟩
theorem rule_a8ca1805338b_58 (e : Evidence) :
    review check_a8ca1805338b_58 e = .missing ↔ gap check_a8ca1805338b_58 e :=
  gap_iff check_a8ca1805338b_58 e
example : tests check_a8ca1805338b_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第六十八条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_a8ca1805338b_68 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a8ca1805338b_68 (e : Evidence) :
    review check_a8ca1805338b_68 e = .missing ↔ gap check_a8ca1805338b_68 e :=
  gap_iff check_a8ca1805338b_68 e
example : tests check_a8ca1805338b_68 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第十六条（节选）　红色资源保护名录应当载明红色资源的名称、类别、级别、产权归属、历史价值、代表性等内容，
登记备案要求
-/
def check_6ed8869a1378_16 : Rule := ⟨"红色资源保护名录", none, "", none, .register, "载明", "红色资源的名称、类别、级别、产权归属、历史价值、代表性等内容"⟩
theorem rule_6ed8869a1378_16 (e : Evidence) :
    review check_6ed8869a1378_16 e = .missing ↔ gap check_6ed8869a1378_16 e :=
  gap_iff check_6ed8869a1378_16 e
example : tests check_6ed8869a1378_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
