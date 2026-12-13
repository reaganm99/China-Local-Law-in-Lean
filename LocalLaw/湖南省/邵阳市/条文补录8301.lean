import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第一条（节选）　为了规范小广告发布行为，改善市容市貌和人居环境，维护城市管理秩序，促进城市文明建设，根据《中华人民共和国广告法》《湖南省城市综合管理条例》等有关法律法规，结合本市实际，制定本规定。
制定目的与混合依据核对
-/
def check_e0c8da5680cb_1 : Rule :=
  ⟨"规范小广告发布行为，改善市容市貌和人居环境，维护城市管理秩序，促进城市文明建设", ["中华人民共和国广告法", "湖南省城市综合管理条例"], some "等有关法律法规", "结合本市实际"⟩
theorem rule_e0c8da5680cb_1 (e : Point → Fact) :
    review check_e0c8da5680cb_1 e = .consistent ↔
    e (.aim check_e0c8da5680cb_1.purpose) = .yes ∧ e (.localFacts check_e0c8da5680cb_1.locality) = .yes ∧
    (∀ s ∈ check_e0c8da5680cb_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e0c8da5680cb_1.general, e (.general s) = .yes) :=
  consistent_iff check_e0c8da5680cb_1 e
example : tests check_e0c8da5680cb_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第一条（节选）　为引导和规范公民文明行为，弘扬中华传统美德，培育和践行社会主义核心价值观，提高社会文明程度，根据有关法律法规，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_e495f8387536_1 : Rule :=
  ⟨"引导和规范公民文明行为，弘扬中华传统美德，培育和践行社会主义核心价值观，提高社会文明程度", [], some "有关法律法规", "结合本市实际"⟩
theorem rule_e495f8387536_1 (e : Point → Fact) :
    review check_e495f8387536_1 e = .consistent ↔
    e (.aim check_e495f8387536_1.purpose) = .yes ∧ e (.localFacts check_e495f8387536_1.locality) = .yes ∧
    (∀ s ∈ check_e495f8387536_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_e495f8387536_1.general, e (.general s) = .yes) :=
  consistent_iff check_e495f8387536_1 e
example : tests check_e495f8387536_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
