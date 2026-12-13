import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护公共秩序和市容环境卫生，提升社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_2ce4053916b3_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护公共秩序和市容环境卫生，提升社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_2ce4053916b3_1 (e : Point → Fact) :
    review check_2ce4053916b3_1 e = .consistent ↔
    e (.aim check_2ce4053916b3_1.purpose) = .yes ∧ e (.localFacts check_2ce4053916b3_1.locality) = .yes ∧
    (∀ s ∈ check_2ce4053916b3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2ce4053916b3_1.general, e (.general s) = .yes) :=
  consistent_iff check_2ce4053916b3_1 e
example : tests check_2ce4053916b3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养，建设文明铜川，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f20c5e627f87_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素养，建设文明铜川", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f20c5e627f87_1 (e : Point → Fact) :
    review check_f20c5e627f87_1 e = .consistent ↔
    e (.aim check_f20c5e627f87_1.purpose) = .yes ∧ e (.localFacts check_f20c5e627f87_1.locality) = .yes ∧
    (∀ s ∈ check_f20c5e627f87_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f20c5e627f87_1.general, e (.general s) = .yes) :=
  consistent_iff check_f20c5e627f87_1 e
example : tests check_f20c5e627f87_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市建设管理，涵养水资源，增强防洪排涝能力，促进城市建设与生态系统和谐发展，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_68bf4bd9a833_1 : Rule :=
  ⟨"推进海绵城市建设，规范海绵城市建设管理，涵养水资源，增强防洪排涝能力，促进城市建设与生态系统和谐发展", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_68bf4bd9a833_1 (e : Point → Fact) :
    review check_68bf4bd9a833_1 e = .consistent ↔
    e (.aim check_68bf4bd9a833_1.purpose) = .yes ∧ e (.localFacts check_68bf4bd9a833_1.locality) = .yes ∧
    (∀ s ∈ check_68bf4bd9a833_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_68bf4bd9a833_1.general, e (.general s) = .yes) :=
  consistent_iff check_68bf4bd9a833_1 e
example : tests check_68bf4bd9a833_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
