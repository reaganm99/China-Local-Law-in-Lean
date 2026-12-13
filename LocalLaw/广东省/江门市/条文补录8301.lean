import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第一条（节选）　为了加强建筑外立面管理，维护建筑安全，美化城市环境，根据《中华人民共和国城乡规划法》《中华人民共和国建筑法》《城市市容和环境卫生管理条例》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_46c3ea00d35f_1 : Rule :=
  ⟨"加强建筑外立面管理，维护建筑安全，美化城市环境", ["中华人民共和国城乡规划法", "中华人民共和国建筑法", "城市市容和环境卫生管理条例"], some "等法律法规", "结合本市实际"⟩
theorem rule_46c3ea00d35f_1 (e : Point → Fact) :
    review check_46c3ea00d35f_1 e = .consistent ↔
    e (.aim check_46c3ea00d35f_1.purpose) = .yes ∧ e (.localFacts check_46c3ea00d35f_1.locality) = .yes ∧
    (∀ s ∈ check_46c3ea00d35f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_46c3ea00d35f_1.general, e (.general s) = .yes) :=
  consistent_iff check_46c3ea00d35f_1 e
example : tests check_46c3ea00d35f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第一条（节选）　为了加强市区山体保护，彰显山水城市特色，促进生态文明建设，根据《中华人民共和国城乡规划法》、《中华人民共和国土地管理法》、《中华人民共和国森林法》等法律法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9579775e6cac_1 : Rule :=
  ⟨"加强市区山体保护，彰显山水城市特色，促进生态文明建设", ["中华人民共和国城乡规划法", "中华人民共和国土地管理法", "中华人民共和国森林法"], some "等法律法规", "结合本市实际"⟩
theorem rule_9579775e6cac_1 (e : Point → Fact) :
    review check_9579775e6cac_1 e = .consistent ↔
    e (.aim check_9579775e6cac_1.purpose) = .yes ∧ e (.localFacts check_9579775e6cac_1.locality) = .yes ∧
    (∀ s ∈ check_9579775e6cac_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9579775e6cac_1.general, e (.general s) = .yes) :=
  consistent_iff check_9579775e6cac_1 e
example : tests check_9579775e6cac_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提高社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_a3288ac936e8_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，加强公民道德建设，引导和促进文明行为，提高社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_a3288ac936e8_1 (e : Point → Fact) :
    review check_a3288ac936e8_1 e = .consistent ↔
    e (.aim check_a3288ac936e8_1.purpose) = .yes ∧ e (.localFacts check_a3288ac936e8_1.locality) = .yes ∧
    (∀ s ∈ check_a3288ac936e8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a3288ac936e8_1.general, e (.general s) = .yes) :=
  consistent_iff check_a3288ac936e8_1 e
example : tests check_a3288ac936e8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
