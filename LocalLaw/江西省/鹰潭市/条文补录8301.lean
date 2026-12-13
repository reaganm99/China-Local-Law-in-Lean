import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第一条（节选）　为了践行社会主义核心价值观，弘扬中华民族传统美德，引导和促进文明行为，提升社会文明水平，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_5847a1d72e0f_1 : Rule :=
  ⟨"践行社会主义核心价值观，弘扬中华民族传统美德，引导和促进文明行为，提升社会文明水平", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_5847a1d72e0f_1 (e : Point → Fact) :
    review check_5847a1d72e0f_1 e = .consistent ↔
    e (.aim check_5847a1d72e0f_1.purpose) = .yes ∧ e (.localFacts check_5847a1d72e0f_1.locality) = .yes ∧
    (∀ s ∈ check_5847a1d72e0f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5847a1d72e0f_1.general, e (.general s) = .yes) :=
  consistent_iff check_5847a1d72e0f_1 e
example : tests check_5847a1d72e0f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第一条（节选）　为了促进鹰潭市智慧城市建设，培育产业发展新业态，创新城市管理新手段，构建公共服务新体系，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bc6261e59dc5_1 : Rule :=
  ⟨"促进鹰潭市智慧城市建设，培育产业发展新业态，创新城市管理新手段，构建公共服务新体系", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_bc6261e59dc5_1 (e : Point → Fact) :
    review check_bc6261e59dc5_1 e = .consistent ↔
    e (.aim check_bc6261e59dc5_1.purpose) = .yes ∧ e (.localFacts check_bc6261e59dc5_1.locality) = .yes ∧
    (∀ s ∈ check_bc6261e59dc5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bc6261e59dc5_1.general, e (.general s) = .yes) :=
  consistent_iff check_bc6261e59dc5_1 e
example : tests check_bc6261e59dc5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
