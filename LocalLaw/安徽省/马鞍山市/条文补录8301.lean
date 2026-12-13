import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第一条（节选）　为了促进乡村旅游高质量发展，助力乡村振兴，根据《中华人民共和国乡村振兴促进法》《中华人民共和国旅游法》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d7957285c5c0_1 : Rule :=
  ⟨"促进乡村旅游高质量发展，助力乡村振兴", ["中华人民共和国乡村振兴促进法", "中华人民共和国旅游法"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_d7957285c5c0_1 (e : Point → Fact) :
    review check_d7957285c5c0_1 e = .consistent ↔
    e (.aim check_d7957285c5c0_1.purpose) = .yes ∧ e (.localFacts check_d7957285c5c0_1.locality) = .yes ∧
    (∀ s ∈ check_d7957285c5c0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d7957285c5c0_1.general, e (.general s) = .yes) :=
  consistent_iff check_d7957285c5c0_1 e
example : tests check_d7957285c5c0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_816d71ce1a18_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民身体健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_816d71ce1a18_1 (e : Point → Fact) :
    review check_816d71ce1a18_1 e = .consistent ↔
    e (.aim check_816d71ce1a18_1.purpose) = .yes ∧ e (.localFacts check_816d71ce1a18_1.locality) = .yes ∧
    (∀ s ∈ check_816d71ce1a18_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_816d71ce1a18_1.general, e (.general s) = .yes) :=
  consistent_iff check_816d71ce1a18_1 e
example : tests check_816d71ce1a18_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提高公民文明素质，提升社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7a374cbff06e_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提高公民文明素质，提升社会文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_7a374cbff06e_1 (e : Point → Fact) :
    review check_7a374cbff06e_1 e = .consistent ↔
    e (.aim check_7a374cbff06e_1.purpose) = .yes ∧ e (.localFacts check_7a374cbff06e_1.locality) = .yes ∧
    (∀ s ∈ check_7a374cbff06e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7a374cbff06e_1.general, e (.general s) = .yes) :=
  consistent_iff check_7a374cbff06e_1 e
example : tests check_7a374cbff06e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第一条（节选）　为了加强文物保护，促进科学研究和合理利用，进行爱国主义和革命传统教育，传承和弘扬优秀历史文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》和有关法律、行政法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ca0e308ea003_1 : Rule :=
  ⟨"加强文物保护，促进科学研究和合理利用，进行爱国主义和革命传统教育，传承和弘扬优秀历史文化", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例"], some "和有关法律、行政法规", "结合本市实际"⟩
theorem rule_ca0e308ea003_1 (e : Point → Fact) :
    review check_ca0e308ea003_1 e = .consistent ↔
    e (.aim check_ca0e308ea003_1.purpose) = .yes ∧ e (.localFacts check_ca0e308ea003_1.locality) = .yes ∧
    (∀ s ∈ check_ca0e308ea003_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ca0e308ea003_1.general, e (.general s) = .yes) :=
  consistent_iff check_ca0e308ea003_1 e
example : tests check_ca0e308ea003_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
