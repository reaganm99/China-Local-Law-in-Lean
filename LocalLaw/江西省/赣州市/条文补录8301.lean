import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第一条（节选）　为了引导、规范与促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养，促进社会文明进步，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f0eecf66679a_1 : Rule :=
  ⟨"引导、规范与促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养，促进社会文明进步", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_f0eecf66679a_1 (e : Point → Fact) :
    review check_f0eecf66679a_1 e = .consistent ↔
    e (.aim check_f0eecf66679a_1.purpose) = .yes ∧ e (.localFacts check_f0eecf66679a_1.locality) = .yes ∧
    (∀ s ∈ check_f0eecf66679a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f0eecf66679a_1.general, e (.general s) = .yes) :=
  consistent_iff check_f0eecf66679a_1 e
example : tests check_f0eecf66679a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第一条（节选）　为了及时有效化解矛盾纠纷，保障当事人合法权益，维护社会和谐稳定，提升社会治理现代化水平，建设更高水平的平安赣州，根据《中华人民共和国人民调解法》、《江西省矛盾纠纷多元化解条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_12aaa2da370d_1 : Rule :=
  ⟨"及时有效化解矛盾纠纷，保障当事人合法权益，维护社会和谐稳定，提升社会治理现代化水平，建设更高水平的平安赣州", ["中华人民共和国人民调解法", "江西省矛盾纠纷多元化解条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_12aaa2da370d_1 (e : Point → Fact) :
    review check_12aaa2da370d_1 e = .consistent ↔
    e (.aim check_12aaa2da370d_1.purpose) = .yes ∧ e (.localFacts check_12aaa2da370d_1.locality) = .yes ∧
    (∀ s ∈ check_12aaa2da370d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_12aaa2da370d_1.general, e (.general s) = .yes) :=
  consistent_iff check_12aaa2da370d_1 e
example : tests check_12aaa2da370d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
