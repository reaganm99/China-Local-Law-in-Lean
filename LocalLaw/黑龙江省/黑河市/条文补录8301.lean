import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第一条（节选）　为了防止餐饮浪费行为，营造厉行节约、反对餐饮浪费的社会文明风尚，弘扬中华民族勤俭节约的传统美德，践行社会主义核心价值观，根据《中华人民共和国反食品浪费法》等有关法律，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4bab1cb1801d_1 : Rule :=
  ⟨"防止餐饮浪费行为，营造厉行节约、反对餐饮浪费的社会文明风尚，弘扬中华民族勤俭节约的传统美德，践行社会主义核心价值观", ["中华人民共和国反食品浪费法"], some "等有关法律", "结合本市实际"⟩
theorem rule_4bab1cb1801d_1 (e : Point → Fact) :
    review check_4bab1cb1801d_1 e = .consistent ↔
    e (.aim check_4bab1cb1801d_1.purpose) = .yes ∧ e (.localFacts check_4bab1cb1801d_1.locality) = .yes ∧
    (∀ s ∈ check_4bab1cb1801d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4bab1cb1801d_1.general, e (.general s) = .yes) :=
  consistent_iff check_4bab1cb1801d_1 e
example : tests check_4bab1cb1801d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第一条（节选）　为了规范城市供热用热行为，加强供热用热管理，维护供热用热双方的合法权益，根据《黑龙江省城市供热条例》等有关法律、法规的规定，结合本市实际，制定本办法。
制定目的与混合依据核对
-/
def check_1ea02266a5bf_1 : Rule :=
  ⟨"规范城市供热用热行为，加强供热用热管理，维护供热用热双方的合法权益", ["黑龙江省城市供热条例"], some "等有关法律、法规的规定", "结合本市实际"⟩
theorem rule_1ea02266a5bf_1 (e : Point → Fact) :
    review check_1ea02266a5bf_1 e = .consistent ↔
    e (.aim check_1ea02266a5bf_1.purpose) = .yes ∧ e (.localFacts check_1ea02266a5bf_1.locality) = .yes ∧
    (∀ s ∈ check_1ea02266a5bf_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ea02266a5bf_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ea02266a5bf_1 e
example : tests check_1ea02266a5bf_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和规范文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b6d9d8eb846f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_b6d9d8eb846f_1 (e : Point → Fact) :
    review check_b6d9d8eb846f_1 e = .consistent ↔
    e (.aim check_b6d9d8eb846f_1.purpose) = .yes ∧ e (.localFacts check_b6d9d8eb846f_1.locality) = .yes ∧
    (∀ s ∈ check_b6d9d8eb846f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b6d9d8eb846f_1.general, e (.general s) = .yes) :=
  consistent_iff check_b6d9d8eb846f_1 e
example : tests check_b6d9d8eb846f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
