import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生，提升城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_6274aa828133_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全和健康，维护社会公共秩序和市容环境卫生，提升城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_6274aa828133_1 (e : Point → Fact) :
    review check_6274aa828133_1 e = .consistent ↔
    e (.aim check_6274aa828133_1.purpose) = .yes ∧ e (.localFacts check_6274aa828133_1.locality) = .yes ∧
    (∀ s ∈ check_6274aa828133_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6274aa828133_1.general, e (.general s) = .yes) :=
  consistent_iff check_6274aa828133_1 e
example : tests check_6274aa828133_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《宜昌市城区滨江风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5324058827f8
原文节选
第一条（节选）　为了加强城区滨江风貌管理，保护江北山在城中、江南城在山中、一半山水一半城的整体风貌格局，彰显地域特色，提升城市品质，打造长江大保护的重要展示窗口，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市，根据《中华人民共和国城乡规划法》、《中华人民共和国长江保护法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6fdaed2cfb66_1 : Rule :=
  ⟨"加强城区滨江风貌管理，保护江北山在城中、江南城在山中、一半山水一半城的整体风貌格局，彰显地域特色，提升城市品质，打造长江大保护的重要展示窗口，建设创新、宜居、美丽、韧性、文明、智慧的现代化人民城市", ["中华人民共和国城乡规划法", "中华人民共和国长江保护法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_6fdaed2cfb66_1 (e : Point → Fact) :
    review check_6fdaed2cfb66_1 e = .consistent ↔
    e (.aim check_6fdaed2cfb66_1.purpose) = .yes ∧ e (.localFacts check_6fdaed2cfb66_1.locality) = .yes ∧
    (∀ s ∈ check_6fdaed2cfb66_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6fdaed2cfb66_1.general, e (.general s) = .yes) :=
  consistent_iff check_6fdaed2cfb66_1 e
example : tests check_6fdaed2cfb66_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和规范公民的文明行为，提高公民文明素质，提升社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ac409b269bea_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范公民的文明行为，提高公民文明素质，提升社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ac409b269bea_1 (e : Point → Fact) :
    review check_ac409b269bea_1 e = .consistent ↔
    e (.aim check_ac409b269bea_1.purpose) = .yes ∧ e (.localFacts check_ac409b269bea_1.locality) = .yes ∧
    (∀ s ∈ check_ac409b269bea_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac409b269bea_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac409b269bea_1 e
example : tests check_ac409b269bea_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
