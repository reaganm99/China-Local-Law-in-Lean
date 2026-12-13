import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第一条（节选）　为了保护古黄河、马陵河、西民便河水环境，防治水污染，为城乡居民提供生态宜居的生活环境，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5dc8c9ed18b2_1 : Rule :=
  ⟨"保护古黄河、马陵河、西民便河水环境，防治水污染，为城乡居民提供生态宜居的生活环境", ["中华人民共和国生态环境法典", "中华人民共和国水法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_5dc8c9ed18b2_1 (e : Point → Fact) :
    review check_5dc8c9ed18b2_1 e = .consistent ↔
    e (.aim check_5dc8c9ed18b2_1.purpose) = .yes ∧ e (.localFacts check_5dc8c9ed18b2_1.locality) = .yes ∧
    (∀ s ∈ check_5dc8c9ed18b2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5dc8c9ed18b2_1.general, e (.general s) = .yes) :=
  consistent_iff check_5dc8c9ed18b2_1 e
example : tests check_5dc8c9ed18b2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和规范城乡居民的行为，提升社会文明程度和公民文明素养，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8c9cd573149f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范城乡居民的行为，提升社会文明程度和公民文明素养", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8c9cd573149f_1 (e : Point → Fact) :
    review check_8c9cd573149f_1 e = .consistent ↔
    e (.aim check_8c9cd573149f_1.purpose) = .yes ∧ e (.localFacts check_8c9cd573149f_1.locality) = .yes ∧
    (∀ s ∈ check_8c9cd573149f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8c9cd573149f_1.general, e (.general s) = .yes) :=
  consistent_iff check_8c9cd573149f_1 e
example : tests check_8c9cd573149f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第一条（节选）　为了推进海绵城市建设，涵养城市水资源，增强城市防涝能力，提升城市生态系统功能，有效改善人居环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2e2b94654fd9_1 : Rule :=
  ⟨"推进海绵城市建设，涵养城市水资源，增强城市防涝能力，提升城市生态系统功能，有效改善人居环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_2e2b94654fd9_1 (e : Point → Fact) :
    review check_2e2b94654fd9_1 e = .consistent ↔
    e (.aim check_2e2b94654fd9_1.purpose) = .yes ∧ e (.localFacts check_2e2b94654fd9_1.locality) = .yes ∧
    (∀ s ∈ check_2e2b94654fd9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2e2b94654fd9_1.general, e (.general s) = .yes) :=
  consistent_iff check_2e2b94654fd9_1 e
example : tests check_2e2b94654fd9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
