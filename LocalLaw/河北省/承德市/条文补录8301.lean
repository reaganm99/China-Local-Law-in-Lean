import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第一条（节选）　为了保障和促进林长制、河湖长制的实施，推进生态文明建设，筑牢京津冀水源涵养功能区和生态环境支撑区生态屏障，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_b1d9a93b99b6_1 : Rule :=
  ⟨"保障和促进林长制、河湖长制的实施，推进生态文明建设，筑牢京津冀水源涵养功能区和生态环境支撑区生态屏障", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_b1d9a93b99b6_1 (e : Point → Fact) :
    review check_b1d9a93b99b6_1 e = .consistent ↔
    e (.aim check_b1d9a93b99b6_1.purpose) = .yes ∧ e (.localFacts check_b1d9a93b99b6_1.locality) = .yes ∧
    (∀ s ∈ check_b1d9a93b99b6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b1d9a93b99b6_1.general, e (.general s) = .yes) :=
  consistent_iff check_b1d9a93b99b6_1 e
example : tests check_b1d9a93b99b6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第一条（节选）　为了加强野外用火管理，深化源头管控，全力防范风险，有效预防森林、草原火灾，保障人民生命财产安全，保护森林、草原资源，筑牢京津生态屏障，维护生态安全，建设生态文明，根据《中华人民共和国森林法》《中华人民共和国草原法》《森林防火条例》《草原防火条例》等有关法律、法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_ca3c3155b874_1 : Rule :=
  ⟨"加强野外用火管理，深化源头管控，全力防范风险，有效预防森林、草原火灾，保障人民生命财产安全，保护森林、草原资源，筑牢京津生态屏障，维护生态安全，建设生态文明", ["中华人民共和国森林法", "中华人民共和国草原法", "森林防火条例", "草原防火条例"], some "等有关法律、法规", "结合本市实际"⟩
theorem rule_ca3c3155b874_1 (e : Point → Fact) :
    review check_ca3c3155b874_1 e = .consistent ↔
    e (.aim check_ca3c3155b874_1.purpose) = .yes ∧ e (.localFacts check_ca3c3155b874_1.locality) = .yes ∧
    (∀ s ∈ check_ca3c3155b874_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ca3c3155b874_1.general, e (.general s) = .yes) :=
  consistent_iff check_ca3c3155b874_1 e
example : tests check_ca3c3155b874_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
