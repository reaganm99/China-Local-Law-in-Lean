import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《铜陵市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560e338777f32
原文节选
第一条（节选）　为了规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_50f446337642_1 : Rule :=
  ⟨"规范养犬行为，加强养犬管理，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_50f446337642_1 (e : Point → Fact) :
    review check_50f446337642_1 e = .consistent ↔
    e (.aim check_50f446337642_1.purpose) = .yes ∧ e (.localFacts check_50f446337642_1.locality) = .yes ∧
    (∀ s ∈ check_50f446337642_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_50f446337642_1.general, e (.general s) = .yes) :=
  consistent_iff check_50f446337642_1 e
example : tests check_50f446337642_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《铜陵市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19e4b4160f3
原文节选
第一条（节选）　为了规范本市行政区域内城市公共汽车客运设施建设与维护、运营管理与服务、安全保障以及相关监督管理等活动，根据有关法律、行政法规，结合本市实际，制定本规定。
制定目的与概括依据核对
-/
def check_aac4e6e41bc1_1 : Rule :=
  ⟨"规范本市行政区域内城市公共汽车客运设施建设与维护、运营管理与服务、安全保障以及相关监督管理等活动", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_aac4e6e41bc1_1 (e : Point → Fact) :
    review check_aac4e6e41bc1_1 e = .consistent ↔
    e (.aim check_aac4e6e41bc1_1.purpose) = .yes ∧ e (.localFacts check_aac4e6e41bc1_1.locality) = .yes ∧
    (∀ s ∈ check_aac4e6e41bc1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_aac4e6e41bc1_1.general, e (.general s) = .yes) :=
  consistent_iff check_aac4e6e41bc1_1 e
example : tests check_aac4e6e41bc1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升社会文明程度，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_96e99a09e514_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升社会文明程度", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_96e99a09e514_1 (e : Point → Fact) :
    review check_96e99a09e514_1 e = .consistent ↔
    e (.aim check_96e99a09e514_1.purpose) = .yes ∧ e (.localFacts check_96e99a09e514_1.locality) = .yes ∧
    (∀ s ∈ check_96e99a09e514_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_96e99a09e514_1.general, e (.general s) = .yes) :=
  consistent_iff check_96e99a09e514_1 e
example : tests check_96e99a09e514_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
