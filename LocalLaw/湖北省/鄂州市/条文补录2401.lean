import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第八条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_0e62c40738f6_8 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_0e62c40738f6_8 (e : Evidence) :
    review check_0e62c40738f6_8 e = .missing ↔ gap check_0e62c40738f6_8 e :=
  gap_iff check_0e62c40738f6_8 e
example : tests check_0e62c40738f6_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第十九条（节选）　法规案提出时，提案人应当向常务委员会报告征求意见情况。
报告报送要求
-/
def check_0e62c40738f6_19 : Rule := ⟨"法规案提出时，提案人", none, "向常务委员会", none, .report, "报告", "征求意见情况"⟩
theorem rule_0e62c40738f6_19 (e : Evidence) :
    review check_0e62c40738f6_19 e = .missing ↔ gap check_0e62c40738f6_19 e :=
  gap_iff check_0e62c40738f6_19 e
example : tests check_0e62c40738f6_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_0e62c40738f6_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0e62c40738f6_40 (e : Evidence) :
    review check_0e62c40738f6_40 e = .missing ↔ gap check_0e62c40738f6_40 e :=
  gap_iff check_0e62c40738f6_40 e
example : tests check_0e62c40738f6_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第六十二条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_0e62c40738f6_62 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_0e62c40738f6_62 (e : Evidence) :
    review check_0e62c40738f6_62 e = .missing ↔ gap check_0e62c40738f6_62 e :=
  gap_iff check_0e62c40738f6_62 e
example : tests check_0e62c40738f6_62 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十八条（节选）　各级湖长名单、保护职责、保护目标、监督电话应当向社会公布。
公示公开要求
-/
def check_2def3514f422_38 : Rule := ⟨"各级湖长名单、保护职责、保护目标、监督电话", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_2def3514f422_38 (e : Evidence) :
    review check_2def3514f422_38 e = .missing ↔ gap check_2def3514f422_38 e :=
  gap_iff check_2def3514f422_38 e
example : tests check_2def3514f422_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
