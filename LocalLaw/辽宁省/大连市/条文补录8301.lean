import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第一条（节选）　为了规范供热用热行为，维护用户和供热单位的合法权益，促进供热事业发展，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_374104cb7bb5_1 : Rule :=
  ⟨"规范供热用热行为，维护用户和供热单位的合法权益，促进供热事业发展", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_374104cb7bb5_1 (e : Point → Fact) :
    review check_374104cb7bb5_1 e = .consistent ↔
    e (.aim check_374104cb7bb5_1.purpose) = .yes ∧ e (.localFacts check_374104cb7bb5_1.locality) = .yes ∧
    (∀ s ∈ check_374104cb7bb5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_374104cb7bb5_1.general, e (.general s) = .yes) :=
  consistent_iff check_374104cb7bb5_1 e
example : tests check_374104cb7bb5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第一条（节选）　为规范劳动和社会保险监察行为，保证劳动和社会保险法律、法规的实施，保护劳动者的合法权益，维护劳动和社会保险秩序，根据《中华人民共和国劳动法》和有关法律、法规，结合大连市实际，制定本条例。
制定目的与混合依据核对
-/
def check_2b221d147d5a_1 : Rule :=
  ⟨"规范劳动和社会保险监察行为，保证劳动和社会保险法律、法规的实施，保护劳动者的合法权益，维护劳动和社会保险秩序", ["中华人民共和国劳动法"], some "和有关法律、法规", "结合大连市实际"⟩
theorem rule_2b221d147d5a_1 (e : Point → Fact) :
    review check_2b221d147d5a_1 e = .consistent ↔
    e (.aim check_2b221d147d5a_1.purpose) = .yes ∧ e (.localFacts check_2b221d147d5a_1.locality) = .yes ∧
    (∀ s ∈ check_2b221d147d5a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2b221d147d5a_1.general, e (.general s) = .yes) :=
  consistent_iff check_2b221d147d5a_1 e
example : tests check_2b221d147d5a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第一条（节选）　为了加速科技成果的转化，促进技术市场的健康发展，保障技术交易当事人的合法权益，根据《中华人民共和国科学技术进步法》《中华人民共和国合同法》以及其他有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_24e467591258_1 : Rule :=
  ⟨"加速科技成果的转化，促进技术市场的健康发展，保障技术交易当事人的合法权益", ["中华人民共和国科学技术进步法", "中华人民共和国合同法"], some "以及其他有关法律、法规", "结合本市实际"⟩
theorem rule_24e467591258_1 (e : Point → Fact) :
    review check_24e467591258_1 e = .consistent ↔
    e (.aim check_24e467591258_1.purpose) = .yes ∧ e (.localFacts check_24e467591258_1.locality) = .yes ∧
    (∀ s ∈ check_24e467591258_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_24e467591258_1.general, e (.general s) = .yes) :=
  consistent_iff check_24e467591258_1 e
example : tests check_24e467591258_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_32261f92ae51_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提升公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_32261f92ae51_1 (e : Point → Fact) :
    review check_32261f92ae51_1 e = .consistent ↔
    e (.aim check_32261f92ae51_1.purpose) = .yes ∧ e (.localFacts check_32261f92ae51_1.locality) = .yes ∧
    (∀ s ∈ check_32261f92ae51_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_32261f92ae51_1.general, e (.general s) = .yes) :=
  consistent_iff check_32261f92ae51_1 e
example : tests check_32261f92ae51_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_074fdcd7c4ad_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_074fdcd7c4ad_1 (e : Point → Fact) :
    review check_074fdcd7c4ad_1 e = .consistent ↔
    e (.aim check_074fdcd7c4ad_1.purpose) = .yes ∧ e (.localFacts check_074fdcd7c4ad_1.locality) = .yes ∧
    (∀ s ∈ check_074fdcd7c4ad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_074fdcd7c4ad_1.general, e (.general s) = .yes) :=
  consistent_iff check_074fdcd7c4ad_1 e
example : tests check_074fdcd7c4ad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第一条（节选）　为了规范社会信用管理，保障信用主体合法权益，推进社会信用体系建设，创新社会治理机制，营造诚实守信的社会环境，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d15e3820234d_1 : Rule :=
  ⟨"规范社会信用管理，保障信用主体合法权益，推进社会信用体系建设，创新社会治理机制，营造诚实守信的社会环境", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_d15e3820234d_1 (e : Point → Fact) :
    review check_d15e3820234d_1 e = .consistent ↔
    e (.aim check_d15e3820234d_1.purpose) = .yes ∧ e (.localFacts check_d15e3820234d_1.locality) = .yes ∧
    (∀ s ∈ check_d15e3820234d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d15e3820234d_1.general, e (.general s) = .yes) :=
  consistent_iff check_d15e3820234d_1 e
example : tests check_d15e3820234d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
