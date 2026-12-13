import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公众人身安全和健康，维护社会秩序和环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_87a1d7fc743c_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公众人身安全和健康，维护社会秩序和环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_87a1d7fc743c_1 (e : Point → Fact) :
    review check_87a1d7fc743c_1 e = .consistent ↔
    e (.aim check_87a1d7fc743c_1.purpose) = .yes ∧ e (.localFacts check_87a1d7fc743c_1.locality) = .yes ∧
    (∀ s ∈ check_87a1d7fc743c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_87a1d7fc743c_1.general, e (.general s) = .yes) :=
  consistent_iff check_87a1d7fc743c_1 e
example : tests check_87a1d7fc743c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
