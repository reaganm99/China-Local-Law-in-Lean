import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身财产安全，维护市容环境卫生和社会公共秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_aa6199ec458d_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身财产安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_aa6199ec458d_1 (e : Point → Fact) :
    review check_aa6199ec458d_1 e = .consistent ↔
    e (.aim check_aa6199ec458d_1.purpose) = .yes ∧ e (.localFacts check_aa6199ec458d_1.locality) = .yes ∧
    (∀ s ∈ check_aa6199ec458d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa6199ec458d_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa6199ec458d_1 e
example : tests check_aa6199ec458d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第一条（节选）　为了健全养老服务体系，规范养老服务行为，促进养老服务业健康发展，保障老年人权益，根据《中华人民共和国老年人权益保障法》、《内蒙古自治区老年人权益保障条例》、《内蒙古自治区养老服务条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9f28d338bd12_1 : Rule :=
  ⟨"健全养老服务体系，规范养老服务行为，促进养老服务业健康发展，保障老年人权益", ["中华人民共和国老年人权益保障法", "内蒙古自治区老年人权益保障条例", "内蒙古自治区养老服务条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_9f28d338bd12_1 (e : Point → Fact) :
    review check_9f28d338bd12_1 e = .consistent ↔
    e (.aim check_9f28d338bd12_1.purpose) = .yes ∧ e (.localFacts check_9f28d338bd12_1.locality) = .yes ∧
    (∀ s ∈ check_9f28d338bd12_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9f28d338bd12_1.general, e (.general s) = .yes) :=
  consistent_iff check_9f28d338bd12_1 e
example : tests check_9f28d338bd12_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，推进城乡文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_23258f84f155_1 : Rule :=
  ⟨"引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和社会文明水平，推进城乡文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_23258f84f155_1 (e : Point → Fact) :
    review check_23258f84f155_1 e = .consistent ↔
    e (.aim check_23258f84f155_1.purpose) = .yes ∧ e (.localFacts check_23258f84f155_1.locality) = .yes ∧
    (∀ s ∈ check_23258f84f155_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_23258f84f155_1.general, e (.general s) = .yes) :=
  consistent_iff check_23258f84f155_1 e
example : tests check_23258f84f155_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第一条（节选）　为了促进智能网联汽车产业高质量发展，推动创新应用，强化安全保障，加快培育汽车产业领域新质生产力，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f34818534d4b_1 : Rule :=
  ⟨"促进智能网联汽车产业高质量发展，推动创新应用，强化安全保障，加快培育汽车产业领域新质生产力", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f34818534d4b_1 (e : Point → Fact) :
    review check_f34818534d4b_1 e = .consistent ↔
    e (.aim check_f34818534d4b_1.purpose) = .yes ∧ e (.localFacts check_f34818534d4b_1.locality) = .yes ∧
    (∀ s ∈ check_f34818534d4b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f34818534d4b_1.general, e (.general s) = .yes) :=
  consistent_iff check_f34818534d4b_1 e
example : tests check_f34818534d4b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市管理，涵养城市水资源，增强城市防涝能力，提升城市生态系统功能，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3c3d3079b2da_1 : Rule :=
  ⟨"推进海绵城市建设，规范海绵城市管理，涵养城市水资源，增强城市防涝能力，提升城市生态系统功能", ["中华人民共和国城乡规划法", "中华人民共和国建筑法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_3c3d3079b2da_1 (e : Point → Fact) :
    review check_3c3d3079b2da_1 e = .consistent ↔
    e (.aim check_3c3d3079b2da_1.purpose) = .yes ∧ e (.localFacts check_3c3d3079b2da_1.locality) = .yes ∧
    (∀ s ∈ check_3c3d3079b2da_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3c3d3079b2da_1.general, e (.general s) = .yes) :=
  consistent_iff check_3c3d3079b2da_1 e
example : tests check_3c3d3079b2da_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
