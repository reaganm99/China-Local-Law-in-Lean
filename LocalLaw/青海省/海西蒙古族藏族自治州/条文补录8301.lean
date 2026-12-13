import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第一条（节选）　为了促进自治州生态旅游高质量发展，全面打造国际生态旅游目的地，根据《中华人民共和国旅游法》《青海省旅游条例》等法律法规，结合自治州实际，制定本条例。
制定目的与混合依据核对
-/
def check_4c63a627c2ee_1 : Rule :=
  ⟨"促进自治州生态旅游高质量发展，全面打造国际生态旅游目的地", ["中华人民共和国旅游法", "青海省旅游条例"], some "等法律法规", "结合自治州实际"⟩
theorem rule_4c63a627c2ee_1 (e : Point → Fact) :
    review check_4c63a627c2ee_1 e = .consistent ↔
    e (.aim check_4c63a627c2ee_1.purpose) = .yes ∧ e (.localFacts check_4c63a627c2ee_1.locality) = .yes ∧
    (∀ s ∈ check_4c63a627c2ee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4c63a627c2ee_1.general, e (.general s) = .yes) :=
  consistent_iff check_4c63a627c2ee_1 e
example : tests check_4c63a627c2ee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，倡导和弘扬时代新风，推进移风易俗工作法治化、常态化、规范化，树立文明新风尚，根据有关法律法规，结合自治州实际，制定本条例。
制定目的与概括依据核对
-/
def check_23e49bfa13ee_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，倡导和弘扬时代新风，推进移风易俗工作法治化、常态化、规范化，树立文明新风尚", [], some "有关法律法规", "结合自治州实际"⟩
theorem rule_23e49bfa13ee_1 (e : Point → Fact) :
    review check_23e49bfa13ee_1 e = .consistent ↔
    e (.aim check_23e49bfa13ee_1.purpose) = .yes ∧ e (.localFacts check_23e49bfa13ee_1.locality) = .yes ∧
    (∀ s ∈ check_23e49bfa13ee_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_23e49bfa13ee_1.general, e (.general s) = .yes) :=
  consistent_iff check_23e49bfa13ee_1 e
example : tests check_23e49bfa13ee_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
