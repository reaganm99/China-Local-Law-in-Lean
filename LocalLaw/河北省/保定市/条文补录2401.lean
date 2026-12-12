import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第十八条（节选）　市人民政府认定的市级工业遗产，应当向社会公布。
公示公开要求
-/
def check_0f896e9abd33_18 : Rule := ⟨"市人民政府认定的市级工业遗产，", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0f896e9abd33_18 (e : Evidence) :
    review check_0f896e9abd33_18 e = .missing ↔ gap check_0f896e9abd33_18 e :=
  gap_iff check_0f896e9abd33_18 e
example : tests check_0f896e9abd33_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
