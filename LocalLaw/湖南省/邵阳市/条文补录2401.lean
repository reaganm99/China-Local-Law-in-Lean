import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第四十八条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在表决前应当报请省人民代表大会常务委员会法制工作委员会指导。
报告报送要求
-/
def check_75fba41cc3e6_48 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在表决前", none, "", none, .report, "报请", "省人民代表大会常务委员会法制工作委员会指导"⟩
theorem rule_75fba41cc3e6_48 (e : Evidence) :
    review check_75fba41cc3e6_48 e = .missing ↔ gap check_75fba41cc3e6_48 e :=
  gap_iff check_75fba41cc3e6_48 e
example : tests check_75fba41cc3e6_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《邵阳市邵水保护条例》
https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e
原文节选
第九条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_324d4842daa0_9 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_324d4842daa0_9 (e : Evidence) :
    review check_324d4842daa0_9 e = .missing ↔ gap check_324d4842daa0_9 e :=
  gap_iff check_324d4842daa0_9 e
example : tests check_324d4842daa0_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
