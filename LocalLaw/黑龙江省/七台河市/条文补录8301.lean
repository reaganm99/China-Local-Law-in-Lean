import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第一条（节选）　为了规范建筑垃圾管理，强化源头治理，促进资源化利用，保护和改善生态环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0404b09ee550_1 : Rule :=
  ⟨"规范建筑垃圾管理，强化源头治理，促进资源化利用，保护和改善生态环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_0404b09ee550_1 (e : Point → Fact) :
    review check_0404b09ee550_1 e = .consistent ↔
    e (.aim check_0404b09ee550_1.purpose) = .yes ∧ e (.localFacts check_0404b09ee550_1.locality) = .yes ∧
    (∀ s ∈ check_0404b09ee550_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0404b09ee550_1.general, e (.general s) = .yes) :=
  consistent_iff check_0404b09ee550_1 e
example : tests check_0404b09ee550_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第一条（节选）　为了促进精神文明和生态文明建设，鼓励和倡导文明、绿色祭祀，防止环境污染，树立文明祭祀新风，根据《中华人民共和国生态环境法典》、《殡葬管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5e45bb5eadd5_1 : Rule :=
  ⟨"促进精神文明和生态文明建设，鼓励和倡导文明、绿色祭祀，防止环境污染，树立文明祭祀新风", ["中华人民共和国生态环境法典", "殡葬管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_5e45bb5eadd5_1 (e : Point → Fact) :
    review check_5e45bb5eadd5_1 e = .consistent ↔
    e (.aim check_5e45bb5eadd5_1.purpose) = .yes ∧ e (.localFacts check_5e45bb5eadd5_1.locality) = .yes ∧
    (∀ s ∈ check_5e45bb5eadd5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5e45bb5eadd5_1.general, e (.general s) = .yes) :=
  consistent_iff check_5e45bb5eadd5_1 e
example : tests check_5e45bb5eadd5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
