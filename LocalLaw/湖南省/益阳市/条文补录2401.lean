import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第二十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_239aa8b2b51d_28 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_239aa8b2b51d_28 (e : Evidence) :
    review check_239aa8b2b51d_28 e = .missing ↔ gap check_239aa8b2b51d_28 e :=
  gap_iff check_239aa8b2b51d_28 e
example : tests check_239aa8b2b51d_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第四十二条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_239aa8b2b51d_42 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_239aa8b2b51d_42 (e : Evidence) :
    review check_239aa8b2b51d_42 e = .missing ↔ gap check_239aa8b2b51d_42 e :=
  gap_iff check_239aa8b2b51d_42 e
example : tests check_239aa8b2b51d_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第四十六条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_239aa8b2b51d_46 : Rule := ⟨"修改地方性法规的，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_239aa8b2b51d_46 (e : Evidence) :
    review check_239aa8b2b51d_46 e = .missing ↔ gap check_239aa8b2b51d_46 e :=
  gap_iff check_239aa8b2b51d_46 e
example : tests check_239aa8b2b51d_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在表决前应当报请省人民代表大会常务委员会法制工作委员会指导。
报告报送要求
-/
def check_239aa8b2b51d_50 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在表决前", none, "", none, .report, "报请", "省人民代表大会常务委员会法制工作委员会指导"⟩
theorem rule_239aa8b2b51d_50 (e : Evidence) :
    review check_239aa8b2b51d_50 e = .missing ↔ gap check_239aa8b2b51d_50 e :=
  gap_iff check_239aa8b2b51d_50 e
example : tests check_239aa8b2b51d_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
