import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第一条（节选）　为了保障城市道路交通有序、安全、畅通，根据《中华人民共和国道路交通安全法》《中华人民共和国道路交通安全法实施条例》《江西省实施〈中华人民共和国道路交通安全法〉办法》等法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_b8255bb92e67_1 : Rule :=
  ⟨"保障城市道路交通有序、安全、畅通", ["中华人民共和国道路交通安全法", "中华人民共和国道路交通安全法实施条例", "江西省实施〈中华人民共和国道路交通安全法〉办法"], some "等法律、法规的规定", "结合本市实际"⟩
theorem rule_b8255bb92e67_1 (e : Point → Fact) :
    review check_b8255bb92e67_1 e = .consistent ↔
    e (.aim check_b8255bb92e67_1.purpose) = .yes ∧ e (.localFacts check_b8255bb92e67_1.locality) = .yes ∧
    (∀ s ∈ check_b8255bb92e67_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b8255bb92e67_1.general, e (.general s) = .yes) :=
  consistent_iff check_b8255bb92e67_1 e
example : tests check_b8255bb92e67_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d3719e2a9378_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_d3719e2a9378_1 (e : Point → Fact) :
    review check_d3719e2a9378_1 e = .consistent ↔
    e (.aim check_d3719e2a9378_1.purpose) = .yes ∧ e (.localFacts check_d3719e2a9378_1.locality) = .yes ∧
    (∀ s ∈ check_d3719e2a9378_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d3719e2a9378_1.general, e (.general s) = .yes) :=
  consistent_iff check_d3719e2a9378_1 e
example : tests check_d3719e2a9378_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
