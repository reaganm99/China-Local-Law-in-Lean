import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第二十条（节选）　单位出售废旧电力设施器材的，经办人须持单位介绍信和本人的身份证明，介绍信应当注明废旧电力设施器材的来源、数量、规格等；
登记备案要求
-/
def check_4fd6db380f87_20 : Rule := ⟨"单位出售废旧电力设施器材的，经办人须持单位介绍信和本人的身份证明，介绍信", none, "", none, .register, "注明", "废旧电力设施器材的来源、数量、规格等"⟩
theorem rule_4fd6db380f87_20 (e : Evidence) :
    review check_4fd6db380f87_20 e = .missing ↔ gap check_4fd6db380f87_20 e :=
  gap_iff check_4fd6db380f87_20 e
example : tests check_4fd6db380f87_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
