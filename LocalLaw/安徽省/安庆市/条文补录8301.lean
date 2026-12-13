import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_0c9fa7fb8606_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护市容环境卫生和社会公共秩序", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_0c9fa7fb8606_1 (e : Point → Fact) :
    review check_0c9fa7fb8606_1 e = .consistent ↔
    e (.aim check_0c9fa7fb8606_1.purpose) = .yes ∧ e (.localFacts check_0c9fa7fb8606_1.locality) = .yes ∧
    (∀ s ∈ check_0c9fa7fb8606_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0c9fa7fb8606_1.general, e (.general s) = .yes) :=
  consistent_iff check_0c9fa7fb8606_1 e
example : tests check_0c9fa7fb8606_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第一条（节选）　为了加强和规范城市管理，提高城市公共服务水平，创建文明、和谐、宜居的城市环境，根据有关法律、行政法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_574d7433afa3_1 : Rule :=
  ⟨"加强和规范城市管理，提高城市公共服务水平，创建文明、和谐、宜居的城市环境", [], some "有关法律、行政法规", "结合本市实际"⟩
theorem rule_574d7433afa3_1 (e : Point → Fact) :
    review check_574d7433afa3_1 e = .consistent ↔
    e (.aim check_574d7433afa3_1.purpose) = .yes ∧ e (.localFacts check_574d7433afa3_1.locality) = .yes ∧
    (∀ s ∈ check_574d7433afa3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_574d7433afa3_1.general, e (.general s) = .yes) :=
  consistent_iff check_574d7433afa3_1 e
example : tests check_574d7433afa3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
