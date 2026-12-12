import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_41f2a22450c3_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_41f2a22450c3_38 (e : Evidence) :
    review check_41f2a22450c3_38 e = .missing ↔ gap check_41f2a22450c3_38 e :=
  gap_iff check_41f2a22450c3_38 e
example : tests check_41f2a22450c3_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第六十四条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_41f2a22450c3_64 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_41f2a22450c3_64 (e : Evidence) :
    review check_41f2a22450c3_64 e = .missing ↔ gap check_41f2a22450c3_64 e :=
  gap_iff check_41f2a22450c3_64 e
example : tests check_41f2a22450c3_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第三十五条（节选）　提供应急物业管理的，镇人民政府、街道办事处应当将服务内容、服务费用等相关内容在物业管理区域内显著位置公示，
公示公开要求
-/
def check_c3302dcfc62a_35 : Rule := ⟨"提供应急物业管理的，镇人民政府、街道办事处", none, "将服务内容、服务费用等相关内容在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_c3302dcfc62a_35 (e : Evidence) :
    review check_c3302dcfc62a_35 e = .missing ↔ gap check_c3302dcfc62a_35 e :=
  gap_iff check_c3302dcfc62a_35 e
example : tests check_c3302dcfc62a_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
