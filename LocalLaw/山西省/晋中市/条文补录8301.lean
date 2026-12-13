import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护社会公共秩序，改善城乡环境卫生，保障公众健康和人身安全，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f11c667e11e8_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护社会公共秩序，改善城乡环境卫生，保障公众健康和人身安全", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f11c667e11e8_1 (e : Point → Fact) :
    review check_f11c667e11e8_1 e = .consistent ↔
    e (.aim check_f11c667e11e8_1.purpose) = .yes ∧ e (.localFacts check_f11c667e11e8_1.locality) = .yes ∧
    (∀ s ∈ check_f11c667e11e8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f11c667e11e8_1.general, e (.general s) = .yes) :=
  consistent_iff check_f11c667e11e8_1 e
example : tests check_f11c667e11e8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第一条（节选）　为了加强农村自建房屋质量管理,保护人民生命和财产安全，根据《中华人民共和国乡村振兴促进法》《中华人民共和国城乡规划法》《村庄和集镇规划建设管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_866070201625_1 : Rule :=
  ⟨"加强农村自建房屋质量管理,保护人民生命和财产安全", ["中华人民共和国乡村振兴促进法", "中华人民共和国城乡规划法", "村庄和集镇规划建设管理条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_866070201625_1 (e : Point → Fact) :
    review check_866070201625_1 e = .consistent ↔
    e (.aim check_866070201625_1.purpose) = .yes ∧ e (.localFacts check_866070201625_1.locality) = .yes ∧
    (∀ s ∈ check_866070201625_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_866070201625_1.general, e (.general s) = .yes) :=
  consistent_iff check_866070201625_1 e
example : tests check_866070201625_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第一条（节选）　为了加强城市集中供热管理，规范供热用热行为，维护用户和供热企业的合法权益，保障安全稳定供热，推动节能降耗，促进城市供热事业健康发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_68e3f826fcbd_1 : Rule :=
  ⟨"加强城市集中供热管理，规范供热用热行为，维护用户和供热企业的合法权益，保障安全稳定供热，推动节能降耗，促进城市供热事业健康发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_68e3f826fcbd_1 (e : Point → Fact) :
    review check_68e3f826fcbd_1 e = .consistent ↔
    e (.aim check_68e3f826fcbd_1.purpose) = .yes ∧ e (.localFacts check_68e3f826fcbd_1.locality) = .yes ∧
    (∀ s ∈ check_68e3f826fcbd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_68e3f826fcbd_1.general, e (.general s) = .yes) :=
  consistent_iff check_68e3f826fcbd_1 e
example : tests check_68e3f826fcbd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第一条（节选）　为了加强左权县红色文化遗址保护和利用，开展爱国主义教育，弘扬红色文化，传承红色基因，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》、《中华人民共和国英雄烈士保护法》、《山西省红色文化遗址保护利用条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_833689853cc3_1 : Rule :=
  ⟨"加强左权县红色文化遗址保护和利用，开展爱国主义教育，弘扬红色文化，传承红色基因，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法", "山西省红色文化遗址保护利用条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_833689853cc3_1 (e : Point → Fact) :
    review check_833689853cc3_1 e = .consistent ↔
    e (.aim check_833689853cc3_1.purpose) = .yes ∧ e (.localFacts check_833689853cc3_1.locality) = .yes ∧
    (∀ s ∈ check_833689853cc3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_833689853cc3_1.general, e (.general s) = .yes) :=
  consistent_iff check_833689853cc3_1 e
example : tests check_833689853cc3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《晋中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c
原文节选
第一条（节选）　为了引导和促进公民文明行为，提升公民文明素质和社会文明程度，培育和践行社会主义核心价值观，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_57b87593fd10_1 : Rule :=
  ⟨"引导和促进公民文明行为，提升公民文明素质和社会文明程度，培育和践行社会主义核心价值观", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_57b87593fd10_1 (e : Point → Fact) :
    review check_57b87593fd10_1 e = .consistent ↔
    e (.aim check_57b87593fd10_1.purpose) = .yes ∧ e (.localFacts check_57b87593fd10_1.locality) = .yes ∧
    (∀ s ∈ check_57b87593fd10_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_57b87593fd10_1.general, e (.general s) = .yes) :=
  consistent_iff check_57b87593fd10_1 e
example : tests check_57b87593fd10_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
