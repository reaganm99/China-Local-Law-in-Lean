import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文节选
第一条（节选）　为保护管理好万绿园，根据国家有关法律法规的规定，结合本市的实际情况，制定本规定。
制定目的与概括依据核对
-/
def check_3e6b904af512_1 : Rule :=
  ⟨"保护管理好万绿园", [], some "国家有关法律法规的规定", "结合本市的实际情况"⟩
theorem rule_3e6b904af512_1 (e : Point → Fact) :
    review check_3e6b904af512_1 e = .consistent ↔
    e (.aim check_3e6b904af512_1.purpose) = .yes ∧ e (.localFacts check_3e6b904af512_1.locality) = .yes ∧
    (∀ s ∈ check_3e6b904af512_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3e6b904af512_1.general, e (.general s) = .yes) :=
  consistent_iff check_3e6b904af512_1 e
example : tests check_3e6b904af512_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《海口市促进会展业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48
原文节选
第一条（节选）　为了促进会展业高质量发展，优化会展业发展环境，打造区域性国际会展中心城市，推动建设海南自由贸易港核心引领区，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a0e81457488b_1 : Rule :=
  ⟨"促进会展业高质量发展，优化会展业发展环境，打造区域性国际会展中心城市，推动建设海南自由贸易港核心引领区", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a0e81457488b_1 (e : Point → Fact) :
    review check_a0e81457488b_1 e = .consistent ↔
    e (.aim check_a0e81457488b_1.purpose) = .yes ∧ e (.localFacts check_a0e81457488b_1.locality) = .yes ∧
    (∀ s ∈ check_a0e81457488b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a0e81457488b_1.general, e (.general s) = .yes) :=
  consistent_iff check_a0e81457488b_1 e
example : tests check_a0e81457488b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第一条（节选）　为加强养犬管理，规范养犬行为，维护市容环境卫生和社会公共秩序，保障公民身体健康和人身安全，根据有关法律、法规，结合我市实际，制定本条例。
制定目的与概括依据核对
-/
def check_46551f9efa12_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护市容环境卫生和社会公共秩序，保障公民身体健康和人身安全", [], some "有关法律、法规", "结合我市实际"⟩
theorem rule_46551f9efa12_1 (e : Point → Fact) :
    review check_46551f9efa12_1 e = .consistent ↔
    e (.aim check_46551f9efa12_1.purpose) = .yes ∧ e (.localFacts check_46551f9efa12_1.locality) = .yes ∧
    (∀ s ∈ check_46551f9efa12_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_46551f9efa12_1.general, e (.general s) = .yes) :=
  consistent_iff check_46551f9efa12_1 e
example : tests check_46551f9efa12_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第一条（节选）　为了规范房地产中介服务行为，维护房地产市场秩序，保障房地产中介活动当事人的合法权益，根据《中华人民共和国城市房地产管理法》等有关法律、法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_30a32e3b248e_1 : Rule :=
  ⟨"规范房地产中介服务行为，维护房地产市场秩序，保障房地产中介活动当事人的合法权益", ["中华人民共和国城市房地产管理法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_30a32e3b248e_1 (e : Point → Fact) :
    review check_30a32e3b248e_1 e = .consistent ↔
    e (.aim check_30a32e3b248e_1.purpose) = .yes ∧ e (.localFacts check_30a32e3b248e_1.locality) = .yes ∧
    (∀ s ∈ check_30a32e3b248e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_30a32e3b248e_1.general, e (.general s) = .yes) :=
  consistent_iff check_30a32e3b248e_1 e
example : tests check_30a32e3b248e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第一条（节选）　为了加强房屋租赁管理，规范房屋租赁行为，维护当事人的合法权益和社会公共利益，根据《中华人民共和国城市房地产管理法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_817aa7a2d896_1 : Rule :=
  ⟨"加强房屋租赁管理，规范房屋租赁行为，维护当事人的合法权益和社会公共利益", ["中华人民共和国城市房地产管理法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_817aa7a2d896_1 (e : Point → Fact) :
    review check_817aa7a2d896_1 e = .consistent ↔
    e (.aim check_817aa7a2d896_1.purpose) = .yes ∧ e (.localFacts check_817aa7a2d896_1.locality) = .yes ∧
    (∀ s ∈ check_817aa7a2d896_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_817aa7a2d896_1.general, e (.general s) = .yes) :=
  consistent_iff check_817aa7a2d896_1 e
example : tests check_817aa7a2d896_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第一条（节选）　为促进民办教育事业的健康发展，维护民办学校和受教育者的合法权利，规范举办者和管理者的行为，根据《中华人民共和国民办教育促进法》、《中华人民共和国民办教育促进法实施条例》等法律、法规，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_039f9bb9df6c_1 : Rule :=
  ⟨"促进民办教育事业的健康发展，维护民办学校和受教育者的合法权利，规范举办者和管理者的行为", ["中华人民共和国民办教育促进法", "中华人民共和国民办教育促进法实施条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_039f9bb9df6c_1 (e : Point → Fact) :
    review check_039f9bb9df6c_1 e = .consistent ↔
    e (.aim check_039f9bb9df6c_1.purpose) = .yes ∧ e (.localFacts check_039f9bb9df6c_1.locality) = .yes ∧
    (∀ s ∈ check_039f9bb9df6c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_039f9bb9df6c_1.general, e (.general s) = .yes) :=
  consistent_iff check_039f9bb9df6c_1 e
example : tests check_039f9bb9df6c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
