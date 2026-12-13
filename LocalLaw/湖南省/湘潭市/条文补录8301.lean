import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第一条（节选）　为了提升市域社会治理现代化水平，推进平安湘潭建设，促进社会和谐稳定，增进人民幸福安宁，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_12f1d109c61f_1 : Rule :=
  ⟨"提升市域社会治理现代化水平，推进平安湘潭建设，促进社会和谐稳定，增进人民幸福安宁", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_12f1d109c61f_1 (e : Point → Fact) :
    review check_12f1d109c61f_1 e = .consistent ↔
    e (.aim check_12f1d109c61f_1.purpose) = .yes ∧ e (.localFacts check_12f1d109c61f_1.locality) = .yes ∧
    (∀ s ∈ check_12f1d109c61f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_12f1d109c61f_1.general, e (.general s) = .yes) :=
  consistent_iff check_12f1d109c61f_1 e
example : tests check_12f1d109c61f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
