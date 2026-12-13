import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第一条（节选）　为了践行绿水青山就是金山银山理念，推进和保障林长制的实施，加强森林资源保护发展，促进生态文明建设，根据《中华人民共和国森林法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_76674ea6bbe2_1 : Rule :=
  ⟨"践行绿水青山就是金山银山理念，推进和保障林长制的实施，加强森林资源保护发展，促进生态文明建设", ["中华人民共和国森林法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_76674ea6bbe2_1 (e : Point → Fact) :
    review check_76674ea6bbe2_1 e = .consistent ↔
    e (.aim check_76674ea6bbe2_1.purpose) = .yes ∧ e (.localFacts check_76674ea6bbe2_1.locality) = .yes ∧
    (∀ s ∈ check_76674ea6bbe2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_76674ea6bbe2_1.general, e (.general s) = .yes) :=
  consistent_iff check_76674ea6bbe2_1 e
example : tests check_76674ea6bbe2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第一条（节选）　为了推进海绵城市建设，保护和改善城市水生态，涵养水资源，增强城市防涝能力，提升城市生态系统功能，促进人与自然和谐共生，根据《中华人民共和国城乡规划法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3b8c7ecd69cf_1 : Rule :=
  ⟨"推进海绵城市建设，保护和改善城市水生态，涵养水资源，增强城市防涝能力，提升城市生态系统功能，促进人与自然和谐共生", ["中华人民共和国城乡规划法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_3b8c7ecd69cf_1 (e : Point → Fact) :
    review check_3b8c7ecd69cf_1 e = .consistent ↔
    e (.aim check_3b8c7ecd69cf_1.purpose) = .yes ∧ e (.localFacts check_3b8c7ecd69cf_1.locality) = .yes ∧
    (∀ s ∈ check_3b8c7ecd69cf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3b8c7ecd69cf_1.general, e (.general s) = .yes) :=
  consistent_iff check_3b8c7ecd69cf_1 e
example : tests check_3b8c7ecd69cf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第一条（节选）　为了加强红色文化遗存的保护，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育，根据《中华人民共和国文物保护法》《福建省文物保护管理条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_099bab24fe28_1 : Rule :=
  ⟨"加强红色文化遗存的保护，传承红色基因，弘扬红色文化，进行爱国主义和革命传统教育", ["中华人民共和国文物保护法", "福建省文物保护管理条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_099bab24fe28_1 (e : Point → Fact) :
    review check_099bab24fe28_1 e = .consistent ↔
    e (.aim check_099bab24fe28_1.purpose) = .yes ∧ e (.localFacts check_099bab24fe28_1.locality) = .yes ∧
    (∀ s ∈ check_099bab24fe28_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_099bab24fe28_1.general, e (.general s) = .yes) :=
  consistent_iff check_099bab24fe28_1 e
example : tests check_099bab24fe28_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
