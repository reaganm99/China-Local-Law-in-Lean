import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第一条（节选）　为了规范地方性法规的制定，提高地方性法规立法质量，发挥立法的引领和推动作用，推进法治威海建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》等有关规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8dabf71afec6_1 : Rule :=
  ⟨"规范地方性法规的制定，提高地方性法规立法质量，发挥立法的引领和推动作用，推进法治威海建设", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国立法法"], some "等有关规定", "结合本市实际"⟩
theorem rule_8dabf71afec6_1 (e : Point → Fact) :
    review check_8dabf71afec6_1 e = .consistent ↔
    e (.aim check_8dabf71afec6_1.purpose) = .yes ∧ e (.localFacts check_8dabf71afec6_1.locality) = .yes ∧
    (∀ s ∈ check_8dabf71afec6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8dabf71afec6_1.general, e (.general s) = .yes) :=
  consistent_iff check_8dabf71afec6_1 e
example : tests check_8dabf71afec6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第一条（节选）　为了加强城市风貌保护，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_aa6d0d64f364_1 : Rule :=
  ⟨"加强城市风貌保护", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_aa6d0d64f364_1 (e : Point → Fact) :
    review check_aa6d0d64f364_1 e = .consistent ↔
    e (.aim check_aa6d0d64f364_1.purpose) = .yes ∧ e (.localFacts check_aa6d0d64f364_1.locality) = .yes ∧
    (∀ s ∈ check_aa6d0d64f364_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aa6d0d64f364_1.general, e (.general s) = .yes) :=
  consistent_iff check_aa6d0d64f364_1 e
example : tests check_aa6d0d64f364_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《威海市客运出租汽车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fca79ed3435e
原文节选
第一条（节选）　为了规范客运出租汽车经营服务行为，保障乘客和驾驶员的合法权益，维护客运出租汽车市场秩序，根据有关法律、法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_3c95bba14146_1 : Rule :=
  ⟨"规范客运出租汽车经营服务行为，保障乘客和驾驶员的合法权益，维护客运出租汽车市场秩序", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_3c95bba14146_1 (e : Point → Fact) :
    review check_3c95bba14146_1 e = .consistent ↔
    e (.aim check_3c95bba14146_1.purpose) = .yes ∧ e (.localFacts check_3c95bba14146_1.locality) = .yes ∧
    (∀ s ∈ check_3c95bba14146_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3c95bba14146_1.general, e (.general s) = .yes) :=
  consistent_iff check_3c95bba14146_1 e
example : tests check_3c95bba14146_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第一条（节选）　为了保障居民基本养老需求,规范养老服务，根据《中华人民共和国老年人权益保障法》、《山东省老年人权益保障条例》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f9d788f9021c_1 : Rule :=
  ⟨"保障居民基本养老需求,规范养老服务", ["中华人民共和国老年人权益保障法", "山东省老年人权益保障条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_f9d788f9021c_1 (e : Point → Fact) :
    review check_f9d788f9021c_1 e = .consistent ↔
    e (.aim check_f9d788f9021c_1.purpose) = .yes ∧ e (.localFacts check_f9d788f9021c_1.locality) = .yes ∧
    (∀ s ∈ check_f9d788f9021c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f9d788f9021c_1.general, e (.general s) = .yes) :=
  consistent_iff check_f9d788f9021c_1 e
example : tests check_f9d788f9021c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第一条（节选）　为了规范和引导公民文明行为，培育和践行社会主义核心价值观，提升城市文明水平和公民文明素质，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7605d4e0e6dc_1 : Rule :=
  ⟨"规范和引导公民文明行为，培育和践行社会主义核心价值观，提升城市文明水平和公民文明素质", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_7605d4e0e6dc_1 (e : Point → Fact) :
    review check_7605d4e0e6dc_1 e = .consistent ↔
    e (.aim check_7605d4e0e6dc_1.purpose) = .yes ∧ e (.localFacts check_7605d4e0e6dc_1.locality) = .yes ∧
    (∀ s ∈ check_7605d4e0e6dc_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7605d4e0e6dc_1.general, e (.general s) = .yes) :=
  consistent_iff check_7605d4e0e6dc_1 e
example : tests check_7605d4e0e6dc_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
