import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十五条（节选）　法规案提出时，提案人应当向常务委员会报告征求意见情况。
报告报送要求
-/
def check_94b268257578_15 : Rule := ⟨"法规案提出时，提案人", none, "向常务委员会", none, .report, "报告", "征求意见情况"⟩
theorem rule_94b268257578_15 (e : Evidence) :
    review check_94b268257578_15 e = .missing ↔ gap check_94b268257578_15 e :=
  gap_iff check_94b268257578_15 e
example : tests check_94b268257578_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_94b268257578_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_94b268257578_36 (e : Evidence) :
    review check_94b268257578_36 e = .missing ↔ gap check_94b268257578_36 e :=
  gap_iff check_94b268257578_36 e
example : tests check_94b268257578_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第五十八条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_94b268257578_58 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_94b268257578_58 (e : Evidence) :
    review check_94b268257578_58 e = .missing ↔ gap check_94b268257578_58 e :=
  gap_iff check_94b268257578_58 e
example : tests check_94b268257578_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
