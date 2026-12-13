import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第一条（节选）　为了加强安宁河流域保护，优化水资源配置，强化耕地保护，促进资源合理高效利用，保障生态安全，牢固树立和践行绿水青山就是金山银山的理念，推进安宁河流域高质量发展，根据《中华人民共和国长江保护法》、《中华人民共和国土地管理法》、《中华人民共和国水污染防治法》等法律、法规，结合攀枝花市实际，制定本条例。
制定目的与混合依据核对
-/
def check_bfeb50896226_1 : Rule :=
  ⟨"加强安宁河流域保护，优化水资源配置，强化耕地保护，促进资源合理高效利用，保障生态安全，牢固树立和践行绿水青山就是金山银山的理念，推进安宁河流域高质量发展", ["中华人民共和国长江保护法", "中华人民共和国土地管理法", "中华人民共和国水污染防治法"], some "等法律、法规", "结合攀枝花市实际"⟩
theorem rule_bfeb50896226_1 (e : Point → Fact) :
    review check_bfeb50896226_1 e = .consistent ↔
    e (.aim check_bfeb50896226_1.purpose) = .yes ∧ e (.localFacts check_bfeb50896226_1.locality) = .yes ∧
    (∀ s ∈ check_bfeb50896226_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bfeb50896226_1.general, e (.general s) = .yes) :=
  consistent_iff check_bfeb50896226_1 e
example : tests check_bfeb50896226_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素质和社会文明程度，根据有关法律法规，结合攀枝花市实际，制定本条例。
制定目的与概括依据核对
-/
def check_541bb13ef9fa_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观，引导和促进文明行为，提高公民文明素质和社会文明程度", [], some "有关法律法规", "结合攀枝花市实际"⟩
theorem rule_541bb13ef9fa_1 (e : Point → Fact) :
    review check_541bb13ef9fa_1 e = .consistent ↔
    e (.aim check_541bb13ef9fa_1.purpose) = .yes ∧ e (.localFacts check_541bb13ef9fa_1.locality) = .yes ∧
    (∀ s ∈ check_541bb13ef9fa_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_541bb13ef9fa_1.general, e (.general s) = .yes) :=
  consistent_iff check_541bb13ef9fa_1 e
example : tests check_541bb13ef9fa_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
