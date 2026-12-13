import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第一条（节选）　为了规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_eec5fca10179_1 : Rule :=
  ⟨"规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_eec5fca10179_1 (e : Point → Fact) :
    review check_eec5fca10179_1 e = .consistent ↔
    e (.aim check_eec5fca10179_1.purpose) = .yes ∧ e (.localFacts check_eec5fca10179_1.locality) = .yes ∧
    (∀ s ∈ check_eec5fca10179_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_eec5fca10179_1.general, e (.general s) = .yes) :=
  consistent_iff check_eec5fca10179_1 e
example : tests check_eec5fca10179_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第一条（节选）　为了加强农村公路保护，根据《中华人民共和国公路法》等有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_80198ae73d36_1 : Rule :=
  ⟨"加强农村公路保护", ["中华人民共和国公路法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_80198ae73d36_1 (e : Point → Fact) :
    review check_80198ae73d36_1 e = .consistent ↔
    e (.aim check_80198ae73d36_1.purpose) = .yes ∧ e (.localFacts check_80198ae73d36_1.locality) = .yes ∧
    (∀ s ∈ check_80198ae73d36_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_80198ae73d36_1.general, e (.general s) = .yes) :=
  consistent_iff check_80198ae73d36_1 e
example : tests check_80198ae73d36_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
原文节选
第一条（节选）　为了规范城乡网格化服务管理工作，完善市域社会治理机制，打造共建共治共享的社会治理格局，推进市域治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_82a0736ffbda_1 : Rule :=
  ⟨"规范城乡网格化服务管理工作，完善市域社会治理机制，打造共建共治共享的社会治理格局，推进市域治理体系和治理能力现代化", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_82a0736ffbda_1 (e : Point → Fact) :
    review check_82a0736ffbda_1 e = .consistent ↔
    e (.aim check_82a0736ffbda_1.purpose) = .yes ∧ e (.localFacts check_82a0736ffbda_1.locality) = .yes ∧
    (∀ s ∈ check_82a0736ffbda_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_82a0736ffbda_1.general, e (.general s) = .yes) :=
  consistent_iff check_82a0736ffbda_1 e
example : tests check_82a0736ffbda_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和规范公民行为，提升公民文明素养和社会文明水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ff3fe3fcde9a_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和规范公民行为，提升公民文明素养和社会文明水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_ff3fe3fcde9a_1 (e : Point → Fact) :
    review check_ff3fe3fcde9a_1 e = .consistent ↔
    e (.aim check_ff3fe3fcde9a_1.purpose) = .yes ∧ e (.localFacts check_ff3fe3fcde9a_1.locality) = .yes ∧
    (∀ s ∈ check_ff3fe3fcde9a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ff3fe3fcde9a_1.general, e (.general s) = .yes) :=
  consistent_iff check_ff3fe3fcde9a_1 e
example : tests check_ff3fe3fcde9a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第一条（节选）　为了维护残疾人合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》《江苏省残疾人保障条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_77dfcd2e29d2_1 : Rule :=
  ⟨"维护残疾人合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法", "江苏省残疾人保障条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_77dfcd2e29d2_1 (e : Point → Fact) :
    review check_77dfcd2e29d2_1 e = .consistent ↔
    e (.aim check_77dfcd2e29d2_1.purpose) = .yes ∧ e (.localFacts check_77dfcd2e29d2_1.locality) = .yes ∧
    (∀ s ∈ check_77dfcd2e29d2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_77dfcd2e29d2_1.general, e (.general s) = .yes) :=
  consistent_iff check_77dfcd2e29d2_1 e
example : tests check_77dfcd2e29d2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
