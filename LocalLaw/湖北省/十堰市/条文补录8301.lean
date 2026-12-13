import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第一条（节选）　为了规范户外广告和招牌设置管理，根据《中华人民共和国广告法》、《中华人民共和国城乡规划法》、《城市市容和环境卫生管理条例》、《湖北省城市市容和环境卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cc817380cd62_1 : Rule :=
  ⟨"规范户外广告和招牌设置管理", ["中华人民共和国广告法", "中华人民共和国城乡规划法", "城市市容和环境卫生管理条例", "湖北省城市市容和环境卫生管理条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_cc817380cd62_1 (e : Point → Fact) :
    review check_cc817380cd62_1 e = .consistent ↔
    e (.aim check_cc817380cd62_1.purpose) = .yes ∧ e (.localFacts check_cc817380cd62_1.locality) = .yes ∧
    (∀ s ∈ check_cc817380cd62_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cc817380cd62_1.general, e (.general s) = .yes) :=
  consistent_iff check_cc817380cd62_1 e
example : tests check_cc817380cd62_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和引导公民行为，提高公民文明素质和社会文明水平，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5a029a726531_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和引导公民行为，提高公民文明素质和社会文明水平", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_5a029a726531_1 (e : Point → Fact) :
    review check_5a029a726531_1 e = .consistent ↔
    e (.aim check_5a029a726531_1.purpose) = .yes ∧ e (.localFacts check_5a029a726531_1.locality) = .yes ∧
    (∀ s ∈ check_5a029a726531_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5a029a726531_1.general, e (.general s) = .yes) :=
  consistent_iff check_5a029a726531_1 e
example : tests check_5a029a726531_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
