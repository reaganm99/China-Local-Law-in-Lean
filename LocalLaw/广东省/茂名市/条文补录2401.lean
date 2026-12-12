import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十一条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ef6133525b40_51 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ef6133525b40_51 (e : Evidence) :
    review check_ef6133525b40_51 e = .missing ↔ gap check_ef6133525b40_51 e :=
  gap_iff check_ef6133525b40_51 e
example : tests check_ef6133525b40_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十二条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_ef6133525b40_52 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ef6133525b40_52 (e : Evidence) :
    review check_ef6133525b40_52 e = .missing ↔ gap check_ef6133525b40_52 e :=
  gap_iff check_ef6133525b40_52 e
example : tests check_ef6133525b40_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第五十九条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_ef6133525b40_59 : Rule := ⟨"修改地方性法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_ef6133525b40_59 (e : Evidence) :
    review check_ef6133525b40_59 e = .missing ↔ gap check_ef6133525b40_59 e :=
  gap_iff check_ef6133525b40_59 e
example : tests check_ef6133525b40_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七十三条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_ef6133525b40_73 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ef6133525b40_73 (e : Evidence) :
    review check_ef6133525b40_73 e = .missing ↔ gap check_ef6133525b40_73 e :=
  gap_iff check_ef6133525b40_73 e
example : tests check_ef6133525b40_73 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
