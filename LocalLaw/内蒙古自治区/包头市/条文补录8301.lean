import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，维护公共秩序，保障人民群众健康和人身安全，保护市容和环境卫生，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b1f6bf4449de_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，维护公共秩序，保障人民群众健康和人身安全，保护市容和环境卫生", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_b1f6bf4449de_1 (e : Point → Fact) :
    review check_b1f6bf4449de_1 e = .consistent ↔
    e (.aim check_b1f6bf4449de_1.purpose) = .yes ∧ e (.localFacts check_b1f6bf4449de_1.locality) = .yes ∧
    (∀ s ∈ check_b1f6bf4449de_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b1f6bf4449de_1.general, e (.general s) = .yes) :=
  consistent_iff check_b1f6bf4449de_1 e
example : tests check_b1f6bf4449de_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第一条（节选）　为了规范用人单位工资支付行为，保障劳动者取得劳动报酬的权利，根据《中华人民共和国劳动法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_14d503fd401a_1 : Rule :=
  ⟨"规范用人单位工资支付行为，保障劳动者取得劳动报酬的权利", ["中华人民共和国劳动法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_14d503fd401a_1 (e : Point → Fact) :
    review check_14d503fd401a_1 e = .consistent ↔
    e (.aim check_14d503fd401a_1.purpose) = .yes ∧ e (.localFacts check_14d503fd401a_1.locality) = .yes ∧
    (∀ s ∈ check_14d503fd401a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_14d503fd401a_1.general, e (.general s) = .yes) :=
  consistent_iff check_14d503fd401a_1 e
example : tests check_14d503fd401a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第一条（节选）　为了科学制定和严格实施城乡规划，加强城乡规划管理，协调城乡空间布局，改善人居环境，推进城乡一体化进程，促进城乡经济社会全面协调可持续发展，根据《中华人民共和国城乡规划法》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4bcc27febdad_1 : Rule :=
  ⟨"科学制定和严格实施城乡规划，加强城乡规划管理，协调城乡空间布局，改善人居环境，推进城乡一体化进程，促进城乡经济社会全面协调可持续发展", ["中华人民共和国城乡规划法"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_4bcc27febdad_1 (e : Point → Fact) :
    review check_4bcc27febdad_1 e = .consistent ↔
    e (.aim check_4bcc27febdad_1.purpose) = .yes ∧ e (.localFacts check_4bcc27febdad_1.locality) = .yes ∧
    (∀ s ∈ check_4bcc27febdad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4bcc27febdad_1.general, e (.general s) = .yes) :=
  consistent_iff check_4bcc27febdad_1 e
example : tests check_4bcc27febdad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第一条（节选）　为加强城市房地产开发经营管理，规范房地产开发经营行为，保障当事人的合法权益，根据《中华人民共和国城市房地产管理法》及有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_8b7e46a3ca14_1 : Rule :=
  ⟨"加强城市房地产开发经营管理，规范房地产开发经营行为，保障当事人的合法权益", ["中华人民共和国城市房地产管理法"], some "及有关法律、法规", "结合本市实际"⟩
theorem rule_8b7e46a3ca14_1 (e : Point → Fact) :
    review check_8b7e46a3ca14_1 e = .consistent ↔
    e (.aim check_8b7e46a3ca14_1.purpose) = .yes ∧ e (.localFacts check_8b7e46a3ca14_1.locality) = .yes ∧
    (∀ s ∈ check_8b7e46a3ca14_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8b7e46a3ca14_1.general, e (.general s) = .yes) :=
  consistent_iff check_8b7e46a3ca14_1 e
example : tests check_8b7e46a3ca14_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
