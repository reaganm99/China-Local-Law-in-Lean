import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第一条（节选）　为了促进乡村旅游产业高质量可持续发展，有效保护和合理利用乡村旅游资源，推进乡村旅游精品化、品牌化建设，助力乡村全面振兴，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_35e5170346a1_1 : Rule :=
  ⟨"促进乡村旅游产业高质量可持续发展，有效保护和合理利用乡村旅游资源，推进乡村旅游精品化、品牌化建设，助力乡村全面振兴", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_35e5170346a1_1 (e : Point → Fact) :
    review check_35e5170346a1_1 e = .consistent ↔
    e (.aim check_35e5170346a1_1.purpose) = .yes ∧ e (.localFacts check_35e5170346a1_1.locality) = .yes ∧
    (∀ s ∈ check_35e5170346a1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_35e5170346a1_1.general, e (.general s) = .yes) :=
  consistent_iff check_35e5170346a1_1 e
example : tests check_35e5170346a1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第一条（节选）　为了防止餐饮浪费，弘扬中华民族传统美德，践行社会主义核心价值观，推动形成文明健康、勤俭节约、低碳环保的消费方式和生活方式，根据《中华人民共和国反食品浪费法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_771c1fab33d0_1 : Rule :=
  ⟨"防止餐饮浪费，弘扬中华民族传统美德，践行社会主义核心价值观，推动形成文明健康、勤俭节约、低碳环保的消费方式和生活方式", ["中华人民共和国反食品浪费法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_771c1fab33d0_1 (e : Point → Fact) :
    review check_771c1fab33d0_1 e = .consistent ↔
    e (.aim check_771c1fab33d0_1.purpose) = .yes ∧ e (.localFacts check_771c1fab33d0_1.locality) = .yes ∧
    (∀ s ∈ check_771c1fab33d0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_771c1fab33d0_1.general, e (.general s) = .yes) :=
  consistent_iff check_771c1fab33d0_1 e
example : tests check_771c1fab33d0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第一条（节选）　为规范养犬行为，维护公众人身财产安全，维护市容环境和公共秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_811d9e33df94_1 : Rule :=
  ⟨"规范养犬行为，维护公众人身财产安全，维护市容环境和公共秩序", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_811d9e33df94_1 (e : Point → Fact) :
    review check_811d9e33df94_1 e = .consistent ↔
    e (.aim check_811d9e33df94_1.purpose) = .yes ∧ e (.localFacts check_811d9e33df94_1.locality) = .yes ∧
    (∀ s ∈ check_811d9e33df94_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_811d9e33df94_1.general, e (.general s) = .yes) :=
  consistent_iff check_811d9e33df94_1 e
example : tests check_811d9e33df94_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质与城乡文明水平，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_54c40e0d3ebe_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素质与城乡文明水平", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_54c40e0d3ebe_1 (e : Point → Fact) :
    review check_54c40e0d3ebe_1 e = .consistent ↔
    e (.aim check_54c40e0d3ebe_1.purpose) = .yes ∧ e (.localFacts check_54c40e0d3ebe_1.locality) = .yes ∧
    (∀ s ∈ check_54c40e0d3ebe_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_54c40e0d3ebe_1.general, e (.general s) = .yes) :=
  consistent_iff check_54c40e0d3ebe_1 e
example : tests check_54c40e0d3ebe_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
