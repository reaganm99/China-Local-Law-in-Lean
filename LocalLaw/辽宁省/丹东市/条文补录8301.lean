import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第一条（节选）　为了推动停车设施发展，规范机动车停放行为，改善机动车停放秩序，满足市场主体和人民群众的合理停车需求，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_29cafb5215a4_1 : Rule :=
  ⟨"推动停车设施发展，规范机动车停放行为，改善机动车停放秩序，满足市场主体和人民群众的合理停车需求", ["中华人民共和国道路交通安全法", "中华人民共和国城乡规划法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_29cafb5215a4_1 (e : Point → Fact) :
    review check_29cafb5215a4_1 e = .consistent ↔
    e (.aim check_29cafb5215a4_1.purpose) = .yes ∧ e (.localFacts check_29cafb5215a4_1.locality) = .yes ∧
    (∀ s ∈ check_29cafb5215a4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_29cafb5215a4_1.general, e (.general s) = .yes) :=
  consistent_iff check_29cafb5215a4_1 e
example : tests check_29cafb5215a4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第一条（节选）　为了加强气象灾害防御，强化气候资源保护和合理开发利用，根据《中华人民共和国气象法》《中华人民共和国可再生能源法》《气象灾害防御条例》《辽宁省气象灾害防御条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a57559c58517_1 : Rule :=
  ⟨"加强气象灾害防御，强化气候资源保护和合理开发利用", ["中华人民共和国气象法", "中华人民共和国可再生能源法", "气象灾害防御条例", "辽宁省气象灾害防御条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_a57559c58517_1 (e : Point → Fact) :
    review check_a57559c58517_1 e = .consistent ↔
    e (.aim check_a57559c58517_1.purpose) = .yes ∧ e (.localFacts check_a57559c58517_1.locality) = .yes ∧
    (∀ s ∈ check_a57559c58517_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a57559c58517_1.general, e (.general s) = .yes) :=
  consistent_iff check_a57559c58517_1 e
example : tests check_a57559c58517_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第一条（节选）　为了加强红色资源的保护利用，进行爱国主义和革命传统教育，弘扬红色文化，传承红色基因，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《历史文化名城名镇名村保护条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c4f8dae6f95c_1 : Rule :=
  ⟨"加强红色资源的保护利用，进行爱国主义和革命传统教育，弘扬红色文化，传承红色基因，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法", "历史文化名城名镇名村保护条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c4f8dae6f95c_1 (e : Point → Fact) :
    review check_c4f8dae6f95c_1 e = .consistent ↔
    e (.aim check_c4f8dae6f95c_1.purpose) = .yes ∧ e (.localFacts check_c4f8dae6f95c_1.locality) = .yes ∧
    (∀ s ∈ check_c4f8dae6f95c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c4f8dae6f95c_1.general, e (.general s) = .yes) :=
  consistent_iff check_c4f8dae6f95c_1 e
example : tests check_c4f8dae6f95c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
