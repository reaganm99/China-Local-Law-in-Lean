import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第十四条（节选）　提出年度立法计划项目建议的，应当报送立法建议项目书，
报告报送要求
-/
def check_2a8025cadf57_14 : Rule := ⟨"提出年度立法计划项目建议的，", none, "", none, .report, "报送", "立法建议项目书"⟩
theorem rule_2a8025cadf57_14 (e : Evidence) :
    review check_2a8025cadf57_14 e = .missing ↔ gap check_2a8025cadf57_14 e :=
  gap_iff check_2a8025cadf57_14 e
example : tests check_2a8025cadf57_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第四十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_2a8025cadf57_45 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_2a8025cadf57_45 (e : Evidence) :
    review check_2a8025cadf57_45 e = .missing ↔ gap check_2a8025cadf57_45 e :=
  gap_iff check_2a8025cadf57_45 e
example : tests check_2a8025cadf57_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第四十六条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_2a8025cadf57_46 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_2a8025cadf57_46 (e : Evidence) :
    review check_2a8025cadf57_46 e = .missing ↔ gap check_2a8025cadf57_46 e :=
  gap_iff check_2a8025cadf57_46 e
example : tests check_2a8025cadf57_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五十三条（节选）　经市人民代表大会及其常务委员会通过的地方性法规，应当依法报请省人民代表大会常务委员会批准。
报告报送要求
-/
def check_2a8025cadf57_53 : Rule := ⟨"经市人民代表大会及其常务委员会通过的地方性法规，", some "依法", "", none, .report, "报请", "省人民代表大会常务委员会批准"⟩
theorem rule_2a8025cadf57_53 (e : Evidence) :
    review check_2a8025cadf57_53 e = .missing ↔ gap check_2a8025cadf57_53 e :=
  gap_iff check_2a8025cadf57_53 e
example : tests check_2a8025cadf57_53 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第六十五条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_2a8025cadf57_65 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_2a8025cadf57_65 (e : Evidence) :
    review check_2a8025cadf57_65 e = .missing ↔ gap check_2a8025cadf57_65 e :=
  gap_iff check_2a8025cadf57_65 e
example : tests check_2a8025cadf57_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第六十七条（节选）　修改、废止有关的地方性法规的建议，应当向主任会议报告。
报告报送要求
-/
def check_2a8025cadf57_67 : Rule := ⟨"修改、废止有关的地方性法规的建议，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_2a8025cadf57_67 (e : Evidence) :
    review check_2a8025cadf57_67 e = .missing ↔ gap check_2a8025cadf57_67 e :=
  gap_iff check_2a8025cadf57_67 e
example : tests check_2a8025cadf57_67 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十六条（节选）　市、县（市、区）精神文明建设委员会办事机构应当将不文明行为重点治理情况形成年度报告，
报告报送要求
-/
def check_d797307f3cdf_26 : Rule := ⟨"市、县（市、区）精神文明建设委员会办事机构", none, "将不文明行为重点治理情况形成年度", none, .report, "报告", ""⟩
theorem rule_d797307f3cdf_26 (e : Evidence) :
    review check_d797307f3cdf_26 e = .missing ↔ gap check_d797307f3cdf_26 e :=
  gap_iff check_d797307f3cdf_26 e
example : tests check_d797307f3cdf_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
