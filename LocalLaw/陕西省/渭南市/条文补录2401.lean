import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第五十二条（节选）　约谈和整改情况应当向社会公布。
公示公开要求
-/
def check_0373655375c3_52 : Rule := ⟨"约谈和整改情况", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0373655375c3_52 (e : Evidence) :
    review check_0373655375c3_52 e = .missing ↔ gap check_0373655375c3_52 e :=
  gap_iff check_0373655375c3_52 e
example : tests check_0373655375c3_52 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第四十二条（节选）　法规的解释应当报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_c2820e8b8453_42 : Rule := ⟨"法规的解释", none, "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_c2820e8b8453_42 (e : Evidence) :
    review check_c2820e8b8453_42 e = .missing ↔ gap check_c2820e8b8453_42 e :=
  gap_iff check_c2820e8b8453_42 e
example : tests check_c2820e8b8453_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
