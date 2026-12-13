import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第一条（节选）　为了更好培养人才、聚集人才、留住人才、保护人才、使用人才，优化人才发展环境，发挥人才驱动引领作用，激发人才创新创业活力，促进人才事业发展，实施新时代人才强市战略，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cb17a89e187d_1 : Rule :=
  ⟨"更好培养人才、聚集人才、留住人才、保护人才、使用人才，优化人才发展环境，发挥人才驱动引领作用，激发人才创新创业活力，促进人才事业发展，实施新时代人才强市战略", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_cb17a89e187d_1 (e : Point → Fact) :
    review check_cb17a89e187d_1 e = .consistent ↔
    e (.aim check_cb17a89e187d_1.purpose) = .yes ∧ e (.localFacts check_cb17a89e187d_1.locality) = .yes ∧
    (∀ s ∈ check_cb17a89e187d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cb17a89e187d_1.general, e (.general s) = .yes) :=
  consistent_iff check_cb17a89e187d_1 e
example : tests check_cb17a89e187d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第一条（节选）　为了保障城市供水用水安全，规范城市供水用水行为，维护供水单位和用户的合法权益，建设节水型城市，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_32a51c9df1f8_1 : Rule :=
  ⟨"保障城市供水用水安全，规范城市供水用水行为，维护供水单位和用户的合法权益，建设节水型城市", ["中华人民共和国水法", "城市供水条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_32a51c9df1f8_1 (e : Point → Fact) :
    review check_32a51c9df1f8_1 e = .consistent ↔
    e (.aim check_32a51c9df1f8_1.purpose) = .yes ∧ e (.localFacts check_32a51c9df1f8_1.locality) = .yes ∧
    (∀ s ∈ check_32a51c9df1f8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32a51c9df1f8_1.general, e (.general s) = .yes) :=
  consistent_iff check_32a51c9df1f8_1 e
example : tests check_32a51c9df1f8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
