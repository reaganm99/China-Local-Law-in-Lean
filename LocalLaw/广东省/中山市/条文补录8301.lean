import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第一条（节选）　为了牢固确立人才引领发展的战略地位，积极参与粤港澳大湾区高水平人才高地建设，全方位培养引进用好人才，激发人才创新创造创业活力，推进新时代人才强市建设，为本市经济社会高质量发展提供人才支撑，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cc1e4a14e134_1 : Rule :=
  ⟨"牢固确立人才引领发展的战略地位，积极参与粤港澳大湾区高水平人才高地建设，全方位培养引进用好人才，激发人才创新创造创业活力，推进新时代人才强市建设，为本市经济社会高质量发展提供人才支撑", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_cc1e4a14e134_1 (e : Point → Fact) :
    review check_cc1e4a14e134_1 e = .consistent ↔
    e (.aim check_cc1e4a14e134_1.purpose) = .yes ∧ e (.localFacts check_cc1e4a14e134_1.locality) = .yes ∧
    (∀ s ∈ check_cc1e4a14e134_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cc1e4a14e134_1.general, e (.general s) = .yes) :=
  consistent_iff check_cc1e4a14e134_1 e
example : tests check_cc1e4a14e134_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，巩固全国文明城市的建设成果，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_26b1e29f03cf_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，巩固全国文明城市的建设成果", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_26b1e29f03cf_1 (e : Point → Fact) :
    review check_26b1e29f03cf_1 e = .consistent ↔
    e (.aim check_26b1e29f03cf_1.purpose) = .yes ∧ e (.localFacts check_26b1e29f03cf_1.locality) = .yes ∧
    (∀ s ∈ check_26b1e29f03cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_26b1e29f03cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_26b1e29f03cf_1 e
example : tests check_26b1e29f03cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
