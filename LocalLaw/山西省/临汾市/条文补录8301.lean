import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_35e55a0b33be_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_35e55a0b33be_1 (e : Point → Fact) :
    review check_35e55a0b33be_1 e = .consistent ↔
    e (.aim check_35e55a0b33be_1.purpose) = .yes ∧ e (.localFacts check_35e55a0b33be_1.locality) = .yes ∧
    (∀ s ∈ check_35e55a0b33be_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_35e55a0b33be_1.general, e (.general s) = .yes) :=
  consistent_iff check_35e55a0b33be_1 e
example : tests check_35e55a0b33be_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第一条（节选）　为了加强和规范城市建筑垃圾管理、保护和改善生态环境，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_c74753939a5b_1 : Rule :=
  ⟨"加强和规范城市建筑垃圾管理、保护和改善生态环境", ["中华人民共和国生态环境法典"], some "等法律、法规", "结合本市实际"⟩
theorem rule_c74753939a5b_1 (e : Point → Fact) :
    review check_c74753939a5b_1 e = .consistent ↔
    e (.aim check_c74753939a5b_1.purpose) = .yes ∧ e (.localFacts check_c74753939a5b_1.locality) = .yes ∧
    (∀ s ∈ check_c74753939a5b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c74753939a5b_1.general, e (.general s) = .yes) :=
  consistent_iff check_c74753939a5b_1 e
example : tests check_c74753939a5b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进公民文明行为，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f2d790909ac1_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进公民文明行为，提升公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f2d790909ac1_1 (e : Point → Fact) :
    review check_f2d790909ac1_1 e = .consistent ↔
    e (.aim check_f2d790909ac1_1.purpose) = .yes ∧ e (.localFacts check_f2d790909ac1_1.locality) = .yes ∧
    (∀ s ∈ check_f2d790909ac1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f2d790909ac1_1.general, e (.general s) = .yes) :=
  consistent_iff check_f2d790909ac1_1 e
example : tests check_f2d790909ac1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第一条（节选）　为了加强晋西太德塬生态保护，构筑黄河流域绿色生态安全屏障，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0653bb47e2a6_1 : Rule :=
  ⟨"加强晋西太德塬生态保护，构筑黄河流域绿色生态安全屏障", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_0653bb47e2a6_1 (e : Point → Fact) :
    review check_0653bb47e2a6_1 e = .consistent ↔
    e (.aim check_0653bb47e2a6_1.purpose) = .yes ∧ e (.localFacts check_0653bb47e2a6_1.locality) = .yes ∧
    (∀ s ∈ check_0653bb47e2a6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0653bb47e2a6_1.general, e (.general s) = .yes) :=
  consistent_iff check_0653bb47e2a6_1 e
example : tests check_0653bb47e2a6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
