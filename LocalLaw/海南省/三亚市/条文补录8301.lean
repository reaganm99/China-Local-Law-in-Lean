import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《三亚市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养和社会文明程度，建设海南自由贸易港社会治理标杆城市，根据《海南省文明行为促进条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0dba877a5a9f_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养和社会文明程度，建设海南自由贸易港社会治理标杆城市", ["海南省文明行为促进条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_0dba877a5a9f_1 (e : Point → Fact) :
    review check_0dba877a5a9f_1 e = .consistent ↔
    e (.aim check_0dba877a5a9f_1.purpose) = .yes ∧ e (.localFacts check_0dba877a5a9f_1.locality) = .yes ∧
    (∀ s ∈ check_0dba877a5a9f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0dba877a5a9f_1.general, e (.general s) = .yes) :=
  consistent_iff check_0dba877a5a9f_1 e
example : tests check_0dba877a5a9f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第一条（节选）　为了加强白鹭公园的保护和管理，美化城市，创造良好的公众游憩环境，根据《中华人民共和国城乡规划法》、《海南省城镇园林绿化条例》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_0ceddbb4cf84_1 : Rule :=
  ⟨"加强白鹭公园的保护和管理，美化城市，创造良好的公众游憩环境", ["中华人民共和国城乡规划法", "海南省城镇园林绿化条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_0ceddbb4cf84_1 (e : Point → Fact) :
    review check_0ceddbb4cf84_1 e = .consistent ↔
    e (.aim check_0ceddbb4cf84_1.purpose) = .yes ∧ e (.localFacts check_0ceddbb4cf84_1.locality) = .yes ∧
    (∀ s ∈ check_0ceddbb4cf84_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0ceddbb4cf84_1.general, e (.general s) = .yes) :=
  consistent_iff check_0ceddbb4cf84_1 e
example : tests check_0ceddbb4cf84_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
