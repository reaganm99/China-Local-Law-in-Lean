import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第二十六条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_1085f4ddfce7_26 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1085f4ddfce7_26 (e : Evidence) :
    review check_1085f4ddfce7_26 e = .missing ↔ gap check_1085f4ddfce7_26 e :=
  gap_iff check_1085f4ddfce7_26 e
example : tests check_1085f4ddfce7_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《衡阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b870fac6b5b33
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在表决前应当报请省人民代表大会常务委员会法制工作委员会指导。
报告报送要求
-/
def check_1085f4ddfce7_46 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在表决前", none, "", none, .report, "报请", "省人民代表大会常务委员会法制工作委员会指导"⟩
theorem rule_1085f4ddfce7_46 (e : Evidence) :
    review check_1085f4ddfce7_46 e = .missing ↔ gap check_1085f4ddfce7_46 e :=
  gap_iff check_1085f4ddfce7_46 e
example : tests check_1085f4ddfce7_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
