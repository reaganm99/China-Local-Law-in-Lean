import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第一条（节选）　为了规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业健康发展，根据《山东省供热条例》和有关法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_baf467034e26_1 : Rule :=
  ⟨"规范供热用热行为，提高供热服务质量，维护供热用热双方的合法权益，节约能源，促进供热事业健康发展", ["山东省供热条例"], some "和有关法律、法规", "结合本市实际"⟩
theorem rule_baf467034e26_1 (e : Point → Fact) :
    review check_baf467034e26_1 e = .consistent ↔
    e (.aim check_baf467034e26_1.purpose) = .yes ∧ e (.localFacts check_baf467034e26_1.locality) = .yes ∧
    (∀ s ∈ check_baf467034e26_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_baf467034e26_1.general, e (.general s) = .yes) :=
  consistent_iff check_baf467034e26_1 e
example : tests check_baf467034e26_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第一条（节选）　为了规范养犬行为，引导文明养犬，保障公民人身安全和生命健康，维护社会公共秩序和市容环境卫生，推动城乡文明建设，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_c99f1a381330_1 : Rule :=
  ⟨"规范养犬行为，引导文明养犬，保障公民人身安全和生命健康，维护社会公共秩序和市容环境卫生，推动城乡文明建设", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_c99f1a381330_1 (e : Point → Fact) :
    review check_c99f1a381330_1 e = .consistent ↔
    e (.aim check_c99f1a381330_1.purpose) = .yes ∧ e (.localFacts check_c99f1a381330_1.locality) = .yes ∧
    (∀ s ∈ check_c99f1a381330_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_c99f1a381330_1.general, e (.general s) = .yes) :=
  consistent_iff check_c99f1a381330_1 e
example : tests check_c99f1a381330_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第一条（节选）　为了保护和改善大气环境，防治大气污染，保障公众健康，打造绿色文明、生态宜居城市，根据《中华人民共和国生态环境法典》《山东省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_0e8a7e200f7a_1 : Rule :=
  ⟨"保护和改善大气环境，防治大气污染，保障公众健康，打造绿色文明、生态宜居城市", ["中华人民共和国生态环境法典", "山东省大气污染防治条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_0e8a7e200f7a_1 (e : Point → Fact) :
    review check_0e8a7e200f7a_1 e = .consistent ↔
    e (.aim check_0e8a7e200f7a_1.purpose) = .yes ∧ e (.localFacts check_0e8a7e200f7a_1.locality) = .yes ∧
    (∀ s ∈ check_0e8a7e200f7a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0e8a7e200f7a_1.general, e (.general s) = .yes) :=
  consistent_iff check_0e8a7e200f7a_1 e
example : tests check_0e8a7e200f7a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
