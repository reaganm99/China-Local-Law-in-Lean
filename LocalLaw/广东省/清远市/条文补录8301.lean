import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第一条（节选）　为了加强传统村落的保护和利用，保持传统村落风貌，弘扬优秀传统文化，推进美丽乡村建设，促进乡村振兴，根据《中华人民共和国城乡规划法》《中华人民共和国乡村振兴促进法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_67f62a34b363_1 : Rule :=
  ⟨"加强传统村落的保护和利用，保持传统村落风貌，弘扬优秀传统文化，推进美丽乡村建设，促进乡村振兴", ["中华人民共和国城乡规划法", "中华人民共和国乡村振兴促进法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_67f62a34b363_1 (e : Point → Fact) :
    review check_67f62a34b363_1 e = .consistent ↔
    e (.aim check_67f62a34b363_1.purpose) = .yes ∧ e (.localFacts check_67f62a34b363_1.locality) = .yes ∧
    (∀ s ∈ check_67f62a34b363_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_67f62a34b363_1.general, e (.general s) = .yes) :=
  consistent_iff check_67f62a34b363_1 e
example : tests check_67f62a34b363_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，促进文明行为，提升公民文明素养和社会文明程度，根据相关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d5f9d5512713_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，促进文明行为，提升公民文明素养和社会文明程度", [], some "相关法律、法规", "结合本市实际"⟩
theorem rule_d5f9d5512713_1 (e : Point → Fact) :
    review check_d5f9d5512713_1 e = .consistent ↔
    e (.aim check_d5f9d5512713_1.purpose) = .yes ∧ e (.localFacts check_d5f9d5512713_1.locality) = .yes ∧
    (∀ s ∈ check_d5f9d5512713_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d5f9d5512713_1.general, e (.general s) = .yes) :=
  consistent_iff check_d5f9d5512713_1 e
example : tests check_d5f9d5512713_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第一条（节选）　为了破解城乡二元结构，推动城乡融合发展，促进乡村振兴，加强本市村庄规划和建设管理活动，建设生态宜居的美丽乡村，根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_410b59294965_1 : Rule :=
  ⟨"破解城乡二元结构，推动城乡融合发展，促进乡村振兴，加强本市村庄规划和建设管理活动，建设生态宜居的美丽乡村", ["中华人民共和国城乡规划法", "中华人民共和国土地管理法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_410b59294965_1 (e : Point → Fact) :
    review check_410b59294965_1 e = .consistent ↔
    e (.aim check_410b59294965_1.purpose) = .yes ∧ e (.localFacts check_410b59294965_1.locality) = .yes ∧
    (∀ s ∈ check_410b59294965_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_410b59294965_1.general, e (.general s) = .yes) :=
  consistent_iff check_410b59294965_1 e
example : tests check_410b59294965_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
