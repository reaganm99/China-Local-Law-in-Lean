import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第六条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_76a43f957cc2_6 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_76a43f957cc2_6 (e : Evidence) :
    review check_76a43f957cc2_6 e = .missing ↔ gap check_76a43f957cc2_6 e :=
  gap_iff check_76a43f957cc2_6 e
example : tests check_76a43f957cc2_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第十七条（节选）　法规案提出时，提案人应当向常务委员会报告征求意见情况。
报告报送要求
-/
def check_76a43f957cc2_17 : Rule := ⟨"法规案提出时，提案人", none, "向常务委员会", none, .report, "报告", "征求意见情况"⟩
theorem rule_76a43f957cc2_17 (e : Evidence) :
    review check_76a43f957cc2_17 e = .missing ↔ gap check_76a43f957cc2_17 e :=
  gap_iff check_76a43f957cc2_17 e
example : tests check_76a43f957cc2_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_76a43f957cc2_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_76a43f957cc2_38 (e : Evidence) :
    review check_76a43f957cc2_38 e = .missing ↔ gap check_76a43f957cc2_38 e :=
  gap_iff check_76a43f957cc2_38 e
example : tests check_76a43f957cc2_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
原文节选
第六十条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_76a43f957cc2_60 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_76a43f957cc2_60 (e : Evidence) :
    review check_76a43f957cc2_60 e = .missing ↔ gap check_76a43f957cc2_60 e :=
  gap_iff check_76a43f957cc2_60 e
example : tests check_76a43f957cc2_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
