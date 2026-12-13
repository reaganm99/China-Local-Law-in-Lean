import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第一条（节选）　为了加强城市养犬管理，规范城市养犬行为，保障公民身体健康和人身安全，维护市容环境和社会秩序，根据相关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e46247ea50f9_1 : Rule :=
  ⟨"加强城市养犬管理，规范城市养犬行为，保障公民身体健康和人身安全，维护市容环境和社会秩序", [], some "相关法律、法规规定", "结合本市实际"⟩
theorem rule_e46247ea50f9_1 (e : Point → Fact) :
    review check_e46247ea50f9_1 e = .consistent ↔
    e (.aim check_e46247ea50f9_1.purpose) = .yes ∧ e (.localFacts check_e46247ea50f9_1.locality) = .yes ∧
    (∀ s ∈ check_e46247ea50f9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e46247ea50f9_1.general, e (.general s) = .yes) :=
  consistent_iff check_e46247ea50f9_1 e
example : tests check_e46247ea50f9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第一条（节选）　为了加强城市综合管理，规范综合执法行为，提高城市公共服务水平，建设文明宜居城市，根据《湖南省城市综合管理条例》和有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_28ac0bec9152_1 : Rule :=
  ⟨"加强城市综合管理，规范综合执法行为，提高城市公共服务水平，建设文明宜居城市", ["湖南省城市综合管理条例"], some "和有关法律法规", "结合本市实际"⟩
theorem rule_28ac0bec9152_1 (e : Point → Fact) :
    review check_28ac0bec9152_1 e = .consistent ↔
    e (.aim check_28ac0bec9152_1.purpose) = .yes ∧ e (.localFacts check_28ac0bec9152_1.locality) = .yes ∧
    (∀ s ∈ check_28ac0bec9152_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_28ac0bec9152_1.general, e (.general s) = .yes) :=
  consistent_iff check_28ac0bec9152_1 e
example : tests check_28ac0bec9152_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《株洲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升社会文明程度，建设新时代更高水平文明株洲，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f4e8343e0238_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升社会文明程度，建设新时代更高水平文明株洲", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f4e8343e0238_1 (e : Point → Fact) :
    review check_f4e8343e0238_1 e = .consistent ↔
    e (.aim check_f4e8343e0238_1.purpose) = .yes ∧ e (.localFacts check_f4e8343e0238_1.locality) = .yes ∧
    (∀ s ∈ check_f4e8343e0238_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f4e8343e0238_1.general, e (.general s) = .yes) :=
  consistent_iff check_f4e8343e0238_1 e
example : tests check_f4e8343e0238_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
