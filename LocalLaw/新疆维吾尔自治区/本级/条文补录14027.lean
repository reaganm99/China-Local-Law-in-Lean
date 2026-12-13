import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十二条（节选）　规范性文件应当自公布之日起三十日内报送备案。
登记备案要求
-/
def check_b10fe4d451d5_12 : Rule := ⟨"规范性文件", none, "自公布之日起三十日内报送", none, .register, "备案", ""⟩
theorem rule_b10fe4d451d5_12 (e : Evidence) :
    review check_b10fe4d451d5_12 e = .missing ↔ gap check_b10fe4d451d5_12 e :=
  gap_iff check_b10fe4d451d5_12 e
example : tests check_b10fe4d451d5_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
