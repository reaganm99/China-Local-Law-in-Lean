import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第一条（节选）　为了加强城乡环境卫生管理，创建清洁、文明、和谐、美丽的环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_eed03bb2e2ef_1 : Rule :=
  ⟨"加强城乡环境卫生管理，创建清洁、文明、和谐、美丽的环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_eed03bb2e2ef_1 (e : Point → Fact) :
    review check_eed03bb2e2ef_1 e = .consistent ↔
    e (.aim check_eed03bb2e2ef_1.purpose) = .yes ∧ e (.localFacts check_eed03bb2e2ef_1.locality) = .yes ∧
    (∀ s ∈ check_eed03bb2e2ef_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eed03bb2e2ef_1.general, e (.general s) = .yes) :=
  consistent_iff check_eed03bb2e2ef_1 e
example : tests check_eed03bb2e2ef_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导和规范公民文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_cbbd90c03a4a_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导和规范公民文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_cbbd90c03a4a_1 (e : Point → Fact) :
    review check_cbbd90c03a4a_1 e = .consistent ↔
    e (.aim check_cbbd90c03a4a_1.purpose) = .yes ∧ e (.localFacts check_cbbd90c03a4a_1.locality) = .yes ∧
    (∀ s ∈ check_cbbd90c03a4a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cbbd90c03a4a_1.general, e (.general s) = .yes) :=
  consistent_iff check_cbbd90c03a4a_1 e
example : tests check_cbbd90c03a4a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《莆田市河湖林田长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787
原文节选
第一条（节选）　为了践行习近平生态文明思想，贯彻落实习近平总书记治理木兰溪重要理念，健全生态保护管理的长效机制，保障河湖林田长制统筹有效实施，推动河湖林田一体化保护和系统化管理，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_684c6c0030a3_1 : Rule :=
  ⟨"践行习近平生态文明思想，贯彻落实习近平总书记治理木兰溪重要理念，健全生态保护管理的长效机制，保障河湖林田长制统筹有效实施，推动河湖林田一体化保护和系统化管理", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_684c6c0030a3_1 (e : Point → Fact) :
    review check_684c6c0030a3_1 e = .consistent ↔
    e (.aim check_684c6c0030a3_1.purpose) = .yes ∧ e (.localFacts check_684c6c0030a3_1.locality) = .yes ∧
    (∀ s ∈ check_684c6c0030a3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_684c6c0030a3_1.general, e (.general s) = .yes) :=
  consistent_iff check_684c6c0030a3_1 e
example : tests check_684c6c0030a3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
