import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第一条（节选）　为了维护员工获得劳动报酬的权利，规范工资支付行为，根据《中华人民共和国劳动法》等法律、法规，结合深圳市实际，制定本条例。
制定目的与混合依据核对
-/
def check_6ddc9235b69d_1 : Rule :=
  ⟨"维护员工获得劳动报酬的权利，规范工资支付行为", ["中华人民共和国劳动法"], some "等法律、法规", "结合深圳市实际"⟩
theorem rule_6ddc9235b69d_1 (e : Point → Fact) :
    review check_6ddc9235b69d_1 e = .consistent ↔
    e (.aim check_6ddc9235b69d_1.purpose) = .yes ∧ e (.localFacts check_6ddc9235b69d_1.locality) = .yes ∧
    (∀ s ∈ check_6ddc9235b69d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6ddc9235b69d_1.general, e (.general s) = .yes) :=
  consistent_iff check_6ddc9235b69d_1 e
example : tests check_6ddc9235b69d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第一条（节选）　为了规范涉案物品价格鉴证行为，维护国家利益和公民、法人及其他组织的合法权益，保证行政执法和司法活动的正常进行，根据国家有关法律、法规的规定，结合深圳市的实际，制定本条例。
制定目的与概括依据核对
-/
def check_ea2de79a9e9e_1 : Rule :=
  ⟨"规范涉案物品价格鉴证行为，维护国家利益和公民、法人及其他组织的合法权益，保证行政执法和司法活动的正常进行", [], some "国家有关法律、法规的规定", "结合深圳市的实际"⟩
theorem rule_ea2de79a9e9e_1 (e : Point → Fact) :
    review check_ea2de79a9e9e_1 e = .consistent ↔
    e (.aim check_ea2de79a9e9e_1.purpose) = .yes ∧ e (.localFacts check_ea2de79a9e9e_1.locality) = .yes ∧
    (∀ s ∈ check_ea2de79a9e9e_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ea2de79a9e9e_1.general, e (.general s) = .yes) :=
  consistent_iff check_ea2de79a9e9e_1 e
example : tests check_ea2de79a9e9e_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
