import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《遂宁市城区机动车公共停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b31f8f8a7536
原文节选
第一条（节选）　为了加强机动车公共停车场管理，规范停车秩序，强化城市道路通行，促进城市交通协调发展，根据《中华人民共和国道路交通安全法》、《中华人民共和国城乡规划法》和《城市道路管理条例》等法律法规，结合遂宁市实际，制定本条例。
制定目的与混合依据核对
-/
def check_fe72df39421f_1 : Rule :=
  ⟨"加强机动车公共停车场管理，规范停车秩序，强化城市道路通行，促进城市交通协调发展", ["中华人民共和国道路交通安全法", "中华人民共和国城乡规划法", "城市道路管理条例"], some "等法律法规", "结合遂宁市实际"⟩
theorem rule_fe72df39421f_1 (e : Point → Fact) :
    review check_fe72df39421f_1 e = .consistent ↔
    e (.aim check_fe72df39421f_1.purpose) = .yes ∧ e (.localFacts check_fe72df39421f_1.locality) = .yes ∧
    (∀ s ∈ check_fe72df39421f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe72df39421f_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe72df39421f_1 e
example : tests check_fe72df39421f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《遂宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，规范和促进文明行为，提升公民文明素质和社会文明程度，根据有关法律法规，结合遂宁市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5414b83900be_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，规范和促进文明行为，提升公民文明素质和社会文明程度", [], some "有关法律法规", "结合遂宁市实际"⟩
theorem rule_5414b83900be_1 (e : Point → Fact) :
    review check_5414b83900be_1 e = .consistent ↔
    e (.aim check_5414b83900be_1.purpose) = .yes ∧ e (.localFacts check_5414b83900be_1.locality) = .yes ∧
    (∀ s ∈ check_5414b83900be_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5414b83900be_1.general, e (.general s) = .yes) :=
  consistent_iff check_5414b83900be_1 e
example : tests check_5414b83900be_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
