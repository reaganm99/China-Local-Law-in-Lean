import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《大庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民素质和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7db97db6278d_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民素质和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7db97db6278d_1 (e : Point → Fact) :
    review check_7db97db6278d_1 e = .consistent ↔
    e (.aim check_7db97db6278d_1.purpose) = .yes ∧ e (.localFacts check_7db97db6278d_1.locality) = .yes ∧
    (∀ s ∈ check_7db97db6278d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7db97db6278d_1.general, e (.general s) = .yes) :=
  consistent_iff check_7db97db6278d_1 e
example : tests check_7db97db6278d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第一条（节选）　为了查处道路非法客运，维护道路客运市场秩序，保障道路客运安全，依据《中华人民共和国道路交通安全法》、《中华人民共和国道路运输条例》、《黑龙江省道路运输条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_5c099da75f33_1 : Rule :=
  ⟨"查处道路非法客运，维护道路客运市场秩序，保障道路客运安全", ["中华人民共和国道路交通安全法", "中华人民共和国道路运输条例", "黑龙江省道路运输条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_5c099da75f33_1 (e : Point → Fact) :
    review check_5c099da75f33_1 e = .consistent ↔
    e (.aim check_5c099da75f33_1.purpose) = .yes ∧ e (.localFacts check_5c099da75f33_1.locality) = .yes ∧
    (∀ s ∈ check_5c099da75f33_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_5c099da75f33_1.general, e (.general s) = .yes) :=
  consistent_iff check_5c099da75f33_1 e
example : tests check_5c099da75f33_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第一条（节选）　为了维护残疾人的合法权益，完善残疾人社会保障制度和关爱服务体系，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》、《黑龙江省残疾人保障条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4df25df5a7c3_1 : Rule :=
  ⟨"维护残疾人的合法权益，完善残疾人社会保障制度和关爱服务体系，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法", "黑龙江省残疾人保障条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_4df25df5a7c3_1 (e : Point → Fact) :
    review check_4df25df5a7c3_1 e = .consistent ↔
    e (.aim check_4df25df5a7c3_1.purpose) = .yes ∧ e (.localFacts check_4df25df5a7c3_1.locality) = .yes ∧
    (∀ s ∈ check_4df25df5a7c3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4df25df5a7c3_1.general, e (.general s) = .yes) :=
  consistent_iff check_4df25df5a7c3_1 e
example : tests check_4df25df5a7c3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
