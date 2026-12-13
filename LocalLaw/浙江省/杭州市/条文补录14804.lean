import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第十三条（节选）　登记凭证应当载明被登记人信息、登记机关和登记时间等。
登记备案要求
-/
def check_d2bfdacd0b66_13 : Rule := ⟨"登记凭证", none, "", none, .register, "载明", "被登记人信息、登记机关和登记时间等"⟩
theorem rule_d2bfdacd0b66_13 (e : Evidence) :
    review check_d2bfdacd0b66_13 e = .missing ↔ gap check_d2bfdacd0b66_13 e :=
  gap_iff check_d2bfdacd0b66_13 e
example : tests check_d2bfdacd0b66_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
