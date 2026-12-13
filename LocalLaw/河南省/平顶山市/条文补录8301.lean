import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《平顶山市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544
原文节选
第一条（节选）　为了优先发展城市公共交通，规范城市公共汽车客运秩序，维护乘客、经营者以及从业人员的合法权益，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_010104d99d63_1 : Rule :=
  ⟨"优先发展城市公共交通，规范城市公共汽车客运秩序，维护乘客、经营者以及从业人员的合法权益", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_010104d99d63_1 (e : Point → Fact) :
    review check_010104d99d63_1 e = .consistent ↔
    e (.aim check_010104d99d63_1.purpose) = .yes ∧ e (.localFacts check_010104d99d63_1.locality) = .yes ∧
    (∀ s ∈ check_010104d99d63_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_010104d99d63_1.general, e (.general s) = .yes) :=
  consistent_iff check_010104d99d63_1 e
example : tests check_010104d99d63_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第一条（节选）　为了弘扬、培育和践行社会主义核心价值观，引导和促进文明行为，提高社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_050614f793e3_1 : Rule :=
  ⟨"弘扬、培育和践行社会主义核心价值观，引导和促进文明行为，提高社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_050614f793e3_1 (e : Point → Fact) :
    review check_050614f793e3_1 e = .consistent ↔
    e (.aim check_050614f793e3_1.purpose) = .yes ∧ e (.localFacts check_050614f793e3_1.locality) = .yes ∧
    (∀ s ∈ check_050614f793e3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_050614f793e3_1.general, e (.general s) = .yes) :=
  consistent_iff check_050614f793e3_1 e
example : tests check_050614f793e3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
