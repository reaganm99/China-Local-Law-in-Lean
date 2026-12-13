import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_4442d830991b_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_4442d830991b_1 (e : Point → Fact) :
    review check_4442d830991b_1 e = .consistent ↔
    e (.aim check_4442d830991b_1.purpose) = .yes ∧ e (.localFacts check_4442d830991b_1.locality) = .yes ∧
    (∀ s ∈ check_4442d830991b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4442d830991b_1.general, e (.general s) = .yes) :=
  consistent_iff check_4442d830991b_1 e
example : tests check_4442d830991b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，促进和引导文明行为，提高公民思想觉悟、道德水准和文明素养，推动社会文明进步，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_aa450d498e0e_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，促进和引导文明行为，提高公民思想觉悟、道德水准和文明素养，推动社会文明进步", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_aa450d498e0e_1 (e : Point → Fact) :
    review check_aa450d498e0e_1 e = .consistent ↔
    e (.aim check_aa450d498e0e_1.purpose) = .yes ∧ e (.localFacts check_aa450d498e0e_1.locality) = .yes ∧
    (∀ s ∈ check_aa450d498e0e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa450d498e0e_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa450d498e0e_1 e
example : tests check_aa450d498e0e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
