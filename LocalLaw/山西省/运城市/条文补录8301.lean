import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第一条（节选）　为了加强对关圣文化建筑群的保护，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》、《山西省实施＜中华人民共和国文物保护法＞办法》等有关法律法规的规定，结合本市实际，制定本条例。
制定目的与混合依据核对
-/
def check_4be78726363f_1 : Rule :=
  ⟨"加强对关圣文化建筑群的保护", ["中华人民共和国文物保护法", "中华人民共和国文物保护法实施条例", "山西省实施＜中华人民共和国文物保护法＞办法"], some "等有关法律法规的规定", "结合本市实际"⟩
theorem rule_4be78726363f_1 (e : Point → Fact) :
    review check_4be78726363f_1 e = .consistent ↔
    e (.aim check_4be78726363f_1.purpose) = .yes ∧ e (.localFacts check_4be78726363f_1.locality) = .yes ∧
    (∀ s ∈ check_4be78726363f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4be78726363f_1.general, e (.general s) = .yes) :=
  consistent_iff check_4be78726363f_1 e
example : tests check_4be78726363f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第一条（节选）　为了促进文明行为，提高公民文明素质和社会文明程度，践行社会主义核心价值观，根据有关法律、法规的规定，结合本市实际，制定本条例。
制定目的与概括依据核对
-/
def check_731e89f3927c_1 : Rule :=
  ⟨"促进文明行为，提高公民文明素质和社会文明程度，践行社会主义核心价值观", [], some "有关法律、法规的规定", "结合本市实际"⟩
theorem rule_731e89f3927c_1 (e : Point → Fact) :
    review check_731e89f3927c_1 e = .consistent ↔
    e (.aim check_731e89f3927c_1.purpose) = .yes ∧ e (.localFacts check_731e89f3927c_1.locality) = .yes ∧
    (∀ s ∈ check_731e89f3927c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_731e89f3927c_1.general, e (.general s) = .yes) :=
  consistent_iff check_731e89f3927c_1 e
example : tests check_731e89f3927c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
