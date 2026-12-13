import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第一条（节选）　为了推动农村基层治理，加强农村生活垃圾分类处理，改善农村人居环境，培养垃圾分类的好习惯，实现农村生活垃圾的减量化、资源化和无害化，根据相关法律、法规的规定，结合雅安市实际，制定本规定。
制定目的与概括依据核对
-/
def check_e2921eecb814_1 : Rule :=
  ⟨"推动农村基层治理，加强农村生活垃圾分类处理，改善农村人居环境，培养垃圾分类的好习惯，实现农村生活垃圾的减量化、资源化和无害化", [], some "相关法律、法规的规定", "结合雅安市实际"⟩
theorem rule_e2921eecb814_1 (e : Point → Fact) :
    review check_e2921eecb814_1 e = .consistent ↔
    e (.aim check_e2921eecb814_1.purpose) = .yes ∧ e (.localFacts check_e2921eecb814_1.locality) = .yes ∧
    (∀ s ∈ check_e2921eecb814_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e2921eecb814_1.general, e (.general s) = .yes) :=
  consistent_iff check_e2921eecb814_1 e
example : tests check_e2921eecb814_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《雅安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承中华传统美德，促进文明行为，提高文明素养，推动绿色发展示范市建设，根据有关法律、法规，结合雅安市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b9cd9e1204d7_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承中华传统美德，促进文明行为，提高文明素养，推动绿色发展示范市建设", [], some "有关法律、法规", "结合雅安市实际"⟩
theorem rule_b9cd9e1204d7_1 (e : Point → Fact) :
    review check_b9cd9e1204d7_1 e = .consistent ↔
    e (.aim check_b9cd9e1204d7_1.purpose) = .yes ∧ e (.localFacts check_b9cd9e1204d7_1.locality) = .yes ∧
    (∀ s ∈ check_b9cd9e1204d7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b9cd9e1204d7_1.general, e (.general s) = .yes) :=
  consistent_iff check_b9cd9e1204d7_1 e
example : tests check_b9cd9e1204d7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
