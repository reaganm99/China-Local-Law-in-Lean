import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护公共秩序和市容环境卫生，建设文明和谐城市，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f5c7de060190_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护公共秩序和市容环境卫生，建设文明和谐城市", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f5c7de060190_1 (e : Point → Fact) :
    review check_f5c7de060190_1 e = .consistent ↔
    e (.aim check_f5c7de060190_1.purpose) = .yes ∧ e (.localFacts check_f5c7de060190_1.locality) = .yes ∧
    (∀ s ∈ check_f5c7de060190_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f5c7de060190_1.general, e (.general s) = .yes) :=
  consistent_iff check_f5c7de060190_1 e
example : tests check_f5c7de060190_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提升公民文明素养和城市文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8449a2a20fc1_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华传统美德，引导和促进文明行为，提升公民文明素养和城市文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8449a2a20fc1_1 (e : Point → Fact) :
    review check_8449a2a20fc1_1 e = .consistent ↔
    e (.aim check_8449a2a20fc1_1.purpose) = .yes ∧ e (.localFacts check_8449a2a20fc1_1.locality) = .yes ∧
    (∀ s ∈ check_8449a2a20fc1_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8449a2a20fc1_1.general, e (.general s) = .yes) :=
  consistent_iff check_8449a2a20fc1_1 e
example : tests check_8449a2a20fc1_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第一条（节选）　为了维护残疾人的合法权益，完善残疾人社会保障和关爱服务体系，保障残疾人平等充分地参与社会生活，共享社会物质文化成果，推动本市残疾人事业全面高质量发展，根据《中华人民共和国残疾人保障法》等有关法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ad368ed28607_1 : Rule :=
  ⟨"维护残疾人的合法权益，完善残疾人社会保障和关爱服务体系，保障残疾人平等充分地参与社会生活，共享社会物质文化成果，推动本市残疾人事业全面高质量发展", ["中华人民共和国残疾人保障法"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_ad368ed28607_1 (e : Point → Fact) :
    review check_ad368ed28607_1 e = .consistent ↔
    e (.aim check_ad368ed28607_1.purpose) = .yes ∧ e (.localFacts check_ad368ed28607_1.locality) = .yes ∧
    (∀ s ∈ check_ad368ed28607_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ad368ed28607_1.general, e (.general s) = .yes) :=
  consistent_iff check_ad368ed28607_1 e
example : tests check_ad368ed28607_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
