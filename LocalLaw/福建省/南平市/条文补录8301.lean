import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提高公民文明素质和社会文明程度，建设文明美好新南平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f5323bec3bc2_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提高公民文明素质和社会文明程度，建设文明美好新南平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f5323bec3bc2_1 (e : Point → Fact) :
    review check_f5323bec3bc2_1 e = .consistent ↔
    e (.aim check_f5323bec3bc2_1.purpose) = .yes ∧ e (.localFacts check_f5323bec3bc2_1.locality) = .yes ∧
    (∀ s ∈ check_f5323bec3bc2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f5323bec3bc2_1.general, e (.general s) = .yes) :=
  consistent_iff check_f5323bec3bc2_1 e
example : tests check_f5323bec3bc2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第一条（节选）　为了加强对革命旧址的保护利用，发挥革命旧址的公共服务和社会教育功能，弘扬老区苏区精神，厚植爱国主义情怀，传承革命优良传统，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《福建省文物保护管理条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_d39b0398f916_1 : Rule :=
  ⟨"加强对革命旧址的保护利用，发挥革命旧址的公共服务和社会教育功能，弘扬老区苏区精神，厚植爱国主义情怀，传承革命优良传统，培育和践行社会主义核心价值观", ["中华人民共和国文物保护法", "福建省文物保护管理条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_d39b0398f916_1 (e : Point → Fact) :
    review check_d39b0398f916_1 e = .consistent ↔
    e (.aim check_d39b0398f916_1.purpose) = .yes ∧ e (.localFacts check_d39b0398f916_1.locality) = .yes ∧
    (∀ s ∈ check_d39b0398f916_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d39b0398f916_1.general, e (.general s) = .yes) :=
  consistent_iff check_d39b0398f916_1 e
example : tests check_d39b0398f916_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
