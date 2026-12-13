import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第一条（节选）　为了加强城市生活垃圾分类管理，改善城市人居环境，打造世界文化旅游名城，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8aaffd0a314c_1 : Rule :=
  ⟨"加强城市生活垃圾分类管理，改善城市人居环境，打造世界文化旅游名城，推进生态文明建设，促进经济社会可持续发展", ["中华人民共和国固体废物污染环境防治法", "城市市容和环境卫生管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_8aaffd0a314c_1 (e : Point → Fact) :
    review check_8aaffd0a314c_1 e = .consistent ↔
    e (.aim check_8aaffd0a314c_1.purpose) = .yes ∧ e (.localFacts check_8aaffd0a314c_1.locality) = .yes ∧
    (∀ s ∈ check_8aaffd0a314c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8aaffd0a314c_1.general, e (.general s) = .yes) :=
  consistent_iff check_8aaffd0a314c_1 e
example : tests check_8aaffd0a314c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和社会文明水平，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7e89b130f6b0_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质和社会文明水平", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_7e89b130f6b0_1 (e : Point → Fact) :
    review check_7e89b130f6b0_1 e = .consistent ↔
    e (.aim check_7e89b130f6b0_1.purpose) = .yes ∧ e (.localFacts check_7e89b130f6b0_1.locality) = .yes ∧
    (∀ s ∈ check_7e89b130f6b0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7e89b130f6b0_1.general, e (.general s) = .yes) :=
  consistent_iff check_7e89b130f6b0_1 e
example : tests check_7e89b130f6b0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
