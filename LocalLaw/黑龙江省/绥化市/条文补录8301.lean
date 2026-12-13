import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第一条（节选）　为了加强城市公园的规划、建设、保护和管理，提高城市品位，改善城市生态和人居环境，增进人民身心健康，根据有关法律、法规规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e1337683b5ad_1 : Rule :=
  ⟨"加强城市公园的规划、建设、保护和管理，提高城市品位，改善城市生态和人居环境，增进人民身心健康", [], some "有关法律、法规规定", "结合本市实际"⟩
theorem rule_e1337683b5ad_1 (e : Point → Fact) :
    review check_e1337683b5ad_1 e = .consistent ↔
    e (.aim check_e1337683b5ad_1.purpose) = .yes ∧ e (.localFacts check_e1337683b5ad_1.locality) = .yes ∧
    (∀ s ∈ check_e1337683b5ad_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e1337683b5ad_1.general, e (.general s) = .yes) :=
  consistent_iff check_e1337683b5ad_1 e
example : tests check_e1337683b5ad_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创建整洁有序、文明和谐、生态宜居的城市环境，根据国家有关法律、法规，结合我市实际，制定本条例。
制定目的与概括依据核对
-/
def check_210b5451dcb0_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理，创建整洁有序、文明和谐、生态宜居的城市环境", [], some "国家有关法律、法规", "结合我市实际"⟩
theorem rule_210b5451dcb0_1 (e : Point → Fact) :
    review check_210b5451dcb0_1 e = .consistent ↔
    e (.aim check_210b5451dcb0_1.purpose) = .yes ∧ e (.localFacts check_210b5451dcb0_1.locality) = .yes ∧
    (∀ s ∈ check_210b5451dcb0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_210b5451dcb0_1.general, e (.general s) = .yes) :=
  consistent_iff check_210b5451dcb0_1 e
example : tests check_210b5451dcb0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第一条（节选）　为了规范本市机动车停车管理，增加停车设施供给，改善静态交通环境，提升停车服务水平，根据《中华人民共和国民法典》、《中华人民共和国道路交通安全法》、《黑龙江省道路交通安全条例》等法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_ccd3b0747a7a_1 : Rule :=
  ⟨"规范本市机动车停车管理，增加停车设施供给，改善静态交通环境，提升停车服务水平", ["中华人民共和国民法典", "中华人民共和国道路交通安全法", "黑龙江省道路交通安全条例"], some "等法律法规的规定", "结合本市实际"⟩
theorem rule_ccd3b0747a7a_1 (e : Point → Fact) :
    review check_ccd3b0747a7a_1 e = .consistent ↔
    e (.aim check_ccd3b0747a7a_1.purpose) = .yes ∧ e (.localFacts check_ccd3b0747a7a_1.locality) = .yes ∧
    (∀ s ∈ check_ccd3b0747a7a_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ccd3b0747a7a_1.general, e (.general s) = .yes) :=
  consistent_iff check_ccd3b0747a7a_1 e
example : tests check_ccd3b0747a7a_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
