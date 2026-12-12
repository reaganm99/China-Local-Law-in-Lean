import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_f063caa8ad81_4 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_f063caa8ad81_4 (e : Evidence) :
    review check_f063caa8ad81_4 e = .missing ↔ gap check_f063caa8ad81_4 e :=
  gap_iff check_f063caa8ad81_4 e
example : tests check_f063caa8ad81_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_f063caa8ad81_36 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f063caa8ad81_36 (e : Evidence) :
    review check_f063caa8ad81_36 e = .missing ↔ gap check_f063caa8ad81_36 e :=
  gap_iff check_f063caa8ad81_36 e
example : tests check_f063caa8ad81_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五十九条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_f063caa8ad81_59 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_f063caa8ad81_59 (e : Evidence) :
    review check_f063caa8ad81_59 e = .missing ↔ gap check_f063caa8ad81_59 e :=
  gap_iff check_f063caa8ad81_59 e
example : tests check_f063caa8ad81_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
