import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第一条（节选）　为了加强本市历史文化街区的保护、管理和利用，保持和延续其传统格局和历史风貌，继承优秀历史文化遗产，促进城市建设、文化建设与经济建设协调发展，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c2d1111a3d47_1 : Rule :=
  ⟨"加强本市历史文化街区的保护、管理和利用，保持和延续其传统格局和历史风貌，继承优秀历史文化遗产，促进城市建设、文化建设与经济建设协调发展", ["中华人民共和国文物保护法", "历史文化名城名镇名村保护条例"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_c2d1111a3d47_1 (e : Point → Fact) :
    review check_c2d1111a3d47_1 e = .consistent ↔
    e (.aim check_c2d1111a3d47_1.purpose) = .yes ∧ e (.localFacts check_c2d1111a3d47_1.locality) = .yes ∧
    (∀ s ∈ check_c2d1111a3d47_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c2d1111a3d47_1.general, e (.general s) = .yes) :=
  consistent_iff check_c2d1111a3d47_1 e
example : tests check_c2d1111a3d47_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，促进城市文明和社会和谐，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_ac45902f3a66_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，促进城市文明和社会和谐", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ac45902f3a66_1 (e : Point → Fact) :
    review check_ac45902f3a66_1 e = .consistent ↔
    e (.aim check_ac45902f3a66_1.purpose) = .yes ∧ e (.localFacts check_ac45902f3a66_1.locality) = .yes ∧
    (∀ s ∈ check_ac45902f3a66_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac45902f3a66_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac45902f3a66_1 e
example : tests check_ac45902f3a66_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
