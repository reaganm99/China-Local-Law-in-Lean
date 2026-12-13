import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，弘扬苏区精神，传承客家优秀传统文化，提升公民文明素养和社会文明程度，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_33f646c2e048_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，弘扬苏区精神，传承客家优秀传统文化，提升公民文明素养和社会文明程度", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_33f646c2e048_1 (e : Point → Fact) :
    review check_33f646c2e048_1 e = .consistent ↔
    e (.aim check_33f646c2e048_1.purpose) = .yes ∧ e (.localFacts check_33f646c2e048_1.locality) = .yes ∧
    (∀ s ∈ check_33f646c2e048_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_33f646c2e048_1.general, e (.general s) = .yes) :=
  consistent_iff check_33f646c2e048_1 e
example : tests check_33f646c2e048_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文节选
第一条（节选）　为了规范河道采砂行为，根据《中华人民共和国水法》《中华人民共和国河道管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_bb723ed03acb_1 : Rule :=
  ⟨"规范河道采砂行为", ["中华人民共和国水法", "中华人民共和国河道管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_bb723ed03acb_1 (e : Point → Fact) :
    review check_bb723ed03acb_1 e = .consistent ↔
    e (.aim check_bb723ed03acb_1.purpose) = .yes ∧ e (.localFacts check_bb723ed03acb_1.locality) = .yes ∧
    (∀ s ∈ check_bb723ed03acb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bb723ed03acb_1.general, e (.general s) = .yes) :=
  consistent_iff check_bb723ed03acb_1 e
example : tests check_bb723ed03acb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第一条（节选）　为了促进青少年增强体质、锤炼意志，培养爱国主义、集体主义精神，弘扬足球之乡优秀传统，推动梅州建设全国足球发展重点城市，根据《中华人民共和国体育法》《学校体育工作条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3a98f472df22_1 : Rule :=
  ⟨"促进青少年增强体质、锤炼意志，培养爱国主义、集体主义精神，弘扬足球之乡优秀传统，推动梅州建设全国足球发展重点城市", ["中华人民共和国体育法", "学校体育工作条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_3a98f472df22_1 (e : Point → Fact) :
    review check_3a98f472df22_1 e = .consistent ↔
    e (.aim check_3a98f472df22_1.purpose) = .yes ∧ e (.localFacts check_3a98f472df22_1.locality) = .yes ∧
    (∀ s ∈ check_3a98f472df22_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a98f472df22_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a98f472df22_1 e
example : tests check_3a98f472df22_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
