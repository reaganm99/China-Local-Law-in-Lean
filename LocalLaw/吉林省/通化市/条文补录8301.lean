import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第一条（节选）　为了加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，建设文明和谐城市，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_d1a1f976935f_1 : Rule :=
  ⟨"加强养犬管理，规范养犬行为，保障公民健康和人身安全，维护社会公共秩序和市容环境卫生，建设文明和谐城市", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_d1a1f976935f_1 (e : Point → Fact) :
    review check_d1a1f976935f_1 e = .consistent ↔
    e (.aim check_d1a1f976935f_1.purpose) = .yes ∧ e (.localFacts check_d1a1f976935f_1.locality) = .yes ∧
    (∀ s ∈ check_d1a1f976935f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_d1a1f976935f_1.general, e (.general s) = .yes) :=
  consistent_iff check_d1a1f976935f_1 e
example : tests check_d1a1f976935f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第一条（节选）　为了创建整洁、优美、宜居的城市市容环境，促进城市文明建设，根据有关法律法规，结合我市实际，制定本条例。
制定目的与概括依据核对
-/
def check_9af5cc345bba_1 : Rule :=
  ⟨"创建整洁、优美、宜居的城市市容环境，促进城市文明建设", [], some "有关法律法规", "结合我市实际"⟩
theorem rule_9af5cc345bba_1 (e : Point → Fact) :
    review check_9af5cc345bba_1 e = .consistent ↔
    e (.aim check_9af5cc345bba_1.purpose) = .yes ∧ e (.localFacts check_9af5cc345bba_1.locality) = .yes ∧
    (∀ s ∈ check_9af5cc345bba_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9af5cc345bba_1.general, e (.general s) = .yes) :=
  consistent_iff check_9af5cc345bba_1 e
example : tests check_9af5cc345bba_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
原文节选
第一条（节选）　为了树立文明祭祀新风，促进社会主义精神文明和生态文明建设，根据《殡葬管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_be7af8d17656_1 : Rule :=
  ⟨"树立文明祭祀新风，促进社会主义精神文明和生态文明建设", ["殡葬管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_be7af8d17656_1 (e : Point → Fact) :
    review check_be7af8d17656_1 e = .consistent ↔
    e (.aim check_be7af8d17656_1.purpose) = .yes ∧ e (.localFacts check_be7af8d17656_1.locality) = .yes ∧
    (∀ s ∈ check_be7af8d17656_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_be7af8d17656_1.general, e (.general s) = .yes) :=
  consistent_iff check_be7af8d17656_1 e
example : tests check_be7af8d17656_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
