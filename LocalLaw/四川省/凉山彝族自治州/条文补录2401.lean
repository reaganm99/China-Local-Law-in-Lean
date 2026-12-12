import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十二条（节选）　自治州人民政府年度立法计划应当报送常务委员会。
报告报送要求
-/
def check_c870e5fa9ef4_12 : Rule := ⟨"自治州人民政府年度立法计划", none, "", none, .report, "报送", "常务委员会"⟩
theorem rule_c870e5fa9ef4_12 (e : Evidence) :
    review check_c870e5fa9ef4_12 e = .missing ↔ gap check_c870e5fa9ef4_12 e :=
  gap_iff check_c870e5fa9ef4_12 e
example : tests check_c870e5fa9ef4_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第三十四条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c870e5fa9ef4_34 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c870e5fa9ef4_34 (e : Evidence) :
    review check_c870e5fa9ef4_34 e = .missing ↔ gap check_c870e5fa9ef4_34 e :=
  gap_iff check_c870e5fa9ef4_34 e
example : tests check_c870e5fa9ef4_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
