import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第三条（节选）　养老服务促进工作应当坚持政府主导、社会参与、市场运作、政策支持的原则。
原则适用核对
-/
def check_fa42ff21b7f9_3 : Rule := ⟨"养老服务促进工作", none, .principle, "政府主导、社会参与、市场运作、政策支持的原则",
    "政府主导、社会参与、市场运作、政策支持的原则", [], none⟩
theorem rule_fa42ff21b7f9_3 (e : Evidence) :
    review check_fa42ff21b7f9_3 e = .unmet ↔ gap check_fa42ff21b7f9_3 e :=
  gap_iff check_fa42ff21b7f9_3 e
example : tests check_fa42ff21b7f9_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第三条（节选）　电梯安全管理应当坚持安全第一、预防为主、权责明确、综合治理、便民高效的原则。
原则适用核对
-/
def check_27f5de6fba15_3 : Rule := ⟨"电梯安全管理", none, .principle, "安全第一、预防为主、权责明确、综合治理、便民高效的原则",
    "安全第一、预防为主、权责明确、综合治理、便民高效的原则", [], none⟩
theorem rule_27f5de6fba15_3 (e : Evidence) :
    review check_27f5de6fba15_3 e = .unmet ↔ gap check_27f5de6fba15_3 e :=
  gap_iff check_27f5de6fba15_3 e
example : tests check_27f5de6fba15_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
