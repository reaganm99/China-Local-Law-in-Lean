import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第一条（节选）　为了深入开展全民义务植树活动，高质量推进绿美揭阳生态建设和国土绿化，加强生态文明建设，根据《中华人民共和国森林法》《广东省全民义务植树条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_1c6400d2e016_1 : Rule :=
  ⟨"深入开展全民义务植树活动，高质量推进绿美揭阳生态建设和国土绿化，加强生态文明建设", ["中华人民共和国森林法", "广东省全民义务植树条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_1c6400d2e016_1 (e : Point → Fact) :
    review check_1c6400d2e016_1 e = .consistent ↔
    e (.aim check_1c6400d2e016_1.purpose) = .yes ∧ e (.localFacts check_1c6400d2e016_1.locality) = .yes ∧
    (∀ s ∈ check_1c6400d2e016_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1c6400d2e016_1.general, e (.general s) = .yes) :=
  consistent_iff check_1c6400d2e016_1 e
example : tests check_1c6400d2e016_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《揭阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，推进文明揭阳建设，提高公民文明素养和社会文明程度，根据《广东省文明行为促进条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_649e66a8f6c7_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，推进文明揭阳建设，提高公民文明素养和社会文明程度", ["广东省文明行为促进条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_649e66a8f6c7_1 (e : Point → Fact) :
    review check_649e66a8f6c7_1 e = .consistent ↔
    e (.aim check_649e66a8f6c7_1.purpose) = .yes ∧ e (.localFacts check_649e66a8f6c7_1.locality) = .yes ∧
    (∀ s ∈ check_649e66a8f6c7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_649e66a8f6c7_1.general, e (.general s) = .yes) :=
  consistent_iff check_649e66a8f6c7_1 e
example : tests check_649e66a8f6c7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《揭阳市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c
原文节选
第一条（节选）　为了加强对潮剧的保护与传承，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2b20791d0025_1 : Rule :=
  ⟨"加强对潮剧的保护与传承", ["中华人民共和国非物质文化遗产法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_2b20791d0025_1 (e : Point → Fact) :
    review check_2b20791d0025_1 e = .consistent ↔
    e (.aim check_2b20791d0025_1.purpose) = .yes ∧ e (.localFacts check_2b20791d0025_1.locality) = .yes ∧
    (∀ s ∈ check_2b20791d0025_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2b20791d0025_1.general, e (.general s) = .yes) :=
  consistent_iff check_2b20791d0025_1 e
example : tests check_2b20791d0025_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《揭阳市练江流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b
原文节选
第一条（节选）　为了贯彻落实习近平生态文明思想，加大横向联动推进练江流域跨区域协同保护力度，巩固提升练江流域水污染防治和水生态保护整体成效，促进揭阳和汕头两市生态文明建设的区域合作与协调发展，根据《中华人民共和国水污染防治法》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_7b6eb2075263_1 : Rule :=
  ⟨"贯彻落实习近平生态文明思想，加大横向联动推进练江流域跨区域协同保护力度，巩固提升练江流域水污染防治和水生态保护整体成效，促进揭阳和汕头两市生态文明建设的区域合作与协调发展", ["中华人民共和国水污染防治法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_7b6eb2075263_1 (e : Point → Fact) :
    review check_7b6eb2075263_1 e = .consistent ↔
    e (.aim check_7b6eb2075263_1.purpose) = .yes ∧ e (.localFacts check_7b6eb2075263_1.locality) = .yes ∧
    (∀ s ∈ check_7b6eb2075263_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7b6eb2075263_1.general, e (.general s) = .yes) :=
  consistent_iff check_7b6eb2075263_1 e
example : tests check_7b6eb2075263_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
