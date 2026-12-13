import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《郴州市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，建设文明和谐城市，依据法律、法规的有关规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_72061826798d_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，建设文明和谐城市", [], some "法律、法规的有关规定", "结合本市实际"⟩
theorem rule_72061826798d_1 (e : Point → Fact) :
    review check_72061826798d_1 e = .consistent ↔
    e (.aim check_72061826798d_1.purpose) = .yes ∧ e (.localFacts check_72061826798d_1.locality) = .yes ∧
    (∀ s ∈ check_72061826798d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72061826798d_1.general, e (.general s) = .yes) :=
  consistent_iff check_72061826798d_1 e
example : tests check_72061826798d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《郴州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进公民文明行为，提高社会文明程度，依据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d2315485ce1c_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，促进公民文明行为，提高社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d2315485ce1c_1 (e : Point → Fact) :
    review check_d2315485ce1c_1 e = .consistent ↔
    e (.aim check_d2315485ce1c_1.purpose) = .yes ∧ e (.localFacts check_d2315485ce1c_1.locality) = .yes ∧
    (∀ s ∈ check_d2315485ce1c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d2315485ce1c_1.general, e (.general s) = .yes) :=
  consistent_iff check_d2315485ce1c_1 e
example : tests check_d2315485ce1c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
