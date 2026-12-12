import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《湘西土家族苗族自治州人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77b323c25f3
原文节选
第四十五条（节选）　州人民代表大会及其常务委员会制定的地方性法规，在表决前应当报请省人民代表大会常务委员会法制工作委员会指导。
报告报送要求
-/
def check_01bc652ff294_45 : Rule := ⟨"州人民代表大会及其常务委员会制定的地方性法规，在表决前", none, "", none, .report, "报请", "省人民代表大会常务委员会法制工作委员会指导"⟩
theorem rule_01bc652ff294_45 (e : Evidence) :
    review check_01bc652ff294_45 e = .missing ↔ gap check_01bc652ff294_45 e :=
  gap_iff check_01bc652ff294_45 e
example : tests check_01bc652ff294_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
