import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民人身安全、合法权益，维护市容环境卫生、社会和谐稳定，促进城乡文明建设，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_72b2bba249e7_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民人身安全、合法权益，维护市容环境卫生、社会和谐稳定，促进城乡文明建设", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_72b2bba249e7_1 (e : Point → Fact) :
    review check_72b2bba249e7_1 e = .consistent ↔
    e (.aim check_72b2bba249e7_1.purpose) = .yes ∧ e (.localFacts check_72b2bba249e7_1.locality) = .yes ∧
    (∀ s ∈ check_72b2bba249e7_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_72b2bba249e7_1.general, e (.general s) = .yes) :=
  consistent_iff check_72b2bba249e7_1 e
example : tests check_72b2bba249e7_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，提高公民文明素质和社会文明程度，引导和促进文明行为，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_ba56def81081_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，提高公民文明素质和社会文明程度，引导和促进文明行为", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_ba56def81081_1 (e : Point → Fact) :
    review check_ba56def81081_1 e = .consistent ↔
    e (.aim check_ba56def81081_1.purpose) = .yes ∧ e (.localFacts check_ba56def81081_1.locality) = .yes ∧
    (∀ s ∈ check_ba56def81081_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ba56def81081_1.general, e (.general s) = .yes) :=
  consistent_iff check_ba56def81081_1 e
example : tests check_ba56def81081_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第一条（节选）　为了加强本市集中供热管理，规范供热服务和用热行为，维护供热用热双方的合法权益，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_670cafe70ca9_1 : Rule :=
  ⟨"加强本市集中供热管理，规范供热服务和用热行为，维护供热用热双方的合法权益", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_670cafe70ca9_1 (e : Point → Fact) :
    review check_670cafe70ca9_1 e = .consistent ↔
    e (.aim check_670cafe70ca9_1.purpose) = .yes ∧ e (.localFacts check_670cafe70ca9_1.locality) = .yes ∧
    (∀ s ∈ check_670cafe70ca9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_670cafe70ca9_1.general, e (.general s) = .yes) :=
  consistent_iff check_670cafe70ca9_1 e
example : tests check_670cafe70ca9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
