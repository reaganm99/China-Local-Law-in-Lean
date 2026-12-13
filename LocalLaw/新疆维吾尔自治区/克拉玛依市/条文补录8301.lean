import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
原文节选
第一条（节选）　为规范养犬行为，保障公民人身安全和健康，营造美好生活环境，促进文明城市建设，维护社会公共秩序，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_04aa9fbc68e8_1 : Rule :=
  ⟨"规范养犬行为，保障公民人身安全和健康，营造美好生活环境，促进文明城市建设，维护社会公共秩序", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_04aa9fbc68e8_1 (e : Point → Fact) :
    review check_04aa9fbc68e8_1 e = .consistent ↔
    e (.aim check_04aa9fbc68e8_1.purpose) = .yes ∧ e (.localFacts check_04aa9fbc68e8_1.locality) = .yes ∧
    (∀ s ∈ check_04aa9fbc68e8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_04aa9fbc68e8_1.general, e (.general s) = .yes) :=
  consistent_iff check_04aa9fbc68e8_1 e
example : tests check_04aa9fbc68e8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《克拉玛依市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，推进社会文明进步，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_f4bd6b296c9f_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，传承和弘扬中华民族传统美德，引导和促进文明行为，推进社会文明进步", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_f4bd6b296c9f_1 (e : Point → Fact) :
    review check_f4bd6b296c9f_1 e = .consistent ↔
    e (.aim check_f4bd6b296c9f_1.purpose) = .yes ∧ e (.localFacts check_f4bd6b296c9f_1.locality) = .yes ∧
    (∀ s ∈ check_f4bd6b296c9f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_f4bd6b296c9f_1.general, e (.general s) = .yes) :=
  consistent_iff check_f4bd6b296c9f_1 e
example : tests check_f4bd6b296c9f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第一条（节选）　为了规范社会信用管理，保护社会信用主体合法权益，促进社会信用体系建设，创新社会治理机制，优化营商环境，提高社会诚信水平，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_7d8aeb5944ad_1 : Rule :=
  ⟨"规范社会信用管理，保护社会信用主体合法权益，促进社会信用体系建设，创新社会治理机制，优化营商环境，提高社会诚信水平", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_7d8aeb5944ad_1 (e : Point → Fact) :
    review check_7d8aeb5944ad_1 e = .consistent ↔
    e (.aim check_7d8aeb5944ad_1.purpose) = .yes ∧ e (.localFacts check_7d8aeb5944ad_1.locality) = .yes ∧
    (∀ s ∈ check_7d8aeb5944ad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7d8aeb5944ad_1.general, e (.general s) = .yes) :=
  consistent_iff check_7d8aeb5944ad_1 e
example : tests check_7d8aeb5944ad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
