import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第八条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_e2c60e2ae236_8 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_e2c60e2ae236_8 (e : Evidence) :
    review check_e2c60e2ae236_8 e = .missing ↔ gap check_e2c60e2ae236_8 e :=
  gap_iff check_e2c60e2ae236_8 e
example : tests check_e2c60e2ae236_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第三十九条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_e2c60e2ae236_39 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e2c60e2ae236_39 (e : Evidence) :
    review check_e2c60e2ae236_39 e = .missing ↔ gap check_e2c60e2ae236_39 e :=
  gap_iff check_e2c60e2ae236_39 e
example : tests check_e2c60e2ae236_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六十一条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_e2c60e2ae236_61 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e2c60e2ae236_61 (e : Evidence) :
    review check_e2c60e2ae236_61 e = .missing ↔ gap check_e2c60e2ae236_61 e :=
  gap_iff check_e2c60e2ae236_61 e
example : tests check_e2c60e2ae236_61 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
