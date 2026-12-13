import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《汕头市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d
原文节选
第一条（节选）　为了加强对潮剧的保护与传承，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_9eb90714e863_1 : Rule :=
  ⟨"加强对潮剧的保护与传承", ["中华人民共和国非物质文化遗产法"], some "等法律、法规", "结合本市实际"⟩
theorem rule_9eb90714e863_1 (e : Point → Fact) :
    review check_9eb90714e863_1 e = .consistent ↔
    e (.aim check_9eb90714e863_1.purpose) = .yes ∧ e (.localFacts check_9eb90714e863_1.locality) = .yes ∧
    (∀ s ∈ check_9eb90714e863_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_9eb90714e863_1.general, e (.general s) = .yes) :=
  consistent_iff check_9eb90714e863_1 e
example : tests check_9eb90714e863_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第一条（节选）　为了建立和完善行政执法层级监督机制，加强对行政执法行为的监督，防止和纠正违法或者不当的行政执法行为，保护公民、法人和其他组织的合法权益，全面推进依法行政，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b08768e9fe3f_1 : Rule :=
  ⟨"建立和完善行政执法层级监督机制，加强对行政执法行为的监督，防止和纠正违法或者不当的行政执法行为，保护公民、法人和其他组织的合法权益，全面推进依法行政", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_b08768e9fe3f_1 (e : Point → Fact) :
    review check_b08768e9fe3f_1 e = .consistent ↔
    e (.aim check_b08768e9fe3f_1.purpose) = .yes ∧ e (.localFacts check_b08768e9fe3f_1.locality) = .yes ∧
    (∀ s ∈ check_b08768e9fe3f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b08768e9fe3f_1.general, e (.general s) = .yes) :=
  consistent_iff check_b08768e9fe3f_1 e
example : tests check_b08768e9fe3f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《汕头市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569
原文节选
第一条（节选）　为预防和查处窃电行为，维护供用电秩序和电力运行安全，保障供电企业和用户的合法权益，根据《中华人民共和国电力法》、《电力供应与使用条例》和有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_a2babab9d3f5_1 : Rule :=
  ⟨"预防和查处窃电行为，维护供用电秩序和电力运行安全，保障供电企业和用户的合法权益", ["中华人民共和国电力法", "电力供应与使用条例"], some "和有关法律、法规的规定", "结合本市实际"⟩
theorem rule_a2babab9d3f5_1 (e : Point → Fact) :
    review check_a2babab9d3f5_1 e = .consistent ↔
    e (.aim check_a2babab9d3f5_1.purpose) = .yes ∧ e (.localFacts check_a2babab9d3f5_1.locality) = .yes ∧
    (∀ s ∈ check_a2babab9d3f5_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_a2babab9d3f5_1.general, e (.general s) = .yes) :=
  consistent_iff check_a2babab9d3f5_1 e
example : tests check_a2babab9d3f5_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
