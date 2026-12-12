import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第四十三条（节选）　市人民代表大会常务委员会法规的解释应当报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_3b295c1678ae_43 : Rule := ⟨"市人民代表大会常务委员会法规的解释", none, "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_3b295c1678ae_43 (e : Evidence) :
    review check_3b295c1678ae_43 e = .missing ↔ gap check_3b295c1678ae_43 e :=
  gap_iff check_3b295c1678ae_43 e
example : tests check_3b295c1678ae_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
