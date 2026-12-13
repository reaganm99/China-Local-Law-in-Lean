import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第一条（节选）　为了弘扬和践行社会主义核心价值观，引导和规范公民行为，提高公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_8833c3937c2f_1 : Rule :=
  ⟨"弘扬和践行社会主义核心价值观，引导和规范公民行为，提高公民文明素养和社会文明程度", [], some "有关法律、法规", "结合本市实际"⟩
theorem rule_8833c3937c2f_1 (e : Point → Fact) :
    review check_8833c3937c2f_1 e = .consistent ↔
    e (.aim check_8833c3937c2f_1.purpose) = .yes ∧ e (.localFacts check_8833c3937c2f_1.locality) = .yes ∧
    (∀ s ∈ check_8833c3937c2f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8833c3937c2f_1.general, e (.general s) = .yes) :=
  consistent_iff check_8833c3937c2f_1 e
example : tests check_8833c3937c2f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第一条（节选）　为了实施积极应对人口老龄化国家战略，弘扬中华民族敬老、养老、助老的美德，建立和完善老年人优待制度，增进老年人福祉，根据《中华人民共和国老年人权益保障法》、《江苏省老年人权益保障条例》、《江苏省养老服务条例》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_cf29c02bb1a5_1 : Rule :=
  ⟨"实施积极应对人口老龄化国家战略，弘扬中华民族敬老、养老、助老的美德，建立和完善老年人优待制度，增进老年人福祉", ["中华人民共和国老年人权益保障法", "江苏省老年人权益保障条例", "江苏省养老服务条例"], some "等法律、法规", "结合本市实际"⟩
theorem rule_cf29c02bb1a5_1 (e : Point → Fact) :
    review check_cf29c02bb1a5_1 e = .consistent ↔
    e (.aim check_cf29c02bb1a5_1.purpose) = .yes ∧ e (.localFacts check_cf29c02bb1a5_1.locality) = .yes ∧
    (∀ s ∈ check_cf29c02bb1a5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cf29c02bb1a5_1.general, e (.general s) = .yes) :=
  consistent_iff check_cf29c02bb1a5_1 e
example : tests check_cf29c02bb1a5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
