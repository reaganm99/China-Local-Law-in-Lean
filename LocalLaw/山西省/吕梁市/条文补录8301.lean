import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第一条（节选）　为了加强城市道路管理，规范城市道路挖掘行为，保障城市道路安全畅通，维护市容环境，根据《城市道路管理条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_05e8330a2d58_1 : Rule :=
  ⟨"加强城市道路管理，规范城市道路挖掘行为，保障城市道路安全畅通，维护市容环境", ["城市道路管理条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_05e8330a2d58_1 (e : Point → Fact) :
    review check_05e8330a2d58_1 e = .consistent ↔
    e (.aim check_05e8330a2d58_1.purpose) = .yes ∧ e (.localFacts check_05e8330a2d58_1.locality) = .yes ∧
    (∀ s ∈ check_05e8330a2d58_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_05e8330a2d58_1.general, e (.general s) = .yes) :=
  consistent_iff check_05e8330a2d58_1 e
example : tests check_05e8330a2d58_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进公民实施文明行为，提升公民文明素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bc072e6bf9dd_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进公民实施文明行为，提升公民文明素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_bc072e6bf9dd_1 (e : Point → Fact) :
    review check_bc072e6bf9dd_1 e = .consistent ↔
    e (.aim check_bc072e6bf9dd_1.purpose) = .yes ∧ e (.localFacts check_bc072e6bf9dd_1.locality) = .yes ∧
    (∀ s ∈ check_bc072e6bf9dd_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc072e6bf9dd_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc072e6bf9dd_1 e
example : tests check_bc072e6bf9dd_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第一条（节选）　为了加强集中供热管理，规范供热用热行为，维护热用户、供热单位和热源单位的合法权益，保障供热安全、稳定、节能、环保，促进城乡供热事业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a3c4bd92e616_1 : Rule :=
  ⟨"加强集中供热管理，规范供热用热行为，维护热用户、供热单位和热源单位的合法权益，保障供热安全、稳定、节能、环保，促进城乡供热事业高质量发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a3c4bd92e616_1 (e : Point → Fact) :
    review check_a3c4bd92e616_1 e = .consistent ↔
    e (.aim check_a3c4bd92e616_1.purpose) = .yes ∧ e (.localFacts check_a3c4bd92e616_1.locality) = .yes ∧
    (∀ s ∈ check_a3c4bd92e616_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a3c4bd92e616_1.general, e (.general s) = .yes) :=
  consistent_iff check_a3c4bd92e616_1 e
example : tests check_a3c4bd92e616_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
