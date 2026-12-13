import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第一条（节选）　为了加强农村消防工作，预防火灾和减少火灾危害，保护人民群众生命财产安全，助力新农村建设，根据《中华人民共和国消防法》和有关法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_61f57272cf02_1 : Rule :=
  ⟨"加强农村消防工作，预防火灾和减少火灾危害，保护人民群众生命财产安全，助力新农村建设", ["中华人民共和国消防法"], some "和有关法律法规的规定", "结合本市实际"⟩
theorem rule_61f57272cf02_1 (e : Point → Fact) :
    review check_61f57272cf02_1 e = .consistent ↔
    e (.aim check_61f57272cf02_1.purpose) = .yes ∧ e (.localFacts check_61f57272cf02_1.locality) = .yes ∧
    (∀ s ∈ check_61f57272cf02_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_61f57272cf02_1.general, e (.general s) = .yes) :=
  consistent_iff check_61f57272cf02_1 e
example : tests check_61f57272cf02_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第一条（节选）　为了加强城市绿地管理，保持和优化城市绿地功能，美化宜居环境，推进生态文明建设，根据有关法律法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_381d4f5ef043_1 : Rule :=
  ⟨"加强城市绿地管理，保持和优化城市绿地功能，美化宜居环境，推进生态文明建设", [], some "有关法律法规的规定", "结合本市实际"⟩
theorem rule_381d4f5ef043_1 (e : Point → Fact) :
    review check_381d4f5ef043_1 e = .consistent ↔
    e (.aim check_381d4f5ef043_1.purpose) = .yes ∧ e (.localFacts check_381d4f5ef043_1.locality) = .yes ∧
    (∀ s ∈ check_381d4f5ef043_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_381d4f5ef043_1.general, e (.general s) = .yes) :=
  consistent_iff check_381d4f5ef043_1 e
example : tests check_381d4f5ef043_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第一条（节选）　为了加强珠玑古巷历史文化资源保护，保持传统历史风貌，正确处理经济社会发展和历史文化资源保护的关系，根据《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_53ddcadd0308_1 : Rule :=
  ⟨"加强珠玑古巷历史文化资源保护，保持传统历史风貌，正确处理经济社会发展和历史文化资源保护的关系", ["中华人民共和国文物保护法", "历史文化名城名镇名村保护条例"], some "等法律法规的规定", "结合本市实际"⟩
theorem rule_53ddcadd0308_1 (e : Point → Fact) :
    review check_53ddcadd0308_1 e = .consistent ↔
    e (.aim check_53ddcadd0308_1.purpose) = .yes ∧ e (.localFacts check_53ddcadd0308_1.locality) = .yes ∧
    (∀ s ∈ check_53ddcadd0308_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_53ddcadd0308_1.general, e (.general s) = .yes) :=
  consistent_iff check_53ddcadd0308_1 e
example : tests check_53ddcadd0308_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第一条（节选）　为了加强红色资源保护，规范红色资源利用，开展爱国主义和革命传统教育，传承红色基因，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6ed8869a1378_1 : Rule :=
  ⟨"加强红色资源保护，规范红色资源利用，开展爱国主义和革命传统教育，传承红色基因", ["中华人民共和国文物保护法", "中华人民共和国英雄烈士保护法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_6ed8869a1378_1 (e : Point → Fact) :
    review check_6ed8869a1378_1 e = .consistent ↔
    e (.aim check_6ed8869a1378_1.purpose) = .yes ∧ e (.localFacts check_6ed8869a1378_1.locality) = .yes ∧
    (∀ s ∈ check_6ed8869a1378_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6ed8869a1378_1.general, e (.general s) = .yes) :=
  consistent_iff check_6ed8869a1378_1 e
example : tests check_6ed8869a1378_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第一条（节选）　为了规范野外用火行为，预防森林火灾，保障人民生命财产安全，保护生态环境，根据《中华人民共和国大气污染防治法》《中华人民共和国消防法》《森林防火条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_3abda6679910_1 : Rule :=
  ⟨"规范野外用火行为，预防森林火灾，保障人民生命财产安全，保护生态环境", ["中华人民共和国大气污染防治法", "中华人民共和国消防法", "森林防火条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_3abda6679910_1 (e : Point → Fact) :
    review check_3abda6679910_1 e = .consistent ↔
    e (.aim check_3abda6679910_1.purpose) = .yes ∧ e (.localFacts check_3abda6679910_1.locality) = .yes ∧
    (∀ s ∈ check_3abda6679910_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3abda6679910_1.general, e (.general s) = .yes) :=
  consistent_iff check_3abda6679910_1 e
example : tests check_3abda6679910_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
