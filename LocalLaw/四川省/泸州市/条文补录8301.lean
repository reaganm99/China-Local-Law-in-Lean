import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第一条（节选）　为了加强中心城区山体保护，优化人居环境，彰显山水城市特色，推进生态文明建设，根据有关法律法规，结合泸州市实际，制定本条例。
制定目的与概括依据核对
-/
def check_351d3dfb8959_1 : Rule :=
  ⟨"加强中心城区山体保护，优化人居环境，彰显山水城市特色，推进生态文明建设", [], some "有关法律法规", "结合泸州市实际"⟩
theorem rule_351d3dfb8959_1 (e : Point → Fact) :
    review check_351d3dfb8959_1 e = .consistent ↔
    e (.aim check_351d3dfb8959_1.purpose) = .yes ∧ e (.localFacts check_351d3dfb8959_1.locality) = .yes ∧
    (∀ s ∈ check_351d3dfb8959_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_351d3dfb8959_1.general, e (.general s) = .yes) :=
  consistent_iff check_351d3dfb8959_1 e
example : tests check_351d3dfb8959_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第一条（节选）　为了加强红色资源的保护利用，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观，根据《中华人民共和国英雄烈士保护法》、《中华人民共和国文物保护法》、《四川省红色资源保护传承条例》等法律、法规，结合泸州市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4236045c0ac9_1 : Rule :=
  ⟨"加强红色资源的保护利用，传承红色基因，赓续红色血脉，培育和践行社会主义核心价值观", ["中华人民共和国英雄烈士保护法", "中华人民共和国文物保护法", "四川省红色资源保护传承条例"], some "等法律、法规", "结合泸州市实际"⟩
theorem rule_4236045c0ac9_1 (e : Point → Fact) :
    review check_4236045c0ac9_1 e = .consistent ↔
    e (.aim check_4236045c0ac9_1.purpose) = .yes ∧ e (.localFacts check_4236045c0ac9_1.locality) = .yes ∧
    (∀ s ∈ check_4236045c0ac9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4236045c0ac9_1.general, e (.general s) = .yes) :=
  consistent_iff check_4236045c0ac9_1 e
example : tests check_4236045c0ac9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
