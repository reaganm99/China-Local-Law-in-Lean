import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第一条（节选）　为了加快信息化发展，提高信息化水平，规范信息化行为，保障信息安全，促进经济发展和社会进步，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_5116096802ad_1 : Rule :=
  ⟨"加快信息化发展，提高信息化水平，规范信息化行为，保障信息安全，促进经济发展和社会进步", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_5116096802ad_1 (e : Point → Fact) :
    review check_5116096802ad_1 e = .consistent ↔
    e (.aim check_5116096802ad_1.purpose) = .yes ∧ e (.localFacts check_5116096802ad_1.locality) = .yes ∧
    (∀ s ∈ check_5116096802ad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5116096802ad_1.general, e (.general s) = .yes) :=
  consistent_iff check_5116096802ad_1 e
example : tests check_5116096802ad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第一条（节选）　为了提高标准化工作水平，提升产品和服务质量，促进科学进步和技术创新，以高标准推动我省经济社会高质量转型发展，根据《中华人民共和国标准化法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_53ed42c2849c_1 : Rule :=
  ⟨"提高标准化工作水平，提升产品和服务质量，促进科学进步和技术创新，以高标准推动我省经济社会高质量转型发展", ["中华人民共和国标准化法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_53ed42c2849c_1 (e : Point → Fact) :
    review check_53ed42c2849c_1 e = .consistent ↔
    e (.aim check_53ed42c2849c_1.purpose) = .yes ∧ e (.localFacts check_53ed42c2849c_1.locality) = .yes ∧
    (∀ s ∈ check_53ed42c2849c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_53ed42c2849c_1.general, e (.general s) = .yes) :=
  consistent_iff check_53ed42c2849c_1 e
example : tests check_53ed42c2849c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《山西省红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c
原文节选
第一条（节选）　为了加强对红色文化遗址的保护，促进红色文化遗址的合理利用，开展爱国主义和革命传统教育，弘扬红色文化，传承红色基因，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_22c37e5f6dd7_1 : Rule :=
  ⟨"加强对红色文化遗址的保护，促进红色文化遗址的合理利用，开展爱国主义和革命传统教育，弘扬红色文化，传承红色基因，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_22c37e5f6dd7_1 (e : Point → Fact) :
    review check_22c37e5f6dd7_1 e = .consistent ↔
    e (.aim check_22c37e5f6dd7_1.purpose) = .yes ∧ e (.localFacts check_22c37e5f6dd7_1.locality) = .yes ∧
    (∀ s ∈ check_22c37e5f6dd7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_22c37e5f6dd7_1.general, e (.general s) = .yes) :=
  consistent_iff check_22c37e5f6dd7_1 e
example : tests check_22c37e5f6dd7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
