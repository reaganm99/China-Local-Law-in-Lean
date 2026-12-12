import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四十七条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_66e50e816a9c_47 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_66e50e816a9c_47 (e : Evidence) :
    review check_66e50e816a9c_47 e = .missing ↔ gap check_66e50e816a9c_47 e :=
  gap_iff check_66e50e816a9c_47 e
example : tests check_66e50e816a9c_47 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第十一条（节选）　红色资源数据库应当载明红色资源的名称、类别、产权归属、保护责任人、文化内涵、历史价值等内容；
登记备案要求
-/
def check_5de7790272c4_11 : Rule := ⟨"红色资源数据库", none, "", none, .register, "载明", "红色资源的名称、类别、产权归属、保护责任人、文化内涵、历史价值等内容"⟩
theorem rule_5de7790272c4_11 (e : Evidence) :
    review check_5de7790272c4_11 e = .missing ↔ gap check_5de7790272c4_11 e :=
  gap_iff check_5de7790272c4_11 e
example : tests check_5de7790272c4_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
