import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第一条（节选）　为了加强城市综合管理，规范综合执法行为，提高城市公共服务水平，建设文明宜居城市，根据国家和省有关法律法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b51ae05c5074_1 : Rule :=
  ⟨"加强城市综合管理，规范综合执法行为，提高城市公共服务水平，建设文明宜居城市", [], some "国家和省有关法律法规规定", "结合本市实际"⟩
theorem rule_b51ae05c5074_1 (e : Point → Fact) :
    review check_b51ae05c5074_1 e = .consistent ↔
    e (.aim check_b51ae05c5074_1.purpose) = .yes ∧ e (.localFacts check_b51ae05c5074_1.locality) = .yes ∧
    (∀ s ∈ check_b51ae05c5074_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b51ae05c5074_1.general, e (.general s) = .yes) :=
  consistent_iff check_b51ae05c5074_1 e
example : tests check_b51ae05c5074_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第一条（节选）　为满足公众停车需求，安全便民、实现设位规范、停车有序，规范城市机动车停放行为，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》《黑龙江省道路交通安全条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_f8e95ad0b481_1 : Rule :=
  ⟨"满足公众停车需求，安全便民、实现设位规范、停车有序，规范城市机动车停放行为", ["中华人民共和国道路交通安全法", "中华人民共和国城乡规划法", "黑龙江省道路交通安全条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_f8e95ad0b481_1 (e : Point → Fact) :
    review check_f8e95ad0b481_1 e = .consistent ↔
    e (.aim check_f8e95ad0b481_1.purpose) = .yes ∧ e (.localFacts check_f8e95ad0b481_1.locality) = .yes ∧
    (∀ s ∈ check_f8e95ad0b481_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f8e95ad0b481_1.general, e (.general s) = .yes) :=
  consistent_iff check_f8e95ad0b481_1 e
example : tests check_f8e95ad0b481_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第一条（节选）　为培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提高公民文明素养和社会文明程度，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_bfd708fa97c9_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，提高公民文明素养和社会文明程度", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_bfd708fa97c9_1 (e : Point → Fact) :
    review check_bfd708fa97c9_1 e = .consistent ↔
    e (.aim check_bfd708fa97c9_1.purpose) = .yes ∧ e (.localFacts check_bfd708fa97c9_1.locality) = .yes ∧
    (∀ s ∈ check_bfd708fa97c9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bfd708fa97c9_1.general, e (.general s) = .yes) :=
  consistent_iff check_bfd708fa97c9_1 e
example : tests check_bfd708fa97c9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
