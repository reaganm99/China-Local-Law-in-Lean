import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《茂名市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08
原文节选
第一条（节选）　为了规范与引导公民行为，培育和践行社会主义核心价值观，传承弘扬中华优秀传统文化，加强社会公德、家庭美德和职业道德建设，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_210403cce665_1 : Rule :=
  ⟨"规范与引导公民行为，培育和践行社会主义核心价值观，传承弘扬中华优秀传统文化，加强社会公德、家庭美德和职业道德建设，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_210403cce665_1 (e : Point → Fact) :
    review check_210403cce665_1 e = .consistent ↔
    e (.aim check_210403cce665_1.purpose) = .yes ∧ e (.localFacts check_210403cce665_1.locality) = .yes ∧
    (∀ s ∈ check_210403cce665_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_210403cce665_1.general, e (.general s) = .yes) :=
  consistent_iff check_210403cce665_1 e
example : tests check_210403cce665_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第一条（节选）　为了加强茂名市露天矿生态公园的保护和管理，根据《中华人民共和国生态环境法典》《中华人民共和国城乡规划法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1bec510dfbeb_1 : Rule :=
  ⟨"加强茂名市露天矿生态公园的保护和管理", ["中华人民共和国生态环境法典", "中华人民共和国城乡规划法"], some "等法律法规", "结合本市实际"⟩
theorem rule_1bec510dfbeb_1 (e : Point → Fact) :
    review check_1bec510dfbeb_1 e = .consistent ↔
    e (.aim check_1bec510dfbeb_1.purpose) = .yes ∧ e (.localFacts check_1bec510dfbeb_1.locality) = .yes ∧
    (∀ s ∈ check_1bec510dfbeb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1bec510dfbeb_1.general, e (.general s) = .yes) :=
  consistent_iff check_1bec510dfbeb_1 e
example : tests check_1bec510dfbeb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
