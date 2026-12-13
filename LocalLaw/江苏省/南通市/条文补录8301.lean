import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第一条（节选）　为了促进全域旅游高质量发展，满足人民群众多样化、多层次的旅游需求，打造全国知名的江海特色旅游目的地，建设旅游强市，根据《中华人民共和国旅游法》、《江苏省旅游条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b5ae21e98051_1 : Rule :=
  ⟨"促进全域旅游高质量发展，满足人民群众多样化、多层次的旅游需求，打造全国知名的江海特色旅游目的地，建设旅游强市", ["中华人民共和国旅游法", "江苏省旅游条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_b5ae21e98051_1 (e : Point → Fact) :
    review check_b5ae21e98051_1 e = .consistent ↔
    e (.aim check_b5ae21e98051_1.purpose) = .yes ∧ e (.localFacts check_b5ae21e98051_1.locality) = .yes ∧
    (∀ s ∈ check_b5ae21e98051_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b5ae21e98051_1.general, e (.general s) = .yes) :=
  consistent_iff check_b5ae21e98051_1 e
example : tests check_b5ae21e98051_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第一条（节选）　为了积极应对人口老龄化，健全养老服务体系，规范养老服务行为，增进老年人福祉，促进养老服务高质量发展，根据《中华人民共和国老年人权益保障法》、《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0b0128ef2a8e_1 : Rule :=
  ⟨"积极应对人口老龄化，健全养老服务体系，规范养老服务行为，增进老年人福祉，促进养老服务高质量发展", ["中华人民共和国老年人权益保障法", "江苏省养老服务条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0b0128ef2a8e_1 (e : Point → Fact) :
    review check_0b0128ef2a8e_1 e = .consistent ↔
    e (.aim check_0b0128ef2a8e_1.purpose) = .yes ∧ e (.localFacts check_0b0128ef2a8e_1.locality) = .yes ∧
    (∀ s ∈ check_0b0128ef2a8e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b0128ef2a8e_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b0128ef2a8e_1 e
example : tests check_0b0128ef2a8e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第一条（节选）　为了加强机动车停车治理，规范停车场的规划、建设、使用和管理，增加停车场供给，维护停车秩序，改善交通环境，根据《中华人民共和国城乡规划法》《中华人民共和国道路交通安全法》《江苏省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ce0b4a0c23b1_1 : Rule :=
  ⟨"加强机动车停车治理，规范停车场的规划、建设、使用和管理，增加停车场供给，维护停车秩序，改善交通环境", ["中华人民共和国城乡规划法", "中华人民共和国道路交通安全法", "江苏省道路交通安全条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_ce0b4a0c23b1_1 (e : Point → Fact) :
    review check_ce0b4a0c23b1_1 e = .consistent ↔
    e (.aim check_ce0b4a0c23b1_1.purpose) = .yes ∧ e (.localFacts check_ce0b4a0c23b1_1.locality) = .yes ∧
    (∀ s ∈ check_ce0b4a0c23b1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ce0b4a0c23b1_1.general, e (.general s) = .yes) :=
  consistent_iff check_ce0b4a0c23b1_1 e
example : tests check_ce0b4a0c23b1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第一条（节选）　为了加强网络餐饮服务食品安全监督管理，规范网络餐饮服务经营行为，保障公众身体健康，根据《中华人民共和国食品安全法》、《中华人民共和国电子商务法》、《江苏省食品安全条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c4a38278fade_1 : Rule :=
  ⟨"加强网络餐饮服务食品安全监督管理，规范网络餐饮服务经营行为，保障公众身体健康", ["中华人民共和国食品安全法", "中华人民共和国电子商务法", "江苏省食品安全条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c4a38278fade_1 (e : Point → Fact) :
    review check_c4a38278fade_1 e = .consistent ↔
    e (.aim check_c4a38278fade_1.purpose) = .yes ∧ e (.localFacts check_c4a38278fade_1.locality) = .yes ∧
    (∀ s ∈ check_c4a38278fade_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c4a38278fade_1.general, e (.general s) = .yes) :=
  consistent_iff check_c4a38278fade_1 e
example : tests check_c4a38278fade_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
