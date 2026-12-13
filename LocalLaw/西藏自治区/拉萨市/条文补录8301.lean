import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d62ee5de5ed7_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_d62ee5de5ed7_1 (e : Point → Fact) :
    review check_d62ee5de5ed7_1 e = .consistent ↔
    e (.aim check_d62ee5de5ed7_1.purpose) = .yes ∧ e (.localFacts check_d62ee5de5ed7_1.locality) = .yes ∧
    (∀ s ∈ check_d62ee5de5ed7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d62ee5de5ed7_1.general, e (.general s) = .yes) :=
  consistent_iff check_d62ee5de5ed7_1 e
example : tests check_d62ee5de5ed7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第一条（节选）　为了改善和保护生态环境，推进拉萨南北山绿化高质量发展，建设生态宜居高原特色城市，当好创建国家生态文明高地排头兵，促进国家生态文明高地建设，根据《中华人民共和国森林法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3a6084630615_1 : Rule :=
  ⟨"改善和保护生态环境，推进拉萨南北山绿化高质量发展，建设生态宜居高原特色城市，当好创建国家生态文明高地排头兵，促进国家生态文明高地建设", ["中华人民共和国森林法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_3a6084630615_1 (e : Point → Fact) :
    review check_3a6084630615_1 e = .consistent ↔
    e (.aim check_3a6084630615_1.purpose) = .yes ∧ e (.localFacts check_3a6084630615_1.locality) = .yes ∧
    (∀ s ∈ check_3a6084630615_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a6084630615_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a6084630615_1 e
example : tests check_3a6084630615_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第一条（节选）　为了加强机动车停车场的建设和管理，规范停车秩序，助力基层社会治理体系建设，根据《中华人民共和国道路交通安全法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a19eb95e29a2_1 : Rule :=
  ⟨"加强机动车停车场的建设和管理，规范停车秩序，助力基层社会治理体系建设", ["中华人民共和国道路交通安全法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_a19eb95e29a2_1 (e : Point → Fact) :
    review check_a19eb95e29a2_1 e = .consistent ↔
    e (.aim check_a19eb95e29a2_1.purpose) = .yes ∧ e (.localFacts check_a19eb95e29a2_1.locality) = .yes ∧
    (∀ s ∈ check_a19eb95e29a2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a19eb95e29a2_1.general, e (.general s) = .yes) :=
  consistent_iff check_a19eb95e29a2_1 e
example : tests check_a19eb95e29a2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第一条（节选）　为了加快国土绿化、保护和改善生态环境，坚定不移走生态优先、绿色发展之路，在着力创建国家生态文明高地上当好排头兵，实现人与自然和谐共生，根据《中华人民共和国森林法》《城市绿化条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_e4e2300e5ea0_1 : Rule :=
  ⟨"加快国土绿化、保护和改善生态环境，坚定不移走生态优先、绿色发展之路，在着力创建国家生态文明高地上当好排头兵，实现人与自然和谐共生", ["中华人民共和国森林法", "城市绿化条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_e4e2300e5ea0_1 (e : Point → Fact) :
    review check_e4e2300e5ea0_1 e = .consistent ↔
    e (.aim check_e4e2300e5ea0_1.purpose) = .yes ∧ e (.localFacts check_e4e2300e5ea0_1.locality) = .yes ∧
    (∀ s ∈ check_e4e2300e5ea0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e4e2300e5ea0_1.general, e (.general s) = .yes) :=
  consistent_iff check_e4e2300e5ea0_1 e
example : tests check_e4e2300e5ea0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
